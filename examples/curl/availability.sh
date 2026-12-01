#!/usr/bin/env bash
# Check shipping and store pickup with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/availability.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/products-sku-availability

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/products/6505727/availability" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'zip_code=55423' \
  --data-urlencode 'store_id=7'
