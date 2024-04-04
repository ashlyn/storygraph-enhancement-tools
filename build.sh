#!/bin/sh
yarn install

rm -rf chrome/ firefox/ external/

mkdir external
cp node_modules/webextension-polyfill/dist/browser-polyfill.js external/browser-polyfill.js

mkdir chrome
cp chrome_manifest.json chrome/manifest.json
cp -r src service-worker.js external chrome

mkdir firefox
cp firefox_manifest.json firefox/manifest.json
cp -r src service-worker.js external firefox

zip -r chrome_dist src/ manifest.json service-worker.js external/
zip -r firefox_dist src/ manifest.json service-worker.js external/