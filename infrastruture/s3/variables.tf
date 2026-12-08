# S3 Bucket Variables
variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

# AWS Region Variable
variable "aws_region" {
  description = "AWS region where the S3 bucket will be created"
  type        = string
  default     = "us-east-1"
}