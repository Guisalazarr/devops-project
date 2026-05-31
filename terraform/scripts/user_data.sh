#!/bin/bash
set -e

# Atualizar sistema
yum update -y

# Instalar Docker
yum install -y docker
systemctl start docker
systemctl enable docker
usermod -aG docker ec2-user

# Instalar Docker Compose
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" \
  -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Executar a aplicação
docker pull ${docker_image}
docker run -d \
  --name devops-app \
  --restart unless-stopped \
  -p 3000:3000 \
  ${docker_image}

echo "Aplicação iniciada com sucesso!"
