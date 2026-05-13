#!/usr/bin/env bash
set -euo pipefail

REG_NAME="local-registry"
REG_PORT="5000"

echo "Ensuring local registry is running..."

if docker ps --format '{{.Names}}' | grep -q "^${REG_NAME}$"; then
  echo "Registry already running."
elif docker ps -a --format '{{.Names}}' | grep -q "^${REG_NAME}$"; then
  echo "Registry container exists but is stopped. Starting it..."
  docker start "${REG_NAME}"
else
  echo "Creating new registry container..."
  docker run -d --restart=always \
    -p "${REG_PORT}:5000" \
    --name "${REG_NAME}" \
    registry:2
fi

echo "✅ Registry ready:"
docker ps --filter "name=${REG_NAME}"
