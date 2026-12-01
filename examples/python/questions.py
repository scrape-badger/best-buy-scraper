"""Get product questions with the ScrapeBadger Best Buy Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/questions.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/products-sku-questions
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

sku = "6505727"

response = requests.get(
    f"https://scrapebadger.com/v1/bestbuy/products/{sku}/questions",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
