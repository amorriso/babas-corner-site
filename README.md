# Baba's Corner website

A small static website for Baba's Corner in Kew. It uses plain HTML and CSS so it can run locally and later be hosted from static object storage and a CDN without a database or application server.

## Run locally

From this directory, run:

```sh
python3 -m http.server 8000
```

Then open <http://localhost:8000>.

## Amplify hosting

The connected Amplify Gen 3 app is `babas-corner-site` in `ap-southeast-2`. Its production URL is <https://babas-corner-site.amplify.app>. Amplify's current build settings run `npm install` and `npm run build`, with `dist` as the output directory. The build script copies the static site files into `dist` without adding runtime dependencies.

## Content notes

The menu text and local menu photos are transcribed from the menu photos publicly listed for Baba's Corner. Prices and availability can change; the site links to the venue's Google Maps listing and phone number so visitors can confirm directly. Opening hours are from the public restaurant listing.
