#!/bin/bash
set -e

# Warna
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

# Pastikan variabel lingkungan ID user tersedia
export USER_ID=$(id -u)
export GROUP_ID=$(id -g)

PROJECT_NAME="app_with_postgres"
COMPOSE_FILE="docker-compose-dev.yaml"

echo -e "${BLUE}🚀 Starting existing containers for ${PROJECT_NAME}...${NC}"

# Menjalankan container yang sudah di-build tanpa melakukan build ulang
docker compose -p $PROJECT_NAME -f "$COMPOSE_FILE" up -d

echo -e "\n${GREEN}✅ Containers are running!${NC}"
echo -e "${BLUE}📺 Showing logs for Node container (Vite)...${NC}"

# Menampilkan logs node agar user tahu status Vite/Asset bundling
docker logs -f node_app_with_postgres