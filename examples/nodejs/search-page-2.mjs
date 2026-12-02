// Get the next page of video results with the ScrapeBadger Google Video Search Scraper API.
//
// The same endpoint with `page=1`, for results 11 to 20.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-page-2.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-videos/search-google-videos

const params = new URLSearchParams({
  q: 'python tutorial for beginners',
  page: '1',
});

const response = await fetch(`https://scrapebadger.com/v1/google/videos/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
