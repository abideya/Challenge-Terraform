
output "efs_id" {
  description = "ID of the EFS filesystem"
  value       = aws_efs_file_system.efs.id
}

output "efs_dns_name" {
  description = "DNS name of the EFS filesystem"
  value       = aws_efs_file_system.efs.dns_name
}

output "efs_security_group_id" {
  description = "ID of the EFS security group"
  value       = aws_security_group.efs_sg.id
}

output "efs_mount_target_id" {
  description = "ID of the EFS mount target"
  value       = aws_efs_mount_target.efs_mount.id
}
