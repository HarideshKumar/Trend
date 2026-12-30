output "instance_id" {
  description = "Terraform EC2 instance ID"
  value       = aws_instance.devops_server.id
}

output "public_ip" {
  description = "Terraform EC2 public IP"
  value       = aws_instance.devops_server.public_ip
}

output "public_dns" {
  description = "Terraform EC2 public DNS"
  value       = aws_instance.devops_server.public_dns
}

output "instance_type" {
  description = "Terraform EC2 instance type"
  value       = aws_instance.devops_server.instance_type
}
