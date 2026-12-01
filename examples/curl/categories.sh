#!/usr/bin/env bash
# Find categories with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/categories.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/categories

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/categories" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=headphones'
