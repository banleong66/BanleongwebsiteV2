# Ban Leong Pawnshop — GitHub Pages + Cloudflare (Custom Domain) — 10/10 Setup

Hosting: GitHub Pages (static HTML, no build step).
Front door: Cloudflare (orange cloud) — DNS, SSL, WAF, DDoS, caching, and
all security headers (GitHub Pages cannot emit custom headers, so Cloudflare
applies them on every proxied response).

Companion file: `CLOUDFLARE-CONFIG.md` — copy-paste rule definitions for the
Cloudflare dashboard (DNS, SSL, Transform/Response headers, Cache Rules,
Redirect Rule, WAF, Rate Limiting, Speed).

## 1. GitHub Pages
1. Repo: `banleong66/banleongpawnshop`.
2. Settings > Pages > Source: `Deploy from a branch` / `main` / `/ (root)`.
   No build step (plain HTML).
3. `CNAME` in repo root = `www.banleongpawnshop.sg` (already set). GitHub
   Pages serves the custom domain from this. Do not edit it.
4. Settings > Pages > Enforce HTTPS: enable once the cert is issued.

## 2. Cloudflare DNS (orange cloud)
- CNAME `www` -> `banleong66.github.io`  [Proxied]
- CNAME `banleongpawnshop.sg` -> `banleong66.github.io`  [Proxied]
- Registrar NS -> Cloudflare's provided nameservers.
(Full definitions in `CLOUDFLARE-CONFIG.md` section A.)

## 3. SSL/TLS
- Mode: `Full (strict)`. Always HTTPS: ON. Min TLS 1.2. HSTS ON (preload).
(Section B.)

## 4. Security Headers (Cloudflare Transform Rule — because GitHub Pages can't)
Apply CSP, HSTS, X-Frame-Options: DENY, nosniff, Referrer-Policy, COOP/COEP,
Permissions-Policy on all routes. CSP keeps `online-banleong.com` in
form-action so renewals keep working. (Section C — exact values.)

## 5. Caching (Cache Rules)
- `/assets/*` cached 1 month edge + browser (immutable-style).
- HTML (`/*.html`, `/`) bypassed so content edits appear instantly.
(Section D.)

## 6. Apex -> www redirect (Redirect Rule, 301)
`banleongpawnshop.sg/*` -> `https://www.banleongpawnshop.sg${path}`.
(Section E.)

## 7. WAF + Bots + Rate Limiting
- Managed Ruleset ON. Super Bot Fight Mode ON. Browser Integrity Check ON.
- Rate limit `/online-renewal.html` (10 req/min/IP, 429).
(Section F + G.)

## 8. Error handling (404)
- `404.html` exists at repo root and is served by GitHub Pages for missing
  routes. Fixed to use ROOT-ABSOLUTE asset paths (`/assets/...`) and a home
  link, so it renders correctly even at deep URLs like `/x/y/z`.
- `robots.txt` disallows nothing important; `sitemap.xml` lists all pages.

## 9. Verify (target: A+ / 10/10)
- https://securityheaders.com/?q=www.banleongpawnshop.sg  -> A or A+
- https://www.ssllabs.com/ssltest/  -> A+
- https://pagespeed.web.dev/  -> green (90+) on mobile + desktop
- `curl -I https://www.banleongpawnshop.sg/` -> HSTS, CSP, X-Frame-Options
  present (added by Cloudflare).
- Visit a bogus deep path (e.g. /no/such/page) -> styled 404 renders with
  working CSS + Back to home link.
- Confirm http://banleongpawnshop.sg 301 -> https://www.
