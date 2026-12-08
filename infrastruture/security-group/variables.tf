variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "admin_cidr" {
  description = "Public IP allowed for HTTP (x.x.x.x/32)"
  type        = string
}