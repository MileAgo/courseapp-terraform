output "public_ip" {
  description = "Public IP of the builder instance"
  value       = aws_instance.builder.public_ip
}

output "ssh_private_key_path" {
  description = "Path to the generated private SSH key"
  value       = local_file.private_key.filename
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.builder_sg.id
}

output "ssh_command" {
  description = "Command to connect to the instance"
  value       = "ssh -i ${local_file.private_key.filename} ubuntu@${aws_instance.builder.public_ip}"
}
