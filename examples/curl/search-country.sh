#!/usr/bin/env bash
# Search videos in another country and language with the ScrapeBadger Google Video Search Scraper API.
# The same endpoint as a searcher in France sees it.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-country.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-videos/search-google-videos

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/videos/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=recette crêpes' \
  --data-urlencode 'gl=fr' \
  --data-urlencode 'hl=fr'
