# S3 Bucket Outputs
output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.bucket.bucket
}

output "bucket_arn" {
  description = "Amazon Resource Name (ARN) of the S3 bucket"
  value       = aws_s3_bucket.bucket.arn
}

output "bucket_region" {
  description = "AWS region where the S3 bucket is located"
  value       = aws_s3_bucket.bucket.region
}