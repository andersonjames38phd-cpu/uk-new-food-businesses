"""UK New Food Businesses - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New restaurants in London
run = client.actor("Turboextract/uk-new-food-businesses").call(run_input={
    "businessTypes": [
        "Restaurant/Cafe/Canteen"
    ],
    "regions": [
        "London"
    ],
    "onlyWithAddress": True,
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("businessName"), item.get("businessType"), item.get("postcode"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
