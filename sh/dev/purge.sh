#!/bin/bash
set -e

# Color codes
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

PROJECT_NAME="app_with_postgres" 
SOURCE="${BASH_SOURCE[2]:-${BASH_SOURCE[0]}}"
SCRIPT_DIR="$( cd "$( dirname "$SOURCE" )/../.." && pwd )"
COMPOSE_FILE="$SCRIPT_DIR/docker-compose-dev.yaml"
src_DIR="$SCRIPT_DIR/src"

echo -e "${YELLOW}⚠️  WARNING: TOTAL Project Purge + Docker Cleanup${NC}"
read -p "Are you sure you want to proceed? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${RED}Purge cancelled.${NC}"
    exit 1
fi

echo -e "\n${RED}🗑️  1. Removing project containers and volumes...${NC}"
if [ -f "$COMPOSE_FILE" ]; then
    docker compose -p $PROJECT_NAME -f "$COMPOSE_FILE" down -v --remove-orphans
fi

echo -e "${RED}🗑️  2. Removing project-related images...${NC}"
IMAGES=$(docker images -a | grep -E "app_with_postgres|laravel_src|postgres_src|nginx_src|composer_src|node_src" | awk '{print $3}')
if [ -n "$IMAGES" ]; then
    docker rmi -f $IMAGES
fi

echo -e "${RED}🗑️  3. Running Global Docker Prune (Safe for other projects)...${NC}"
# docker container prune: Hanya hapus container yang statusnya 'exited'
docker container prune -f

# docker volume prune: Hanya hapus volume yang tidak dipakai container manapun
docker volume prune -f

# docker image prune: Hanya hapus 'dangling images' (tanpa tag)
docker image prune -f

# docker system prune: Membersihkan build cache & network yang tidak terpakai
# (Tanpa -a agar image project lain tetap aman)
docker system prune -f

echo -e "${RED}🗑️  4. Deleting source code folder: $src_DIR...${NC}"
if [ -d "$src_DIR" ]; then
    sudo rm -rf "$src_DIR"
fi

echo -e "\n${RED}✅ PURGE COMPLETED! System cleaned and project files removed.${NC}"