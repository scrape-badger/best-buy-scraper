#!/usr/bin/env bash
# List supported markets with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/markets.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/markets

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/markets" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
