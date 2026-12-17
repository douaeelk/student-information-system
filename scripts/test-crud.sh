#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

id="TEST-$$-$RANDOM"
email="lina@example.com"

./scripts/start.sh add "$id" Lina Martin Informatique "$email"
trap './scripts/start.sh delete "$id" >/dev/null 2>&1 || true' EXIT

students=$(./scripts/start.sh list)
grep -Fx "$id | Lina | Martin | Informatique | $email" <<< "$students"

./scripts/start.sh update "$id" Lina Martin Mathematiques "$email"
students=$(./scripts/start.sh list)
grep -Fx "$id | Lina | Martin | Mathematiques | $email" <<< "$students"

./scripts/start.sh delete "$id"
trap - EXIT

students=$(./scripts/start.sh list)
if grep -Fq "$id |" <<< "$students"; then
    echo "Test failed: student still exists after deletion." >&2
    exit 1
fi

echo "CRUD integration test passed."