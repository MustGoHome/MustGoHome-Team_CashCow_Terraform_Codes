variable "TAG_PREFIX" {
  description = "Prefix for resource Name tags."
  type        = string
}

variable "SUBNET_IDS" {
  description = "List of subnet IDs for RDS"
  type        = list(string)
}

variable "VPC_ID" {
  description = "Target VPC ID"
  type        = string
}

variable "VPC_CIDR" {
  description = "VPC CIDR block"
  type        = string
}

variable "INSTANCE_CLASS" {
  description = "RDS instance class type"
  type        = string
}

variable "DB_USERNAME" {
  description = "Database master username"
  type        = string
}

variable "DB_PASSWORD" {
  description = "Database master password"
  type        = string
}

variable "DB_NAME" {
  description = "Initial database name"
  type        = string
}

variable "DB_PORT" {
  description = "Database port number"
  type        = number
}
