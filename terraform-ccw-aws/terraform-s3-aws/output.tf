// Review Output
output "ccw_s3_bucket_output" {
  description = "Output ccw-bucket info"
  value = {
    s3_bucket_arn    = aws_s3_bucket.ccw-bucket.arn
    s3_bucket_domain = aws_s3_bucket.ccw-bucket.bucket_domain_name
  }
}

// Review Output
output "ccw_s3_endpoint_output" {
  description = "Output ccw-s3-endpoint info"
  value = {
    vpc_endpoint_arn             = aws_vpc_endpoint.ccw-s3-endpoint.arn
    vpc_endpoint_service         = aws_vpc_endpoint.ccw-s3-endpoint.service_name
    vpc_endpoint_type            = aws_vpc_endpoint.ccw-s3-endpoint.vpc_endpoint_type
    vpc_endpoint_route_table_ids = aws_vpc_endpoint.ccw-s3-endpoint.route_table_ids
    vpc_endpoint_tags            = aws_vpc_endpoint.ccw-s3-endpoint.tags["Name"]
  }
}
