#!/bin/bash
set -e

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

PROJECT_NAME="app_with_postgres" 
SOURCE="${BASH_SOURCE[2]:-${BASH_SOURCE[0]}}"
SCRIPT_DIR="$( cd "$( dirname "$SOURCE" )/../.." && pwd )" 
COMPOSE_FILE="$SCRIPT_DIR/docker-compose-dev.yaml"

echo -e "${BLUE}🔎 Checking Status for all containers in project: ${PROJECT_NAME}...${NC}"

if [ ! -f "$COMPOSE_FILE" ]; then
    echo -e "${RED}❌ ERROR: docker-compose-dev.yaml file not found at: $COMPOSE_FILE${NC}"
    exit 1
fi

# PERBAIKAN: Gunakan --all agar semua container dalam project terdeteksi
CONTAINERS=$(docker compose -p "$PROJECT_NAME" -f "$COMPOSE_FILE" ps -a -q)

if [ -z "$CONTAINERS" ]; then
    echo -e "${YELLOW}⚠️ No containers found for project ${PROJECT_NAME}.${NC}"
    exit 0
fi

for CONTAINER_ID in $CONTAINERS; do
    CONTAINER_NAME=$(docker inspect --format='{{.Name}}' "$CONTAINER_ID" | sed 's/\///')
    HEALTH_STATUS=$(docker inspect --format='{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$CONTAINER_ID")
    STANDARD_STATUS=$(docker inspect --format='{{.State.Status}}' "$CONTAINER_ID")

    echo "--------------------------------------------------------"
    echo -e "Container: ${BLUE}**$CONTAINER_NAME**${NC}"
    
    # Status warna untuk Container Status
    if [ "$STANDARD_STATUS" == "running" ]; then
        echo -e "  Container Status: ${GREEN}**$STANDARD_STATUS**${NC}"
    else
        echo -e "  Container Status: ${RED}**$STANDARD_STATUS**${NC}"
    fi

    # Display Healthcheck Status
    if [ "$HEALTH_STATUS" != "none" ]; then
        case "$HEALTH_STATUS" in
            "healthy") COLOR=$GREEN ;;
            "starting") COLOR=$YELLOW ;;
            "unhealthy") COLOR=$RED ;;
            *) COLOR=$NC ;;
        esac
        echo -e "  Healthcheck: ${COLOR}**$HEALTH_STATUS**${NC}"
    else
        # Jika tidak ada healthcheck di docker-compose.yml
        echo -e "  Healthcheck: ${NC}N/A (No healthcheck defined)${NC}"
    fi
done

echo "--------------------------------------------------------"