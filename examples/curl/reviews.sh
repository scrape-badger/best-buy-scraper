#!/usr/bin/env bash
# Get product reviews with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/products-sku-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/products/6505727/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
