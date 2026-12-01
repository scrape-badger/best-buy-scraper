#!/usr/bin/env bash
# Search Best Buy products with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=noise cancelling headphones'
