# // VPC Module Review Outputs
# output "ccw_vpc_info" {
#   description = "Output vpc info from terraform-vpc-aws module"
#   value = module.terraform-vpc-aws.ccw_vpc_output
# }

# output "ccw_igw_info"{
#   description = "Output igw info from terraform-vpc-aws module"
#   value = module.terraform-vpc-aws.ccw_igw_output
# }

# output "ccw_public_subnets_info"{
#   description = "Output public subnets info from terraform-vpc-aws module"
#   value = module.terraform-vpc-aws.ccw_public_subnets_output
# }

# output "ccw_private_subnets_info"{
#   description = "Output private subnets info from terraform-vpc-aws module"
#   value = module.terraform-vpc-aws.ccw_public_subnets_output
# }

# output "ccw_nat_gw_info"{
#   description = "Output nat gatewaies info from terraform-vpc-aws module"
#   value = module.terraform-vpc-aws.ccw_nat_gateway_output
# }

# output "ccw_public_rt_info"{
#   description = "Output public routing table info from terraform-vpc-aws module"
#   value = module.terraform-vpc-aws.ccw_public_rt_output
# }

# output "ccw_private_rt_info"{
#   description = "Output private routing table info from terraform-vpc-aws module"
#   value = module.terraform-vpc-aws.ccw_private_rt_output
# }

# // LB Module Review Outputs
# output "ccw_nlb_info"{
#   description = "Output nlb info from terraforn-nlb-aws"
#   value = module.terraform-nlb-aws.ccw_nlb_output
# }

# output "ccw_nlb_tg_info"{
#   description = "Output nlb tg info from terraforn-nlb-aws"
#   value = module.terraform-nlb-aws.ccw_nlb_tg_output
# }

# output "ccw_nlb_listener_info"{
#   description = "Output nlb listener info from terraforn-nlb-aws"
#   value = module.terraform-nlb-aws.ccw_nlb_listener_output
# }

# // S3 Module Review Outputs
# output "ccw_s3_bucket_info" {
#   description = "Output s3 bucket info from terraform-s3-aws"
#   value = module.terraform-s3-aws.ccw_s3_bucket_output
# }

# output "ccw_s3_endpoint_info" {
#   description = "Output s3 endpoint info from terraform-s3-aws"
#   value = module.terraform-s3-aws.ccw_s3_endpoint_output
# }

# // SSM Module Review Outputs
# output "ccw_ssm_role_info" {
#     description = "Ouput ssm IAM role from terraform-ssm-aws"
#     value = module.terraform-ssm-aws.ccw_ssm_role_output
# }

# output "ccw_ssm_profile_info" {
#     description = "Ouput ssm IAM profile form terraform-ssm-aws"
#     value = module.terraform-ssm-aws.ccw_ssm_profile_output
# }

# output "ccw_ssm_sg_info" {
#     description = "Output ssm Test EC2 Security Group info from terraform-ssm-aws"
#     value = module.terraform-ssm-aws.ccw_ssm_sg_output
# }

# output "ccw_private_ec2_info" {
#     description = "Output ssm Test EC2 info from terraform-ssm-aws"
#     value = module.terraform-ssm-aws.ccw_private_ec2_output
# }

# // RDS Module Review Outputs
# output "ccw_rds_info" {
#   description = "Output RDS info from terraform-rds-aws"
#   value = module.terraform-rds-aws.ccw_rds_output
# }

# // EFS Module Review Outputs 
# output "ccw_efs_info" {
#   description = "Output EFS info from terraform-efs-aws"
#   value = module.terraform-efs-aws.ccw_efs_output
# }

# output "ccw_efs_mount_target_info" {
#   description = "Output EFS Mounty Target info from terraform-efs-aws"
#   value = module.terraform-efs-aws.ccw_efs_mount_target_output
# }

# output "ccw_efs_sg_info" {
#   description = "Output EFS Security Group info from terraform-efs-aws"
#   value = module.terraform-efs-aws.ccw_efs_sg_output
# }

# // Security Module Review Output 
# output "ccw_cloudfront_waf_acl_info" {
#   description = "Output WAF ACL info from terraform-security-aws"
#   value = module.terraform-security-aws.ccw_waf_acl_output
# }

# output "ccw_acm_info" {
#   description = "Output ACM info from terraform-acm-aws"
#   value = module.terraform-security-aws.ccw_acm_certificate_output
# }

# output "ccw_cloudfront_distribution_info" {
#   description = "Output Cloudfront distribution info from terraform-security-aws"
#   value = module.terraform-security-aws.ccw_cloudfront_distribution_output
# }

# // Route53 Module Review Output
# output "ccw_route53_public_host_zone_info" {
#   description = "Output Route53 Public Zone info from terraform-route53-aws"
#   value       = module.terraform-route53-aws.ccw_route53_zone_output
# }

# output "ccw_route53_A_record_info" {
#   description = "Output Route53 A record info from terraform-security-aws"
#   value = module.terraform-route53-aws.ccw_route53_record_output
# }
