"""Search videos from the past week with the ScrapeBadger Google Video Search Scraper API.

The same endpoint with a time filter.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-recent.py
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
        "q": "spacex starship",
        "tbs": "qdr:w",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
