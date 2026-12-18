<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Boligsiden Scraper API by Piloterr – scrape Boligsiden data as JSON" width="100%"></a>
</p>

# Boligsiden Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Boligsiden Scraper API** lets you extract public data from Boligsiden as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Boligsiden Property API** — Read one Boligsiden home for sale, including its price, address, description, photos, and agent.
- **Boligsiden Search API** — List homes for sale on Boligsiden for a keyword or a search URL, with price, address, and property type.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Boligsiden Property API](#boligsiden-property-api) | `/v2/boligsiden/property` | 100 | Read one Boligsiden home for sale, including its price, address, description, photos, and agent. |
| [Boligsiden Search API](#boligsiden-search-api) | `/v2/boligsiden/search` | 100 | List homes for sale on Boligsiden for a keyword or a search URL, with price, address, and property type. |

## Table of contents

- [How it works](#how-it-works)
- [Boligsiden Property API](#boligsiden-property-api)
- [Boligsiden Search API](#boligsiden-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Boligsiden Property API

Read one Boligsiden home for sale, including its price, address, description, photos, and agent.

`GET | POST https://api.piloterr.com/v2/boligsiden/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Property URL under /adresse/. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/boligsiden/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.boligsiden.dk/adresse/aspevej-19-9690-fjerritslev",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BoligsidenProperty = {
  id?: string;
  url?: string;
  area?: number;
  city?: string;
  name?: string;
  image?: string;
  place?: string;
  price?: number;
  rooms?: number;
  floors?: number;
  images?: string[];
  street?: string;
  toilets?: number;
  headline?: string;
  latitude?: number;
  location?: string;
  lot_area?: number;
  bathrooms?: number;
  longitude?: number;
  posted_at?: string;
  year_built?: number;
  description?: string;
  postal_code?: string;
  seller_name?: string;
  down_payment?: number;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.boligsiden.dk/adresse/aspevej-19-9690-fjerritslev",
});

const response = await fetch(`https://api.piloterr.com/v2/boligsiden/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BoligsidenProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/boligsiden/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.boligsiden.dk/adresse/aspevej-19-9690-fjerritslev"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "e4e36066-b21c-4d56-b549-da9aa76ed63e",
  "url": "https://www.boligsiden.dk/adresse/aspevej-19-9690-fjerritslev",
  "area": 99,
  "city": "Fjerritslev",
  "name": "Aspevej 19, 9690 Fjerritslev",
  "image": "https://images.boligsiden.dk/images/case/e4e36066-b21c-4d56-b549-da9aa76ed63e/1440x960/879ab770-243d-411b-9e49-3fa704afd6d8.webp?h=ea58b3…",
  "place": "Brøndum",
  "price": 1765000,
  "rooms": 5,
  "floors": 1,
  "images": [
    "https://images.boligsiden.dk/images/case/e4e36066-b21c-4d56-b549-da9aa76ed63e/1440x960/879ab770-243d-411b-9e49-3fa704afd6d8.webp?h=ea58b3…"
  ],
  "street": "Aspevej 19",
  "toilets": 2,
  "headline": "Skøn sommerhusidyl i Kollerups Klits kuperede terræn!",
  "latitude": 57.10293,
  "location": "Aspevej 19, Brøndum, 9690 Fjerritslev",
  "lot_area": 2890,
  "bathrooms": 2,
  "longitude": 9.287196,
  "posted_at": "2026-12-18",
  "year_built": 2011,
  "description": "Under åben himmel i Kollerups smukke, kuperede terræn ligger dette hyggelige og særdeles indbydende sommerhus – klar til at danne rammern…",
  "postal_code": "9690",
  "seller_name": "example",
  "down_payment": 90000
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `area` | integer |  |
| `city` | string |  |
| `name` | string |  |
| `image` | string |  |
| `place` | string |  |
| `price` | integer |  |
| `rooms` | integer |  |
| `floors` | integer |  |
| `images` | string[] |  |
| `street` | string |  |
| `toilets` | integer |  |
| `headline` | string |  |
| `latitude` | number |  |
| `location` | string |  |
| `lot_area` | integer |  |
| `bathrooms` | integer |  |
| `longitude` | number |  |
| `posted_at` | string |  |
| `year_built` | integer |  |
| `description` | string |  |
| `postal_code` | string |  |
| `seller_name` | string |  |
| `down_payment` | integer |  |

## Boligsiden Search API

List homes for sale on Boligsiden for a keyword or a search URL, with price, address, and property type.

`GET | POST https://api.piloterr.com/v2/boligsiden/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Boligsiden search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/boligsiden/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.boligsiden.dk/tilsalg",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BoligsidenSearch = {
  results?: {
    id?: string;
    url?: string;
    area?: number;
    name?: string;
    image?: string;
    price?: number;
    rooms?: number;
    realtor?: string;
    location?: string;
    lot_area?: number;
    year_built?: number;
    energy_label?: unknown;
    monthly_cost?: number;
    price_display?: string;
    price_per_sqm?: number;
    property_type?: string;
    days_on_market?: number;
    monthly_cost_display?: string;
    price_per_sqm_display?: string;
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
  "query": "https://www.boligsiden.dk/tilsalg",
});

const response = await fetch(`https://api.piloterr.com/v2/boligsiden/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BoligsidenSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/boligsiden/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.boligsiden.dk/tilsalg"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "e4e36066-b21c-4d56-b549-da9aa76ed63e",
      "url": "https://www.boligsiden.dk/adresse/aspevej-19-9690-fjerritslev",
      "area": 99,
      "name": "Aspevej 19, 9690 Fjerritslev",
      "image": "https://images.boligsiden.dk/images/case/e4e36066-b21c-4d56-b549-da9aa76ed63e/600x400/879ab770-243d-411b-9e49-3fa704afd6d8.webp?h=ea58b30…",
      "price": 1765000,
      "rooms": 5,
      "realtor": "EDC Fjerritslev",
      "location": "Aspevej 19, Brøndum, 9690 Fjerritslev",
      "lot_area": 2890,
      "year_built": 2011,
      "energy_label": null,
      "monthly_cost": 1721,
      "price_display": "1.765.000 kr.",
      "price_per_sqm": 16971,
      "property_type": "Fritidsbolig",
      "days_on_market": 0,
      "monthly_cost_display": "1.721 kr./md.",
      "price_per_sqm_display": "16.971 kr."
    }
  ],
  "pagination": {
    "next": "https://www.boligsiden.dk/tilsalg?page=2",
    "page": 1,
    "per_page": 50,
    "total_pages": 200,
    "total_results": 40699
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].area` | integer |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rooms` | integer |  |
| `results[].realtor` | string |  |
| `results[].location` | string |  |
| `results[].lot_area` | integer |  |
| `results[].year_built` | integer |  |
| `results[].energy_label` | null |  |
| `results[].monthly_cost` | integer |  |
| `results[].price_display` | string |  |
| `results[].price_per_sqm` | integer |  |
| `results[].property_type` | string |  |
| `results[].days_on_market` | integer |  |
| `results[].monthly_cost_display` | string |  |
| `results[].price_per_sqm_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Boligsiden plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Boligsiden?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/boligsiden/property` **100**, `/v2/boligsiden/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Boligsiden API return?

Each endpoint returns structured JSON: **Boligsiden Property** — `id`, `url`, `area`, `city`, `name`, `image`; **Boligsiden Search** — `results[]`, `results[].id`, `results[].url`, `results[].area`, `results[].name`, `results[].image`.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Boligsiden is a trademark of its respective owner. This repository is not affiliated with or endorsed by Boligsiden. Examples are released under the MIT license.</sub>
