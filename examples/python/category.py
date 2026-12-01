"""Browse a category with the ScrapeBadger Best Buy Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/category.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/category
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/bestbuy/category",
    headers={"X-API-Key": API_KEY},
    params={
        "category_id": "pcmcat331200050001",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
