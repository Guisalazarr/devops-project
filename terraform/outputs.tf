output "instance_public_ip" {
  description = "IP público da instância EC2"
  value       = aws_instance.app.public_ip
}

output "instance_public_dns" {
  description = "DNS público da instância EC2"
  value       = aws_instance.app.public_dns
}

output "app_url" {
  description = "URL da aplicação"
  value       = "http://${aws_instance.app.public_ip}:3000"
}

output "vpc_id" {
  description = "ID da VPC criada"
  value       = aws_vpc.main.id
}
