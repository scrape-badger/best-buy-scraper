#!/usr/bin/env bash
# Get product questions with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/questions.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/products-sku-questions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/products/6505727/questions" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
