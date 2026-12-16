#!/usr/bin/env bash 
set -euo pipefail



for container in sis-app sis-db; do
    if sudo docker container inspect "$container" >/dev/null 2>&1; then
        sudo docker stop "$container"
        if sudo docker container inspect "$container" >/dev/null 2>&1; then
            sudo docker rm "$container"
        fi
    fi 
done 

if sudo docker network inspect sis-network >/dev/null 2>&1; then
    sudo docker network rm sis-network
fi

echo "Project stopped. Database data kept in sis-data."

