// Review Output 
output "ccw_efs_output" {
  description = "Output efs from terraform-efs-aws"
  value = {
    efs_name     = aws_efs_file_system.ccw-efs.name
    efs_dns_name = aws_efs_file_system.ccw-efs.dns_name
  }
}

// Review Output 
output "ccw_efs_mount_target_output" {
  description = "Output efs mount target info"
  value = [
    for mt in aws_efs_mount_target.ccw-efs-mount-target :
    {
      mount_target_id      = mt.id
      mount_target_dnsname = mt.dns_name
      subnet_id            = mt.subnet_id
    }
  ]
}

// Review Output 
output "ccw_efs_sg_output" {
  description = "Output efs-sg from terraform-efs-aws"
  value = {
    efs_sg_id   = aws_security_group.ccw-efs-sg.id
    efs_sg_name = aws_security_group.ccw-efs-sg.name
    efs_sg_arn  = aws_security_group.ccw-efs-sg.arn
  }
}
