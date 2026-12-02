#!/usr/bin/env bash
# Search videos from the past week with the ScrapeBadger Google Video Search Scraper API.
# The same endpoint with a time filter.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-recent.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-videos/search-google-videos

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/videos/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=spacex starship' \
  --data-urlencode 'tbs=qdr:w'
