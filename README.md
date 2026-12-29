
# Terraform Practice Assignment No. 3

## Project Title
AWS Infrastructure Provisioning using Terraform

## Project Description

This project demonstrates Infrastructure as Code (IaC)
using Terraform to provision AWS cloud resources.

The infrastructure is created automatically using
Terraform configuration files instead of manually
creating each resource through the AWS Console.

## AWS Services Used

### 1. Amazon EC2
- Creates a virtual machine in AWS.
- Uses Amazon Linux 2023.
- Uses t3.micro instance type.
- Configures SSH security group access.

### 2. Amazon RDS (MySQL)
- Creates a managed MySQL database.
- Uses MySQL 8.0.
- Uses db.t3.micro instance class.
- Uses private network access.
- Configures database security.

### 3. Amazon S3
- Creates an S3 storage bucket.
- Blocks public access.
- Enables server-side encryption.

## Technologies Used

- Terraform
- AWS Cloud
- Amazon EC2
- Amazon RDS
- Amazon S3
- AWS CLI
- Git
- GitHub

## AWS Region

Asia Pacific (Mumbai) - ap-south-1

## Project Structure

Terraform-Practice-Assignment/
|
|-- main.tf
|-- variables.tf
|-- outputs.tf
|-- README.md
|-- .gitignore
|-- .terraform.lock.hcl

## Terraform Commands

Initialize:
terraform init

Format:
terraform fmt

Validate:
terraform validate

Preview:
terraform plan

Deploy:
terraform apply

View Outputs:
terraform output

View Resources:
terraform state list

Destroy:
terraform destroy

## Deployment Workflow

1. Install Terraform and AWS CLI.
2. Configure AWS credentials.
3. Write Terraform configuration files.
4. Initialize Terraform.
5. Validate the configuration.
6. Review the execution plan.
7. Apply the configuration.
8. Verify resources in AWS Console.

## Security

- AWS credentials are not included in this repository.
- Terraform state files are excluded.
- Database passwords are not committed.
- S3 public access is blocked.
- RDS is not publicly accessible.
- SSH access is restricted to an authorized IP.

## Assignment Objective

To demonstrate practical knowledge of Infrastructure
as Code by provisioning an EC2 instance, a MySQL RDS
database and an S3 bucket using Terraform.

## Author

Name: Bisaam Ahmad
Course: Cloud Computing
Assignment: No. 3 - Terraform Practice
