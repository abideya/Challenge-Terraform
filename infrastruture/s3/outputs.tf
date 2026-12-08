# Output the S3 bucket name
output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = var.bucket_name
}

# Output the S3 bucket ARN
output "bucket_arn" {
  description = "Amazon Resource Name (ARN) of the S3 bucket"
  value       = "arn:aws:s3:::${var.bucket_name}"
}

# Output the AWS region of the S3 bucket
output "bucket_region" {
  description = "AWS region where the S3 bucket is located"
  value       = var.aws_region
}