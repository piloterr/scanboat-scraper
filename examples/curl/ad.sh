#!/usr/bin/env bash
# Scanboat Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/scanboat/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.scanboat.com/en/boat-market/boats/motorboat-bavaria-420-virtess-17556007
