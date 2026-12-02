# Asset sources

Every external asset used by the app, with source and license.

| Asset | Source | Author | License | Notes |
|---|---|---|---|---|
| Nunito (font) | Google Fonts, loaded via fonts.googleapis.com | Vernon Adams, Cyreal, Jacques Le Bailly | SIL Open Font License 1.1 | Not stored in the repo; the service worker caches it for offline use |
| icon-192.png, icon-512.png | Drawn in code by `tools/make-icons.ps1` (System.Drawing, simple shapes; design "Vinkje in kalender") | Made in this project | Own work | Not AI-generated |
| UI icons (chevron-left, chevron-right, ellipsis, settings, repeat, check, star, x, trash-2, plus, share-2, copy, arrow-right, shopping-cart, notebook-pen) | Lucide, lucide-static@0.460.0 via cdn.jsdelivr.net, https://lucide.dev | Lucide Contributors (portions Cole Bemis, Feather) | ISC License | Hand-drawn vector icons, not AI-generated. Paths inlined as an SVG sprite at the top of index.html; license text in `licenses/lucide-LICENSE.txt` |
