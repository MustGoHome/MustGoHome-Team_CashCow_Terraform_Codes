variable "AWS_REGION" {
  description = "Target AWS region for deployment."
  type        = string
  default     = "us-east-2"
}

variable "S3_BUCKET_NAME" {
  description = "Name of the target S3 bucket."
  type        = string
  default     = "ccw-bucket-003"
}

variable "CLUSTER_NAME" {
  description = "AWS OpenShift Cluster Name."
  type        = string
  default     = "ccw-cluster"
}

variable "TAG_PREFIX" {
  description = "Prefix for resource Name tags."
  type        = string
  default     = "ccw"
}

variable "DB_NAME" {
  description = "Name of the initial database"
  type        = string
  default     = "ccwmariadb"
}

variable "DB_PORT" {
  description = "Database port number"
  type        = number
  default     = 3306
}

variable "DB_USERNAME" {
  description = "Master username for the database"
  type        = string
  default     = "ccwadmin"
}

variable "DB_PASSWORD" {
  description = "Master password for the database"
  type        = string
  default     = "Soldesk1."
}

variable "DB_INSTANCE_CLASS" {
  description = "The instance type of the RDS database"
  type        = string
  default     = "db.t3.micro"
}

variable "EFS_STORAGE_NAME" {
  description = "Name of the EFS file system"
  type        = string
  default     = "ccw-efs-001"
}

variable "NLB_ORIGIN_ID" {
  description = "Unique ID for the NLB origin reference."
  type        = string
  default     = "ccw-nlb-origin"
}

variable "DOMAIN_NAME" {
  description = "The origin identifier for the Network Load Balancer."
  type        = string
  default     = "hszoo.shop"
}

variable "ROUTE53_DOMAIN_NAME" {
  description = "Domain name for Route53 hosted zone (e.g. example.com)"
  type        = string
  default     = "hszoo.shop"
}

