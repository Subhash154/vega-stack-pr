output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.app.public_ip
}

output "instance_id" {
  value = aws_instance.app.id
}

output "directus_url" {
  description = "Directus URL"
  value       = "http://${aws_instance.app.public_ip}:8055"
}

output "private_key_pem" {
  description = "Private key (PEM) for SSH access"
  value       = tls_private_key.deploy_key.private_key_pem
  sensitive   = true
}
