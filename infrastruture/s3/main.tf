
# Enable bucket versioning
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = var.bucket_name

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable server-side encryption using AES256
resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = var.bucket_name

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Block all public access to the S3 bucket
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = var.bucket_name

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
