variable "TAG_PREFIX" {
  description = "Prefix for resource Name tags."
  type        = string
}

variable "NLB_DNS_NAME" {
  description = "Input for CloudFront DNS"
  type        = string
}

variable "NLB_ARN" {
  description = "Input for CloudFront NLB ARN"
  type        = string
}

variable "NLB_ORIGIN" {
  description = "Input for CloudFront NLB origin for identify"
  type        = string
}

variable "DOMAIN_NAME" {
  description = "Domain name"
  type        = string
}

variable "ROUTE53_ZONE_ID" {
  description = "Route53 Zone id"
  type        = string
}
