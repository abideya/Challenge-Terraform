
# Retrieve the default VPC
data "aws_vpc" "selected" {
  default = true
}

# Security Group for EFS - NFS access
resource "aws_security_group" "efs_sg" {
  name        = "meriem-efs-sg"
  description = "Security group for EFS"
  vpc_id      = data.aws_vpc.selected.id

  ingress {
    description = "NFS access"
    from_port   = 2049
    to_port     = 2049
    protocol    = "tcp"
    cidr_blocks = ["172.31.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name  = "meriem-efs-sg"
    Owner = "Meriem"
  }
}

# Create EFS filesystem
resource "aws_efs_file_system" "efs" {
  creation_token = var.efs_name
  encrypted      = true

  tags = {
    Name  = var.efs_name
    Owner = "Meriem"
  }
}

# Create mount target in the default VPC subnet
data "aws_subnet" "selected" {
  default_for_az = true
  availability_zone = "us-east-1a"
}

resource "aws_efs_mount_target" "efs_mount" {
  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = data.aws_subnet.selected.id
  security_groups = [aws_security_group.efs_sg.id]
}
