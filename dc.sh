#!/bin/bash

echo "===== Deployment Started ====="

cd /home/ibyte/devops-setup/wordpress-docker || exit 1

echo "Pulling latest code from GitHub..."
git pull origin main || git pull origin master

echo "Stopping containers..."
docker compose -f docker-compose.dev.yml down

echo "Starting containers..."
docker compose -f docker-compose.dev.yml up -d --build

echo "===== Deployment Finished Successfully ====="


