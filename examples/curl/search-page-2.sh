#!/usr/bin/env bash
# Get the next page of video results with the ScrapeBadger Google Video Search Scraper API.
# The same endpoint with `page=1`, for results 11 to 20.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-page-2.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-videos/search-google-videos

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/videos/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=python tutorial for beginners' \
  --data-urlencode 'page=1'
