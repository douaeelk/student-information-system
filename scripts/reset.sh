#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ${1:-} != --reset ]]; then
    echo "Usage: $0 --reset" >&2
    echo "This deletes all student records in the sis-data volume." >&2
    exit 1
fi

cd "$(dirname "$0")/.."

./scripts/stop.sh

db_volume=$(sudo docker volume ls -q --filter 'name=^sis-data$')
if [[ -n "$db_volume" ]]; then
    sudo docker volume rm "$db_volume"
fi

exec ./scripts/start.sh
