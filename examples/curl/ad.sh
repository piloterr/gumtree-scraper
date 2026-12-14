#!/usr/bin/env bash
# Gumtree Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/gumtree/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.gumtree.com/p/other-bikes/2025-giant-ar1-medium-gravel-bike/1805940481
