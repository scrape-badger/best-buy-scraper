#!/usr/bin/env bash
# Get product details with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/product.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/products-sku

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/products/6505727" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
