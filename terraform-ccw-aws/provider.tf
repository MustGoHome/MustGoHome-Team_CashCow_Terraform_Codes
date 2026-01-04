terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  // us-east-1 : N. Virginia
  region = "us-east-2"
}
