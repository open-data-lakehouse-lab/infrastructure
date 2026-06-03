#!/usr/bin/env bash

set -euo pipefail

# Print that bootstrap is running
echo "Running infrastructure bootstrap..."

# Check that the script is being run from the repository root
if [[ ! -f "Makefile" ]]; then
    echo "Error: This script must be run from the repository root."
    exit 1
fi

# Verify that expected directories exist
REQUIRED_DIRS=(
    "docker/compose"
    "ansible"
    "opentofu"
    "terraform"
    "scripts"
    "docs"
)

for DIR in "${REQUIRED_DIRS[@]}"; do
    if [[ ! -d "$DIR" ]]; then
        echo "Error: Required directory $DIR is missing."
        exit 1
    fi
done

echo "Infrastructure foundation bootstrap completed successfully."
