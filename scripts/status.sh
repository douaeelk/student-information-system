#!/usr/bin/env bash
set -euo pipefail

echo "Containers:"
sudo docker ps -a --filter name=sis-app --filter name=sis-db

echo
echo "Network:"
sudo docker network ls --filter name=sis-network

echo
echo "Data volume:"
sudo docker volume ls --filter name=sis-data
