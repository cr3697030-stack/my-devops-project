output "instance_id" {
  description = "LocalStack EC2 instance ID."
  value       = aws_instance.demo.id
}

output "private_ip" {
  description = "Private IP reported by LocalStack."
  value       = aws_instance.demo.private_ip
}
