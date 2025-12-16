// Review Output
output "ccw_waf_acl_output" {
  description = "Output ccw WAF ACL info"
  value       = {
    waf_acl_id = aws_wafv2_web_acl.ccw-waf-acl.id
    waf_acl_arn = aws_wafv2_web_acl.ccw-waf-acl.arn 
  }
}

output "ccw_acm_certificate_output" {
  description = "Output ccw-acm info"
  value       = {
    cert_arn = aws_acm_certificate.ccw-cert.arn
    cert_status = aws_acm_certificate.ccw-cert.status
    cert_domain_name = aws_acm_certificate.ccw-cert.domain_name
  }
}

output "ccw_cloudfront_distribution_output" {
  description = "Output ccw cloudFront distribution info"
  value       = {
    distribution_id = aws_cloudfront_distribution.ccw-cloudfront-distribution.id
    domain_name = aws_cloudfront_distribution.ccw-cloudfront-distribution.domain_name
    hosted_zone_id = aws_cloudfront_distribution.ccw-cloudfront-distribution.hosted_zone_id
  }
}

output "ccw_route53_record_output" {
  description = "Output ccw Route53 A record FQDN info"
  value       = aws_route53_record.ccw-ns-record-A.fqdn
}