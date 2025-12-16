// Review Output
output "ccw_rds_output" {
  description = "Output ccw RDS info"
  value = {
    rds_instance_name = aws_db_instance.ccw-private-rds.identifier
    rds_endpoint      = aws_db_instance.ccw-private-rds.endpoint
    rds_username      = aws_db_instance.ccw-private-rds.db_name
    rds_port          = aws_db_instance.ccw-private-rds.port
  }
}