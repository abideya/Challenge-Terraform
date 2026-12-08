output "takwa_security_group_id" {
  description = "ID of Takwa's Security Group"
  value       = aws_security_group.takwa_sg.id
}