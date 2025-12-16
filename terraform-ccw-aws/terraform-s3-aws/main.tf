// S3 Bucket
resource "aws_s3_bucket" "ccw-bucket" {
  // bucket name
  bucket = var.S3_BUCKET_NAME

  tags = {
    Name = var.S3_BUCKET_NAME
  }
}

// VPC Endpoint to S3
resource "aws_vpc_endpoint" "ccw-s3-endpoint" {
  // config for vpc endpoint
  vpc_id            = var.VPC_ID
  service_name      = "com.amazonaws.${var.AWS_REGION}.s3"
  vpc_endpoint_type = "Gateway"

  // connect to private rt
  route_table_ids = var.PRIVATE_RT_IDS

  tags = {
    Name = "${var.TAG_PREFIX}-s3-endpoint"
  }
}

// S3 Full Acess IAM Role
resource "aws_iam_role_policy_attachment" "worker_s3_full_access" {
  role       = var.NODE_IAM
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}
