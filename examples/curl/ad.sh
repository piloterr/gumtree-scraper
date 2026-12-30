#!/usr/bin/env bash
# Gumtree Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/gumtree/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.gumtree.com/p/sofas-couches/two-soft-leather-sofas-see-details-below-at-haven-trust-charity-shop/1805500270
