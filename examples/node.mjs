// UK New Food Businesses - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Takeaways in Manchester and Leeds
const run = await client.actor('Turboextract/uk-new-food-businesses').call({
    "businessTypes": [
        "Takeaway/sandwich shop"
    ],
    "postcodes": [
        "M",
        "LS"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.businessType, item.postcode);
}
