"""Search videos in another country and language with the ScrapeBadger Google Video Search Scraper API.

The same endpoint as a searcher in France sees it.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-country.py
Docs: https://docs.scrapebadger.com/api-reference/google/google-videos/search-google-videos
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/google/videos/search",
    headers={"X-API-Key": API_KEY},
    params={
        "q": "recette crêpes",
        "gl": "fr",
        "hl": "fr",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
