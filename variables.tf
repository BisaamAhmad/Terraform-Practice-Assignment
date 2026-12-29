
# AWS region
variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-south-1"
}

# EC2 instance type
variable "ec2_instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.micro"
}

# RDS instance type
variable "rds_instance_class" {
  description = "RDS database instance size"
  type        = string
  default     = "db.t3.micro"
}

# Database username
variable "db_username" {
  description = "MySQL database username"
  type        = string
  default     = "admin"
}

# Database password
variable "db_password" {
  description = "MySQL database password"
  type        = string
  sensitive   = true

  validation {
    condition = (
      length(var.db_password) >= 12 &&
      can(regex("[A-Z]", var.db_password)) &&
      can(regex("[a-z]", var.db_password)) &&
      can(regex("[0-9]", var.db_password))
    )

    error_message = "Password must be at least 12 characters and contain uppercase, lowercase and numeric characters."
  }
}

# Your public IPv4 address followed by /32
variable "my_ip_cidr" {
  description = "Your public IPv4 address allowed for SSH"
  type        = string
}

# Globally unique S3 bucket name
variable "s3_bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string

  validation {
    condition = (
      length(var.s3_bucket_name) >= 3 &&
      length(var.s3_bucket_name) <= 63 &&
      can(regex("^[a-z0-9][a-z0-9.-]*[a-z0-9]$", var.s3_bucket_name))
    )

    error_message = "Use a valid lowercase S3 bucket name between 3 and 63 characters."
  }
}
