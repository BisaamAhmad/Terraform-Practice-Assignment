
# --------------------------------------------------
# EC2 OUTPUTS
# --------------------------------------------------

output "ec2_instance_id" {
  description = "Created EC2 instance ID"
  value       = aws_instance.terraform_ec2.id
}

output "ec2_public_ip" {
  description = "EC2 public IP address"
  value       = aws_instance.terraform_ec2.public_ip
}

output "ec2_public_dns" {
  description = "EC2 public DNS"
  value       = aws_instance.terraform_ec2.public_dns
}

# --------------------------------------------------
# RDS OUTPUTS
# --------------------------------------------------

output "mysql_rds_endpoint" {
  description = "MySQL RDS endpoint"
  value       = aws_db_instance.mysql_db.endpoint
}

output "mysql_database_name" {
  description = "MySQL database name"
  value       = aws_db_instance.mysql_db.db_name
}

# --------------------------------------------------
# S3 OUTPUTS
# --------------------------------------------------

output "s3_bucket_name" {
  description = "Created S3 bucket name"
  value       = aws_s3_bucket.terraform_bucket.id
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.terraform_bucket.arn
}
