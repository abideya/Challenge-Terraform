# Define the S3 bucket name
variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

# Define the AWS region
variable "aws_region" {
  description = "AWS region where the S3 bucket will be created"
  type        = string
  default     = "us-east-1"
}
