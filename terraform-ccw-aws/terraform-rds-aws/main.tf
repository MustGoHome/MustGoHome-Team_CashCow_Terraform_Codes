// RDS Security Group 
resource "aws_security_group" "ccw-rds-sg" {
  name   = "${var.TAG_PREFIX}-rds-sg"
  vpc_id = var.VPC_ID

  // allow mysql inbound 
  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [var.VPC_CIDR]
  }

  // allow all outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.TAG_PREFIX}-rds-sg"
  }
}

// RDS Private Subnet Group
resource "aws_db_subnet_group" "ccw-rds-subnet-group" {
  name        = "${var.TAG_PREFIX}-rds-subnet-group"
  subnet_ids  = var.SUBNET_IDS
  description = "A subnet group for CCW RDS instance"

  tags = {
    Name = "${var.TAG_PREFIX}-rds-subnet-group"
  }
}

// RDS In Private Subnets
resource "aws_db_instance" "ccw-private-rds" {
  identifier          = "${var.TAG_PREFIX}-rds-instance"
  instance_class      = var.INSTANCE_CLASS
  allocated_storage   = 20
  storage_type        = "gp2"
  engine              = "mariadb"
  engine_version      = "10.6"
  publicly_accessible = false // deny public access

  // network security 
  db_subnet_group_name   = aws_db_subnet_group.ccw-rds-subnet-group.name
  vpc_security_group_ids = [aws_security_group.ccw-rds-sg.id]

  // config mariadb
  username = var.DB_USERNAME
  password = var.DB_PASSWORD
  db_name  = var.DB_NAME
  port     = var.DB_PORT

  skip_final_snapshot     = true // config backup
  backup_retention_period = 0    // snapshot skip 
  multi_az                = true // multi az (az1: primary & az2: standby)

  tags = {
    Name   = "${var.TAG_PREFIX}-rds-instance"
    Engine = "MariaDB"
  }
}
