#!/usr/bin/env bash

set -euo pipefail

echo "Validating infrastructure foundation..."

REQUIRED_FILES=(
    "docker/compose/base.yml"
    "ansible/inventories/local/hosts.yml"
    "opentofu/environments/local/main.tf"
    "terraform/environments/local/main.tf"
)

MISSING_FILES=0

for FILE in "${REQUIRED_FILES[@]}"; do
    if [[ ! -f "$FILE" ]]; then
        echo "Error: Required file $FILE is missing."
        MISSING_FILES=1
    fi
done

if [[ $MISSING_FILES -ne 0 ]]; then
    echo "Infrastructure validation failed."
    exit 1
fi

echo "Infrastructure foundation validation successful."
