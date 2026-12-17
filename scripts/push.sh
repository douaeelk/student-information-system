#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 TAG" >&2
    exit 1
fi

cd "$(dirname "$0")/.."
image="douaeelkharrat/sis-project-app:$1"

sudo docker build -t "$image" .
sudo docker push "$image"
