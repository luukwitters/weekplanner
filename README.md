# Weekplanner

Een simpele weekplanner als web-app (PWA). Werkt offline en kan op het Android-startscherm
gezet worden. Alles wordt alleen op het toestel zelf opgeslagen (localStorage), er is dus
geen account en geen server nodig.

## Bestanden

| Bestand | Wat |
|---|---|
| `index.html` | De hele app (HTML, CSS en JS in één bestand) |
| `manifest.webmanifest` | Naam, kleuren en iconen voor "installeren als app" |
| `sw.js` | Service worker, zodat de app offline opent |
| `icon-192.png`, `icon-512.png` | App-iconen (zelf getekend met een PowerShell-script, geen externe assets) |

## Online zetten via GitHub Pages (gratis)

1. Maak een nieuwe GitHub-repo (bijv. `weekplanner`) en push deze bestanden naar `main`.
2. In de repo: **Settings → Pages → Build and deployment → Deploy from a branch**, kies `main` en `/ (root)`.
3. Na een minuutje staat de app op `https://<jouw-gebruikersnaam>.github.io/weekplanner/`.

## Op haar Android-telefoon zetten

1. Stuur haar de link en laat haar die openen in **Chrome**.
2. Menu (⋮) → **App installeren** of **Toevoegen aan startscherm**.
3. Vanaf dan opent hij als een gewone app, ook zonder internet.

## Goed om te weten

- De planning staat alleen op haar telefoon. Als ze de app-gegevens van Chrome wist of de
  app verwijdert, is de planning weg.
- Met de deelknop (⇪) stuurt ze de week als tekst naar bijvoorbeeld WhatsApp.
- Updates: zet je een nieuwe versie online, dan krijgt zij die automatisch de volgende keer
  dat ze de app met internet opent.
