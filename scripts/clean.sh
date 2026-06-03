#!/usr/bin/env bash

set -euo pipefail

echo "Cleaning generated infrastructure artifacts..."

GEN_DIRS=(
    ".tmp"
    ".cache"
)

for DIR in "${GEN_DIRS[@]}"; do
    if [[ -d "$DIR" ]]; then
        echo "Removing $DIR/..."
        rm -rf "$DIR"
    fi
done

echo "Infrastructure cleanup completed successfully."
