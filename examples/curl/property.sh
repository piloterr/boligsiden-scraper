#!/usr/bin/env bash
# Boligsiden Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/boligsiden/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.boligsiden.dk/adresse/aspevej-19-9690-fjerritslev
