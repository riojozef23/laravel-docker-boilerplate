#!/bin/bash
# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

# Pastikan nama sesuai dengan yang ada di docker-compose-dev.yaml
CONTAINERS=(
  "laravel_app_with_postgres"
  "nginx_app_with_postgres"
  "composer_app_with_postgres"
  "node_app_with_postgres"
  "postgres_src"
)

echo -e "${BLUE}🛑 Stopping and Removing all related containers...${NC}"

for container in "${CONTAINERS[@]}"; do
  # Cek apakah container ada (baik running maupun stopped)
  if [ "$(docker ps -aq -f name=^${container}$)" ]; then
    echo -e "Removing container: ${container} ..."
    docker rm -f "$container" # -f akan men-stop lalu menghapus sekaligus
  else
    echo -e "Container ${container} does not exist."
  fi
done

echo -e "\n${GREEN}✅ Cleanup done. No more name conflicts.${NC}"