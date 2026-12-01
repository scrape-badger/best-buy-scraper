// Check shipping and store pickup with the ScrapeBadger Best Buy Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/availability.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/bestbuy/products-sku-availability

const sku = '6505727';
const params = new URLSearchParams({
  zip_code: '55423',
  store_id: '7',
});

const response = await fetch(`https://scrapebadger.com/v1/bestbuy/products/${encodeURIComponent(sku)}/availability?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
