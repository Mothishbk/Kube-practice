#!/usr/bin/env bash
set -euo pipefail
for c in docker kubectl kind curl; do
  command -v $c >/dev/null || { echo "Missing $c"; exit 1; }
done
echo "Prerequisites OK"
