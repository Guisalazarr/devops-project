#!/bin/bash
set -euo pipefail

DEPLOY_DIR="${1:-/home/ec2-user/devops-app}"
PORT="${PORT:-3000}"
HEALTH_URL="http://localhost:${PORT}/health"
MAX_RETRIES=30
RETRY_INTERVAL=2

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

health_check() {
  local retries=0
  while [ $retries -lt $MAX_RETRIES ]; do
    if curl -sf "$HEALTH_URL" > /dev/null 2>&1; then
      log "Aplicação saudável."
      return 0
    fi
    retries=$((retries + 1))
    log "Health check $retries/$MAX_RETRIES..."
    sleep $RETRY_INTERVAL
  done
  return 1
}

log "=== Iniciando deploy em $DEPLOY_DIR ==="

cd "$DEPLOY_DIR"

log "Build e start da aplicação..."
docker compose -f docker-compose.prod.yml up --build -d

log "Verificando saúde da aplicação..."
if health_check; then
  log "=== Deploy concluído com sucesso! ==="
  log "URL: http://localhost:${PORT}"
else
  log "ERRO: Health check falhou. Revertendo..."
  docker compose -f docker-compose.prod.yml down
  exit 1
fi

docker image prune -f
log "Imagens antigas removidas."
