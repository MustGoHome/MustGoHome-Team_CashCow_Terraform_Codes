// WAF Web ACL
resource "aws_wafv2_web_acl" "ccw-waf-acl" {
  name        = "${var.TAG_PREFIX}-cloudfront-waf"
  scope       = "CLOUDFRONT"  // global scope
  
  default_action {
    allow {} // default allow
  }

  // AWS common ruleset
  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 1  // first apply rule 
    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "common-rule-set"
      sampled_requests_enabled   = true
    }
  }
  
  // AWS bad input ruleset
  rule {
    name     = "AWSManagedRulesKnownBadInputsRuleSet"
    priority = 2  // 2nd apply rule
    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
        vendor_name = "AWS"
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "bad-inputs-rule-set"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "${var.TAG_PREFIX}-cloudfront-waf"
    sampled_requests_enabled   = true
  }

  tags = {
    Name = "${var.TAG_PREFIX}-waf"
  }
}

// Cloudfront ACM Certificate 
resource "aws_acm_certificate" "ccw-cert" {
  domain_name       = var.DOMAIN_NAME
  validation_method = "DNS" // DNS based certificate

  lifecycle {
    create_before_destroy = true // prevent certificate downtime
  }

  tags = {
    Name = "${var.TAG_PREFIX}-acm-cert"
  }
}

// Route53 Record
resource "aws_route53_record" "ccw-cert-validation" {
  zone_id = var.ROUTE53_ZONE_ID // Route53 hosted zone

  // create records for each domain
  for_each = {
    for dvo in aws_acm_certificate.ccw-cert.domain_validation_options : dvo.domain_name => {
      name  = dvo.resource_record_name
      type  = dvo.resource_record_type
      value = dvo.resource_record_value
    }
  }

  name    = each.value.name // validate record name
  type    = each.value.type // validate record type
  records = [each.value.value] // validate record value
  ttl     = 60
}

resource "aws_acm_certificate_validation" "ccw-cert-validation-complete" {
  certificate_arn         = aws_acm_certificate.ccw-cert.arn // acm ARN
  // record FQDNs
  validation_record_fqdns = [for record in aws_route53_record.ccw-cert-validation : record.fqdn]
}

// Cloudfront Distribution
resource "aws_cloudfront_distribution" "ccw-cloudfront-distribution" {
  depends_on = [ 
    aws_wafv2_web_acl.ccw-waf-acl, 
    aws_acm_certificate_validation.ccw-cert-validation-complete
  ] // depends on WAF creation, cert validation 
  enabled             = true
  default_root_object = ""

  // Origin: NLB
  origin {
    domain_name = var.NLB_DNS_NAME  // NLB DNS name 
    origin_id   = var.NLB_ORIGIN // NLB Origin id

    custom_origin_config {
      http_port              = 80   // HTTP port used
      https_port             = 443  // HTTPS port used
      origin_protocol_policy = "http-only" // NLB uses HTTP
      origin_ssl_protocols   = ["TLSv1.2"] // minimum TLS version
    }
  }

  // config cache behavior
  default_cache_behavior {
    target_origin_id       = var.NLB_ORIGIN
    viewer_protocol_policy = "allow-all"

    allowed_methods        = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"] // all allow
    cached_methods         = ["GET", "HEAD"]

    cache_policy_id          = data.aws_cloudfront_cache_policy.disabled.id
    origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer.id
  }

  web_acl_id = aws_wafv2_web_acl.ccw-waf-acl.arn // attach WAF
  aliases = [var.DOMAIN_NAME]

  // HTTPS configuration
  viewer_certificate {
    acm_certificate_arn      = aws_acm_certificate.ccw-cert.arn
    ssl_support_method        = "sni-only"
    minimum_protocol_version  = "TLSv1.2_2021"
  }

  // No geo restriction (global access allow)
  restrictions {
    geo_restriction {
      restriction_type = "none"  
    }
  }

  tags = {
    Name = "${var.TAG_PREFIX}-cloudfront-distribution"
  }
}

// Route53 alias A record
resource "aws_route53_record" "ccw-ns-record-A" {
  zone_id = var.ROUTE53_ZONE_ID
  name    = var.DOMAIN_NAME
  type    = "A"
  
  alias {
    name                   = aws_cloudfront_distribution.ccw-cloudfront-distribution.domain_name
    zone_id                = aws_cloudfront_distribution.ccw-cloudfront-distribution.hosted_zone_id
    evaluate_target_health = false
  }
}

data "aws_cloudfront_cache_policy" "disabled" {
  name = "Managed-CachingDisabled"
}

data "aws_cloudfront_origin_request_policy" "all_viewer" {
  name = "Managed-AllViewer"
}