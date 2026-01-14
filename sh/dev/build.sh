#!/bin/bash
set -e

# Warna
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

# Gunakan nama variabel yang berbeda agar tidak bentrok dengan sistem
export USER_ID=$(id -u)
export GROUP_ID=$(id -g)

PROJECT_NAME="app_with_postgres"
COMPOSE_FILE="docker-compose-dev.yaml"

echo -e "${BLUE}🔧 Fixing host permissions for ./src...${NC}"

# Buat folder jika belum ada dan pastikan milik user saat ini
if [ ! -d "src" ]; then
    mkdir -p src
fi
sudo chown -R $USER:$USER src

echo -e "${BLUE}🚀 Starting Docker build for ${PROJECT_NAME}...${NC}"

# Jalankan docker compose
docker compose -p $PROJECT_NAME -f "$COMPOSE_FILE" up -d --build

echo -e "\n${GREEN}✅ Containers are up!${NC}"
docker logs -f composer_app_with_postgres

