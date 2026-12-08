
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "efs_name" {
  description = "Name of the EFS filesystem"
  type        = string
  default     = "meriem-efs"
}

variable "vpc_id" {
  description = "ID of the VPC where EFS will be deployed"
  type        = string
  default     = ""
}
