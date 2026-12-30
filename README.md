<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=scanboat-scraper"><img src="images/banner.png" alt="Scanboat Scraper API by Piloterr – scrape Scanboat data as JSON" width="100%"></a>
</p>

# Scanboat Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=scanboat-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Scanboat Scraper API** lets you extract public data from Scanboat as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Scanboat Ad API** — Scanboat ad API: one boat listing with price, year, engine hours and power, dimensions, photos and seller.
- **Scanboat Search API** — Search boats for sale on Scanboat by keyword or listing URL, with price, year, boat type, country and photo.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Scanboat Ad API](#scanboat-ad-api) | `/v2/scanboat/ad` | 100 | Scanboat ad API |
| [Scanboat Search API](#scanboat-search-api) | `/v2/scanboat/search` | 100 | Search boats for sale on Scanboat by keyword or listing URL, with price, year, boat type, country and photo. |

## Table of contents

- [How it works](#how-it-works)
- [Scanboat Ad API](#scanboat-ad-api)
- [Scanboat Search API](#scanboat-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=scanboat-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Scanboat Ad API

Scanboat ad API: one boat listing with price, year, engine hours and power, dimensions, photos and seller.

`GET | POST https://api.piloterr.com/v2/scanboat/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a Scanboat ad: a /boat-market/boats/ address ending with the listing id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/scanboat/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.scanboat.com/en/boat-market/boats/motorboat-bavaria-420-virtess-17556007",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ScanboatAd = {
  id?: string;
  url?: string;
  fuel?: string;
  hull?: string;
  make?: string;
  name?: string;
  year?: number;
  image?: string;
  price?: number;
  beam_m?: number;
  engine?: string;
  images?: string[];
  draft_m?: number;
  currency?: string;
  length_m?: number;
  location?: string;
  boat_type?: string;
  condition?: string;
  description?: string;
  seller_name?: string;
  engine_hours?: number;
  engine_power?: number;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.scanboat.com/en/boat-market/boats/motorboat-bavaria-420-virtess-17556007",
});

const response = await fetch(`https://api.piloterr.com/v2/scanboat/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ScanboatAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/scanboat/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.scanboat.com/en/boat-market/boats/motorboat-bavaria-420-virtess-17556007"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "17556007",
  "url": "https://www.scanboat.com/en/boat-market/boats/motorboat-bavaria-420-virtess-17556007",
  "fuel": "Diesel",
  "hull": "Fibreglass",
  "make": "Bavaria Yachtbau Motor",
  "name": "Bavaria 420 Virtess",
  "year": 2016,
  "image": "https://www.scanboat.com/images/boats/motorboat-bavaria-420-virtess-scanboat-picture-31374771.jpg",
  "price": 430000,
  "beam_m": 4.2,
  "engine": "Volvo Penta",
  "images": [
    "https://www.scanboat.com/images/boats/motorboat-bavaria-420-virtess-scanboat-picture-31374771.jpg",
    "https://www.scanboat.com/images/boats/motorboat-bavaria-420-virtess-scanboat-picture-31374772.jpg"
  ],
  "draft_m": 0.92,
  "currency": "EUR",
  "length_m": 13.6,
  "location": "Put Gradine 1, HR 22243 Murter, Croatia",
  "boat_type": "Motorboat",
  "condition": "used",
  "description": "The seller of Bavaria 420 Virtess, build year 2016 is Dalmatia Yachting d.o.o..",
  "seller_name": "example",
  "engine_hours": null,
  "engine_power": 858,
  "price_display": "430,000 EUR"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Listing id. |
| `url` | string | Listing URL. |
| `fuel` | string | Fuel. |
| `hull` | string | Hull material. |
| `make` | string | Builder. |
| `name` | string | Boat name. |
| `year` | integer | Build year. |
| `image` | string | First photo URL. |
| `price` | integer | Asking price. |
| `beam_m` | number | Beam in metres, or null. |
| `engine` | string | Engine make or model. |
| `images` | string[] | Up to 12 photo URLs. |
| `draft_m` | number | Depth in metres, or null. |
| `currency` | string | Currency code. |
| `length_m` | number | Length as entered on the listing, normally in metres. |
| `location` | string | Seller location, or null. |
| `boat_type` | string | Boat type, such as Motorboat or Sailingboat. |
| `condition` | string | used, new or null. |
| `description` | string | Listing text. |
| `seller_name` | string | Seller name, or null. |
| `engine_hours` | number | Engine hours, or null. |
| `engine_power` | integer | Total engine power in horsepower. |
| `price_display` | string | Price with its currency label. |

## Scanboat Search API

Search boats for sale on Scanboat by keyword or listing URL, with price, year, boat type, country and photo.

`GET | POST https://api.piloterr.com/v2/scanboat/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Scanboat listing URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/scanboat/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.scanboat.com/en/boat-market/boats",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ScanboatSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    currency?: string;
    headline?: string;
    location?: string;
    boat_type?: string;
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
  "query": "https://www.scanboat.com/en/boat-market/boats",
});

const response = await fetch(`https://api.piloterr.com/v2/scanboat/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ScanboatSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/scanboat/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.scanboat.com/en/boat-market/boats"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "17550037",
      "url": "https://www.scanboat.com/en/boat-market/boats/motorboat-campion-542sc-17550037",
      "name": "Campion 542SC",
      "year": 2005,
      "image": "https://www.scanboat.com/images/boats/motorboat-campion-542sc-scanboat-picture-31512053_thumb.jpg",
      "price": 26862,
      "currency": "EUR",
      "headline": "Perfect Condition! Mega Discou...",
      "location": "Denmark",
      "boat_type": "Motorboat",
      "price_display": "26,862 EUR"
    }
  ],
  "pagination": {
    "next": "https://www.scanboat.com/en/boat-market/boats?page=2",
    "page": 1,
    "per_page": 12,
    "total_pages": 964,
    "total_results": 14447
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings: id, name, url, price, price_display, currency, year, boat_type, location, headline, image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].headline` | string |  |
| `results[].location` | string |  |
| `results[].boat_type` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (listings on this page), total_results (can be null), total_pages and next (URL of the next page, or null). |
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
- **One API key, hundreds of sources** — Scanboat plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=scanboat-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Scanboat?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/scanboat/ad` **100**, `/v2/scanboat/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=scanboat-scraper) for plans.

### What data does the Scanboat API return?

Each endpoint returns structured JSON: **Scanboat Ad** — `id`, `url`, `fuel`, `hull`, `make`, `name`; **Scanboat Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].year`, `results[].image`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=scanboat-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=scanboat-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=scanboat-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=scanboat-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Scanboat is a trademark of its respective owner. This repository is not affiliated with or endorsed by Scanboat. Examples are released under the MIT license.</sub>
