variable "S3_BUCKET_NAME" {
  description = "Name of the target S3 bucket."
  type        = string
}

variable "AWS_REGION" {
  description = "Target AWS region for deployment."
  type        = string
}

variable "VPC_ID" {
  description = "ID of the existing VPC."
  type        = string
}

variable "PRIVATE_RT_IDS" {
  description = "List of Private Route Table IDs for S3 Endpoint association."
  type        = list(string)
}

variable "NODE_IAM" {
  description = "Name of the Worker Node IAM Role."
  type        = string
}

variable "TAG_PREFIX" {
  description = "Prefix for resource Name tags."
  type        = string
}
