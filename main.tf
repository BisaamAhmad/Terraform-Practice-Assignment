
# --------------------------------------------------
# TERRAFORM PRACTICE ASSIGNMENT
# Create EC2, MySQL RDS and S3 Bucket using AWS
# --------------------------------------------------

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# --------------------------------------------------
# AWS PROVIDER
# --------------------------------------------------

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "Terraform-Practice"
      Environment = "Assignment"
      ManagedBy   = "Terraform"
    }
  }
}

# --------------------------------------------------
# NETWORK DATA SOURCES
# Use the default VPC and its existing subnets
# --------------------------------------------------

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# --------------------------------------------------
# AMAZON LINUX 2023 AMI
# Automatically finds the latest official AMI
# --------------------------------------------------

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# --------------------------------------------------
# EC2 SECURITY GROUP
# SSH access is restricted to your own public IP
# --------------------------------------------------

resource "aws_security_group" "ec2_sg" {
  name        = "terraform-ec2-security-group"
  description = "Allow SSH from authorized IP"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-EC2-Security-Group"
  }
}

# --------------------------------------------------
# EC2 INSTANCE
# --------------------------------------------------

resource "aws_instance" "terraform_ec2" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.ec2_instance_type
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  associate_public_ip_address = true

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "Terraform-EC2-Instance"
  }
}

# --------------------------------------------------
# RDS SECURITY GROUP
# Only the EC2 security group can access MySQL
# --------------------------------------------------

resource "aws_security_group" "rds_sg" {
  name        = "terraform-rds-security-group"
  description = "Allow MySQL access from EC2 only"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "MySQL access from EC2"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-RDS-Security-Group"
  }
}

# --------------------------------------------------
# RDS SUBNET GROUP
# Uses the existing default VPC subnets
# --------------------------------------------------

resource "aws_db_subnet_group" "mysql_subnet" {
  name       = "terraform-mysql-subnet-group"
  subnet_ids = data.aws_subnets.default.ids

  tags = {
    Name = "Terraform-MySQL-Subnet-Group"
  }
}

# --------------------------------------------------
# MYSQL RDS DATABASE INSTANCE
# --------------------------------------------------

resource "aws_db_instance" "mysql_db" {
  identifier = "terraform-mysql-database"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class    = var.rds_instance_class
  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "terraformdb"
  username = var.db_username
  password = var.db_password

  port = 3306

  db_subnet_group_name   = aws_db_subnet_group.mysql_subnet.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false

  multi_az                = false
  backup_retention_period = 0

  deletion_protection = false
  skip_final_snapshot = true

  tags = {
    Name = "Terraform-MySQL-RDS"
  }
}

# --------------------------------------------------
# AMAZON S3 BUCKET
# Bucket name must be globally unique
# --------------------------------------------------

resource "aws_s3_bucket" "terraform_bucket" {
  bucket = var.s3_bucket_name

  tags = {
    Name        = "Terraform-S3-Bucket"
    Description = "Created using Terraform"
  }
}

# --------------------------------------------------
# S3 PUBLIC ACCESS BLOCK
# Keep the bucket private
# --------------------------------------------------

resource "aws_s3_bucket_public_access_block" "bucket_security" {
  bucket = aws_s3_bucket.terraform_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# --------------------------------------------------
# S3 SERVER-SIDE ENCRYPTION
# --------------------------------------------------

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.terraform_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
