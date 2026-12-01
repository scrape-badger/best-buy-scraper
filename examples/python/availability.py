"""Check shipping and store pickup with the ScrapeBadger Best Buy Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/availability.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/products-sku-availability
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

sku = "6505727"

response = requests.get(
    f"https://scrapebadger.com/v1/bestbuy/products/{sku}/availability",
    headers={"X-API-Key": API_KEY},
    params={
        "zip_code": "55423",
        "store_id": "7",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
