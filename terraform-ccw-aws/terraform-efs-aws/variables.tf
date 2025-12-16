variable "TAG_PREFIX" {
  description = "Prefix for resource Name tags."
  type        = string
}

variable "AWS_REGION" {
  description = "Target AWS region for resources"
  type        = string
}

variable "VPC_ID" {
  description = "ID of the target VPC"
  type        = string
}

variable "PRIVATE_SUBNET_IDS" {
  description = "List of private subnet IDs"
  type        = list(string)
}

variable "NODE_SG_ID" {
  description = "Security Group ID for EC2 instances"
  type        = string
}

variable "EFS_CREATION_TOKEN" {
  description = "Name of the EFS file system"
  type        = string
}
