const APP_SCOPE = new URL("./", self.location).pathname;
self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", event => {
  event.waitUntil(self.clients.claim());
});
/*
 * Network-only navigation handler:
 * keeps authenticated pages and Supabase data out of the service-worker cache.
 * The app requires an internet connection; offline fallback contains no user data.
 */
self.addEventListener("fetch", event => {
  const request = event.request;
  if (request.method !== "GET" || request.mode !== "navigate") return;
  event.respondWith(
    fetch(request).catch(() => new Response(
      "<!doctype html><html lang='pt-BR'><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'><title>Frota R.C</title><body style='font-family:Arial,sans-serif;padding:32px;color:#062b49'><h2>Frota R.C</h2><p>Não foi possível conectar. Verifique sua internet e tente novamente.</p></body></html>",
      { status: 503, headers: { "Content-Type": "text/html; charset=utf-8", "Cache-Control": "no-store" } }
    ))
  );
});
