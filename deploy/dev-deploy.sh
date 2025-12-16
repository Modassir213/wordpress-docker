#!/bin/bash
set -e

echo "Deploying DEV environment..."
docker compose -f docker-compose.dev.yml pull
docker compose -f docker-compose.dev.yml down
docker compose -f docker-compose.dev.yml up -d
