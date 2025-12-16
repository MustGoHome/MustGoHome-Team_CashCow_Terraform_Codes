// EFS(Elastic FileSystem)
resource "aws_efs_file_system" "ccw-efs" {
  // for identify unique efs 
  creation_token = var.EFS_CREATION_TOKEN

  tags = {
    Name = "${var.TAG_PREFIX}-efs"
  }
}

// EFS Security Group 
resource "aws_security_group" "ccw-efs-sg" {
  name   = "${var.TAG_PREFIX}-efs-sg"
  vpc_id = var.VPC_ID

  // allow nfs inbound
  ingress {
    from_port       = 2049
    to_port         = 2049
    protocol        = "tcp"
    security_groups = [var.NODE_SG_ID]
  }

  // allow all outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.TAG_PREFIX}-efs-sg"
  }
}

// EFS Mount Target 
resource "aws_efs_mount_target" "ccw-efs-mount-target" {
  for_each = {
    for idx, subnet in var.PRIVATE_SUBNET_IDS :
    idx => subnet
  }

  file_system_id  = aws_efs_file_system.ccw-efs.id
  subnet_id       = each.value
  security_groups = [aws_security_group.ccw-efs-sg.id]
}
