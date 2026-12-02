// Search videos in another country and language with the ScrapeBadger Google Video Search Scraper API.
//
// The same endpoint as a searcher in France sees it.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-country.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-videos/search-google-videos

const params = new URLSearchParams({
  q: 'recette crêpes',
  gl: 'fr',
  hl: 'fr',
});

const response = await fetch(`https://scrapebadger.com/v1/google/videos/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
