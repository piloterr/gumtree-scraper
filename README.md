<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gumtree-scraper"><img src="images/banner.png" alt="Gumtree Scraper API by Piloterr – scrape Gumtree data as JSON" width="100%"></a>
</p>

# Gumtree Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gumtree-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Gumtree Scraper API** lets you extract public data from Gumtree as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Gumtree Ad API** — Read one Gumtree ad from its URL: price, location, condition, publication time, description, photos and seller name, returned as JSON.
- **Gumtree Search API** — Search Gumtree classified ads by keyword or search URL and get titles, prices in pounds, locations, text and paging as JSON.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Gumtree Ad API](#gumtree-ad-api) | `/v2/gumtree/ad` | 200 | Read one Gumtree ad from its URL |
| [Gumtree Search API](#gumtree-search-api) | `/v2/gumtree/search` | 200 | Search Gumtree classified ads by keyword or search URL and get titles, prices in pounds, locations, text and paging as JSON. |

## Table of contents

- [How it works](#how-it-works)
- [Gumtree Ad API](#gumtree-ad-api)
- [Gumtree Search API](#gumtree-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gumtree-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Gumtree Ad API

Read one Gumtree ad from its URL: price, location, condition, publication time, description, photos and seller name, returned as JSON.

`GET | POST https://api.piloterr.com/v2/gumtree/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of one Gumtree ad, with /p/ in its path. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/gumtree/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.gumtree.com/p/sofas-couches/two-soft-leather-sofas-see-details-below-at-haven-trust-charity-shop/1805500270",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GumtreeAd = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  images?: string[];
  currency?: string;
  location?: string;
  condition?: string;
  description?: string;
  seller_name?: string;
  published_at?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.gumtree.com/p/sofas-couches/two-soft-leather-sofas-see-details-below-at-haven-trust-charity-shop/1805500270",
});

const response = await fetch(`https://api.piloterr.com/v2/gumtree/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GumtreeAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/gumtree/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.gumtree.com/p/sofas-couches/two-soft-leather-sofas-see-details-below-at-haven-trust-charity-shop/1805500270"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "1805500270",
  "url": "https://www.gumtree.com/p/sofas-couches/two-soft-leather-sofas-see-details-below-at-haven-trust-charity-shop/1805500270",
  "name": "TWO SOFT-LEATHER SOFAS (SEE DETAILS BELOW) at HAVEN TRUST CHARITY SHOP",
  "image": "https://img.gumtree.com/ePR8PyKf84wPHx7_RYmEag/f02ae96c5c0144aaa9_483efd3a7358/86",
  "price": 195,
  "images": [
    "https://img.gumtree.com/ePR8PyKf84wPHx7_RYmEag/f02ae96c5c0144aaa9_483efd3a7358/86",
    "https://img.gumtree.com/ePR8PyKf84wPHx7_RYmEag/623d5e9b65574621b5_43105979bb74/86"
  ],
  "currency": "GBP",
  "location": "Basford, Nottinghamshire",
  "condition": "used",
  "description": "TWO SAME SIZE BROWN SOFT-LEATHER SOFAS AND FOOTREST IN EXCELLENT CONDITION - 196m wide x 98cm deep - at HAVEN TRUST CHARITY SHOP...",
  "seller_name": "example",
  "published_at": "2026-11-29T20:15:04.777Z",
  "price_display": "£195"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number on Gumtree. |
| `url` | string | URL of the ad. |
| `name` | string | Title of the ad. |
| `image` | string | URL of the first photo. |
| `price` | integer | Asking price. |
| `images` | string[] | URLs of the photos. |
| `currency` | string | Currency code of the price. |
| `location` | string | Town and county shown on the ad. |
| `condition` | string | Item condition, such as new or used. |
| `description` | string | Text written by the seller. |
| `seller_name` | string | Seller name shown on the ad. |
| `published_at` | string | Publication time, ISO 8601. |
| `price_display` | string | Price with the pound sign. |

## Gumtree Search API

Search Gumtree classified ads by keyword or search URL and get titles, prices in pounds, locations, text and paging as JSON.

`GET | POST https://api.piloterr.com/v2/gumtree/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or Gumtree search URL, up to 700 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/gumtree/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "iphone",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GumtreeSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    delivery?: unknown;
    featured?: boolean;
    location?: string;
    description?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "iphone",
});

const response = await fetch(`https://api.piloterr.com/v2/gumtree/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GumtreeSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/gumtree/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "iphone"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "1806385635",
      "url": "https://www.gumtree.com/p/iphone/iphone-17-pro-max-256gb-blue/1806385635",
      "name": "iPhone 17 pro max 256gb blue",
      "image": "https://img.gumtree.com/ePR8PyKf84wPHx7_RYmEag/d3752b0f3e9144adb8_55478d85d959/86",
      "price": 850,
      "delivery": null,
      "featured": true,
      "location": "North Baddesley, Hampshire",
      "description": "iPhone 17 pro max excellent condition 256gb blue, 4 months old, battery health 100% comes with box and charger, in perfect working order …",
      "price_display": "£850"
    },
    {
      "id": "1806156427",
      "url": "https://www.gumtree.com/p/iphone/apple-iphone-13-pro-rose-gold-512gb/1806156427",
      "name": "Apple iPhone 13 Pro Rose Gold 512GB",
      "image": "https://img.gumtree.com/ePR8PyKf84wPHx7_RYmEag/a1d1243348e8421a9c_dac5da42951f/86",
      "price": 260,
      "delivery": null,
      "featured": true,
      "location": "Harrow, London",
      "description": "Apple iPhone 13 Pro in excellent condition and works perfectly. It’s in the rare colour of rose Gold. With a massive storage of 512GB. Th…",
      "price_display": "£260"
    }
  ],
  "pagination": {
    "next": "https://www.gumtree.com/search?search_category=iphone&search_location=uk&q=iphone&page=2&hitRecallAllCateFlag=true",
    "page": 1,
    "per_page": 33,
    "total_pages": 321,
    "total_results": 10570
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, location, description, image, delivery and featured. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].delivery` | null |  |
| `results[].featured` | boolean |  |
| `results[].location` | string |  |
| `results[].description` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Gumtree plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=gumtree-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Gumtree?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/gumtree/ad` **200**, `/v2/gumtree/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=gumtree-scraper) for plans.

### What data does the Gumtree API return?

Each endpoint returns structured JSON: **Gumtree Ad** — `id`, `url`, `name`, `image`, `price`, `images`; **Gumtree Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=gumtree-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gumtree-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gumtree-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gumtree-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Gumtree is a trademark of its respective owner. This repository is not affiliated with or endorsed by Gumtree. Examples are released under the MIT license.</sub>
