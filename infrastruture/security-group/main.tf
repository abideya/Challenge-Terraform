# Default VPC of the AWS account
data "aws_vpc" "selected" {
  default = true
}

# Security Group created by Takwa
resource "aws_security_group" "takwa_sg" {
  name        = "takwa-security-group"
  description = "Security Group created by Takwa"
  vpc_id      = data.aws_vpc.selected.id

  ingress {
    description = "SSH from Takwa IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

ingress {
    description = "HTTP from Takwa IP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }
  egress {
    description = "HTTPS outbound"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "takwa-security-group"
    Owner   = "Takwa"
    Project = "Terraform-Challenge"
  }
}