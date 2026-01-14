#!/bin/bash
set -e

# Color codes
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

PROJECT_NAME="app_with_postgres" 
SOURCE="${BASH_SOURCE[2]:-${BASH_SOURCE[0]}}"
SCRIPT_DIR="$( cd "$( dirname "$SOURCE" )/../.." && pwd )"
COMPOSE_FILE="$SCRIPT_DIR/docker-compose-dev.yaml"

echo -e "${BLUE}🛑 Stopping and removing containers for ${PROJECT_NAME}...${NC}"

# Stop and remove containers, networks, and images defined in the compose file
docker compose -p $PROJECT_NAME -f "$COMPOSE_FILE" down

echo -e "\n${RED}👋 ${PROJECT_NAME} has been shut down.${NC}"