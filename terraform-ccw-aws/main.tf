// ROSA VPC
data "aws_vpc" "ccw-vpc" {
  state = "available"

  filter {
    name   = "tag:Name"
    values = ["ccw-vpc"] # 찾으려는 VPC의 Name 태그 값 (정확해야 함)
  }
}

// ROSA Private Subnets
data "aws_subnets" "ccw-private-subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.ccw-vpc.id]
  }

  filter {
    name   = "tag:Name"
    values = ["*private*"]
  }
}

// ROSA Private Subnet Routing Tables
data "aws_route_tables" "ccw-private-subnet-rts" {
  vpc_id = data.aws_vpc.ccw-vpc.id

  filter {
    name   = "association.subnet-id"
    values = data.aws_subnets.ccw-private-subnets.ids
  }
}

// ROSA Woker Nodes IAM
data "aws_iam_role" "ccw-worker-role" {
  name = "${var.CLUSTER_NAME}-HCP-ROSA-Worker-Role"
}

// ROSA Worker Security Group
data "aws_security_group" "ccw-worker-sg" {
  vpc_id = data.aws_vpc.ccw-vpc.id

  filter {
    name   = "tag:Name"
    values = ["*default-sg"]
  }
}

// ROSA Network Load Balancer
data "aws_lb" "ccw-nlb" {
  tags = {
    "kubernetes.io/service-name" = "openshift-ingress/router-default"
  }
}

// S3 Module From CCW
module "terraform-s3-aws" {
  // refer ./terraform-s3-aws module directory 
  source = "./terraform-s3-aws"

  // module variables
  S3_BUCKET_NAME = var.S3_BUCKET_NAME
  AWS_REGION     = var.AWS_REGION
  VPC_ID         = data.aws_vpc.ccw-vpc.id
  PRIVATE_RT_IDS = data.aws_route_tables.ccw-private-subnet-rts.ids
  NODE_IAM       = data.aws_iam_role.ccw-worker-role.name
  TAG_PREFIX     = var.TAG_PREFIX
}

// RDS Module From CCW
module "terraform-rds-aws" {
  // refer ./terraform-rds-aws module directory
  source = "./terraform-rds-aws"

  // module variables
  VPC_CIDR       = data.aws_vpc.ccw-vpc.cidr_block
  INSTANCE_CLASS = var.DB_INSTANCE_CLASS
  DB_USERNAME    = var.DB_USERNAME
  DB_PASSWORD    = var.DB_PASSWORD
  DB_NAME        = var.DB_NAME
  DB_PORT        = var.DB_PORT
  VPC_ID         = data.aws_vpc.ccw-vpc.id
  SUBNET_IDS     = data.aws_subnets.ccw-private-subnets.ids
  TAG_PREFIX     = var.TAG_PREFIX
}

# // EFS Module From CCW 
# module "terraform-efs-aws" {
#   // refer ./terraform-efs-aws module directory
#   source = "./terraform-efs-aws"

#   // module variables
#   AWS_REGION         = var.AWS_REGION
#   VPC_ID             = data.aws_vpc.ccw-vpc.id
#   PRIVATE_SUBNET_IDS = data.aws_subnets.ccw-private-subnets.ids
#   NODE_SG_ID         = data.aws_security_group.ccw-worker-sg.id
#   EFS_CREATION_TOKEN = var.EFS_STORAGE_NAME
#   TAG_PREFIX         = var.TAG_PREFIX
# }

// Public Route53 public hosting zone 
resource "aws_route53_zone" "ccw-route53-public-zone" {
  name = var.DOMAIN_NAME

  tags = {
    name = "${var.TAG_PREFIX}-route53"
  }
}

// Security(CloudFront + WAF) Module From CCW 
module "terraform-security-aws" {
  // refer ./terraform-security-aws module directory 
  source = "./terraform-security-aws"

  // module variables
  NLB_ORIGIN  = var.NLB_ORIGIN_ID
  DOMAIN_NAME = var.DOMAIN_NAME
  # NLB_DNS_NAME    = aws_lb.ccw-nlb.dns_name
  NLB_DNS_NAME = "TEST-LB-628571720.us-east-2.elb.amazonaws.com"
  # NLB_ARN         = aws_lb.ccw-nlb.arn
  NLB_ARN         = "arn:aws:elasticloadbalancing:us-east-2:716747745721:loadbalancer/app/TEST-LB/1d41b239b89c160d"
  ROUTE53_ZONE_ID = aws_route53_zone.ccw-route53-public-zone.zone_id
  TAG_PREFIX      = var.TAG_PREFIX
}
