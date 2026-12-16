# UK New Food Businesses: Restaurants, Cafes and Takeaways Awaiting Inspection

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/uk-new-food-businesses)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20business-brightgreen)](#pricing)

**Export new UK food businesses that registered with their council and are waiting for their first hygiene inspection.** Each row has the name, type, postcode, council, region and, for premises open to the public, the street address. Filter by type, region, council or postcode. Data comes from the Food Standards Agency. No API key.

On 16 December 2026, 35,554 food businesses were waiting for a first inspection, including 6,520 restaurants and cafes and 3,435 takeaways. 68% list a street address. The newest entries come first.

> **Not in the Apify Store yet.** The actor is built and tested, and the Store page opens once it is published. Until then the links to it will not work. See [our other public data tools](https://apify.com/turboextract).

---

## Why this exists

- The official site shows ratings one business at a time.
- The API mixes rated and unrated businesses unless you know how to ask for the unrated ones.
- There is no registration date, so the newest entries are hard to spot.
- Wholesalers, insurers and EPOS firms want new food businesses every week.

---

## Who this is for

- **Food and drink wholesalers** looking for new accounts
- **EPOS, card payment and delivery platforms**
- **Commercial insurers and brokers**
- **Pest control, waste, cleaning and extraction** firms
- **Food safety trainers and consultants** helping before the first inspection

---

## What you get

```json
{
  "businessName": "Cherry On Top",
  "businessType": "Restaurant/Cafe/Canteen",
  "address": "206 Chester Road, Sunderland",
  "postcode": "SR4 7HE",
  "localAuthority": "Sunderland",
  "region": "North East",
  "ratingStatus": "Awaiting first inspection",
  "scheme": "Food Hygiene Rating Scheme",
  "latitude": 54.9021196,
  "longitude": -1.4020633,
  "councilEmail": "public.health@sunderland.gov.uk",
  "councilWebsite": "http://www.sunderland.gov.uk",
  "councilReference": "000479-26",
  "fhrsId": 2025706,
  "ratingUrl": "https://ratings.food.gov.uk/business/2025706"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Types, regions and filters] --> B[Food Standards Agency API] --> C[Awaiting inspection only] --> D[One row per business, newest first]
```

---

## Quick start

1. Click **Try for free**.
2. Pick **Business types**, like Restaurant/Cafe/Canteen, and **Regions**, like London.
3. Tick **Only with street address** to skip businesses run from private homes.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~uk-new-food-businesses/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"businessTypes":["Restaurant/Cafe/Canteen"],"regions":["London"],"onlyWithAddress":true,"maxResults":200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/uk-new-food-businesses").call(run_input={"businessTypes":["Takeaway/sandwich shop"],"postcodes":["M","LS"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["address"], row["postcode"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `businessTypes` | – | Types, like Takeaway/sandwich shop |
| `regions` | – | UK regions, like London or Scotland |
| `localAuthorities` | – | Council names |
| `postcodes` | – | Postcode areas or starts, like M or SW1A |
| `keywords` | – | Words in the business name |
| `onlyWithAddress` | false | Skip businesses without a street address |
| `newerThanId` | 0 | Only businesses added after this ID |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per business delivered.** 1,000 businesses cost $2.

| Option | Cost |
|---|---|
| **UK New Food Businesses** | **$2 per 1,000 businesses** |
| Paid new restaurant lists | priced per record |
| Searching ratings.food.gov.uk council by council | hours every week |

---

## Common use cases

- **Sales leads** for suppliers and service firms
- **Territory lists** by postcode area
- **Food safety help** offered before the first inspection
- **Market research** on new openings by region
- **Datasets** for analysis or AI

---

## Tips for best results

- For a weekly feed, put the highest fhrsId of your last run in **Newer than ID**. The status message shows it.
- A business can wait a long time for its inspection, so older entries may already be trading or closed. Stay near the top of the list.
- The agency gives no registration date. The ID grows over time, which is how the list is sorted.

---

## Pairs well with

- [UK New Companies](https://apify.com/Turboextract/uk-new-companies): new limited companies from Companies House
- [UK New Charities List](https://apify.com/Turboextract/uk-new-charities): new charities in England and Wales
- [New Restaurant Openings](https://apify.com/Turboextract/new-restaurant-openings): the same idea for New York and Chicago

---

## FAQ

**Do I need a key?** No. The actor reads the public Food Standards Agency API.

**Are phone numbers or emails included?** No. The agency does not publish them. The email in each row belongs to the council.

**Why is the address empty for some rows?** Businesses run from a private home are listed without a street address, usually with only the first part of the postcode.

**Are all of these businesses new?** Most are, but some have waited a long time for an inspection. Use the newest IDs for the freshest leads.

**Which countries are covered?** England, Wales, Scotland and Northern Ireland.

---

## SEO keywords

new restaurants UK, new food businesses UK, restaurants awaiting inspection, food hygiene rating data, FSA API, new takeaway leads, new cafe openings UK, restaurant leads UK, food business register, catering leads

---

## Support

- Actor page: https://apify.com/Turboextract/uk-new-food-businesses
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
