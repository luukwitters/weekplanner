// Service worker: laat de app offline werken.
// Netwerk eerst (zodat updates meteen binnenkomen), cache als terugval.
// Versie ophogen bij elke release, zodat oude caches worden opgeruimd.
// Het lettertype (Google Fonts) wordt via de fetch-handler hieronder ook gecachet, dus werkt offline.
const CACHE = "weekplanner-v10";
const FILES = ["./", "index.html", "manifest.webmanifest", "icon-192.png", "icon-512.png"];

self.addEventListener("install", e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES)));
  self.skipWaiting();
});

self.addEventListener("activate", e => {
  e.waitUntil(
    caches.keys().then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k))))
  );
  self.clients.claim();
});

self.addEventListener("fetch", e => {
  if (e.request.method !== "GET") return;
  // Eigen bestanden altijd even bij de server navragen (GitHub Pages laat browsers
  // anders 10 minuten een oude kopie gebruiken). Kost weinig: ongewijzigd = leeg antwoord.
  const own = new URL(e.request.url).origin === location.origin;
  e.respondWith(
    fetch(e.request, own ? { cache: "no-cache" } : undefined)
      .then(res => {
        const copy = res.clone();
        caches.open(CACHE).then(c => c.put(e.request, copy));
        return res;
      })
      .catch(() => caches.match(e.request).then(r => r || caches.match("index.html")))
  );
});
