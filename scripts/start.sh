#!/usr/bin/env bash 
set -euo pipefail 

cd "$(dirname "$0")/.."

sudo docker network inspect sis-network >/dev/null 2>&1 || sudo docker network create sis-network

sudo docker volume create sis-data 

if sudo docker container inspect sis-db >/dev/null 2>&1; then 
   sudo docker start sis-db
else 
   sudo docker run -d --name sis-db \
       --network sis-network \
       --env-file .env \
       -v sis-data:/var/lib/postgresql \
       postgres:latest
fi
echo "Waiting for PostgreSQL..."

for _ in {1..30}; do 
    sudo docker exec sis-db pg_isready -h localhost && break
    sleep 2
done 

sudo docker exec sis-db pg_isready -h localhost
echo "PostgreSQL is ready."

{ sudo docker exec -i sis-db sh -c 'psql -v ON_ERROR_STOP=1 -U "${POSTGRES_USER:?POSTGRES_USER missing}" -d "${POSTGRES_DB:?POSTGRES_DB missing}"'; } < sql/schema.sql

sudo docker build -t sis-app .

sudo docker run --rm --name sis-app \
     --network sis-network \
     --env-file .env \
     sis-app sh -c '
         export PGHOST="$DB_HOST" PGPORT="$DB_PORT"
         export PGDATABASE="$POSTGRES_DB" PGUSER="$POSTGRES_USER"
         export PGPASSWORD="$POSTGRES_PASSWORD"
         exec ./sis "$@"
    ' sh "$@"
