#!/usr/bin/env bash
# Get laptop and computer deals with the ScrapeBadger Best Buy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/deals.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/deals

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bestbuy/deals" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
