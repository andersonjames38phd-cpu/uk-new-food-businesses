#!/usr/bin/env bash
# UK New Food Businesses - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~uk-new-food-businesses"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New restaurants in London (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "businessTypes": [
      "Restaurant/Cafe/Canteen"
    ],
    "regions": [
      "London"
    ],
    "onlyWithAddress": true,
    "maxResults": 200
  }'

# 2. Takeaways in Manchester and Leeds (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "businessTypes": [
      "Takeaway/sandwich shop"
    ],
    "postcodes": [
      "M",
      "LS"
    ],
    "maxResults": 200
  }'

# 3. Only businesses added since the last run (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "newerThanId": 2025779,
    "maxResults": 1000
  }'
