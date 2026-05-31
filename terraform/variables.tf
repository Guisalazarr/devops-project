variable "aws_region" {
  description = "Região AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome do projeto (usado para nomear recursos)"
  type        = string
  default     = "devops-app"
}

variable "environment" {
  description = "Ambiente de implantação (dev, staging, production)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "production"], var.environment)
    error_message = "O ambiente deve ser dev, staging ou production."
  }
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "Nome do key pair AWS para acesso SSH"
  type        = string
  default     = ""
}

variable "ssh_allowed_cidr" {
  description = "CIDR permitido para acesso SSH (use seu IP: x.x.x.x/32)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "docker_image" {
  description = "Imagem Docker da aplicação"
  type        = string
  default     = "seu-usuario/devops-app:latest"
}
