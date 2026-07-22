# Cloudflare configuration — Ban Leong Pawnshop (Cloudflare Pages model)
# The site is hosted by Cloudflare Pages (deploys from this GitHub repo).
# Cloudflare is BOTH the host and the edge, so DNS, redirects, headers and
# WAF all live in one place. No GitHub Pages in the middle.
#
# Redirects are committed as a `_redirects` file at the repo root so they
# deploy automatically with every push. Dashboard rules below are optional
# extras. This setup keeps the site a 10/10 for security + speed.

## 0. Cloudflare Pages project (one-time)
- Create Pages project -> Connect GitHub -> select this repo.
- Build command: (leave empty — static site, no build step)
- Output directory: `.`  (repo root; or `/` if Pages rejects ".")
- Deploy branch: main
- Every push to main = automatic production deploy + a preview URL per push.

## A. DNS (orange cloud / Proxied)
Cloudflare Pages gives you a `*.pages.dev` origin. Point your domain at it:
- CNAME  www                -> banleong-pawnshop.pages.dev   [Proxied]
- CNAME  banleongpawnshop.sg -> banleong-pawnshop.pages.dev  [Proxied]  (CNAME-flatted apex)
- Registrar nameservers -> Cloudflare provided NS.
- In Pages project: Settings > Custom domains -> add www.banleongpawnshop.sg
  (Cloudflare auto-issues the SSL cert; no CNAME file needed in the repo).

## B. SSL/TLS
- Encryption mode: Full (strict)   (Pages provides a valid cert chain)
- Always Use HTTPS: ON
- Minimum TLS Version: 1.2
- HTTP Strict Transport Security (HSTS): ON
    max-age = 31536000, Include subdomains = ON, Preload = ON,
    No-Sniff header = ON (adds X-Content-Type-Options too)

## C. Security Headers — Pages project > Settings > Headers
# Cloudflare Pages reads headers from a `headers` block OR dashboard Transform
# Rules. Recommended: set them in the dashboard (Rules > Transform Rules >
# Modify Response Header) so they apply uniformly.
Rule name: "Ban Leong Security Headers"
Apply to: All incoming requests (or Hostname equals www.banleongpawnshop.sg)
Action: Set (add if missing):
1. Strict-Transport-Security      = max-age=31536000; includeSubDomains; preload
2. Content-Security-Policy        = default-src 'self'; img-src 'self' data: https://www.banleongpawnshop.sg https://maps.google.com https://maps.googleapis.com; style-src 'self' 'unsafe-inline'; script-src 'self' 'unsafe-inline'; font-src 'self'; connect-src 'self' https://api.banleongpawnshop.sg; frame-src https://maps.google.com https://www.google.com; base-uri 'self'; frame-ancestors 'none'; form-action 'self' https://www.online-banleong.com https://api.banleongpawnshop.sg; object-src 'none'; upgrade-insecure-requests
3. X-Content-Type-Options         = nosniff
4. X-Frame-Options                = DENY
5. Referrer-Policy                = strict-origin-when-cross-origin
6. Cross-Origin-Resource-Policy   = same-origin
7. Cross-Origin-Opener-Policy     = same-origin
8. Permissions-Policy             = geolocation=(), microphone=(), camera=(), payment=(self), usb=()
9. X-XSS-Protection               = 0   (deprecated; CSP handles it)

## D. Caching
Cloudflare Pages caches the static build at the edge automatically.
- Assets (/assets/*) are fingerprinted/long-cached by default.
- HTML is served fresh per deploy. No extra Cache Rule needed.
(If you want explicit control, add a Cache Rule: URI Path `/assets/*` ->
Edge TTL 1 month, Browser TTL 1 month, Serve stale while updating = ON.)

## E. Redirects — committed as `_redirects` (root of repo)
# This file deploys with the site. Lines:  source  target  [code]
# 301 = permanent. The apex->www and renewal->portal rules live here.
# See `_redirects` in this repo. To edit, change that file and push.
#
# Equivalent dashboard path (Pages > Settings > Redirects): add the same three
# rules if you prefer managing them in the UI instead of the file.

## F. WAF / Bots
- Security > WAF > Managed Rules: enable Cloudflare Managed Ruleset.
- Security > Bots: Super Bot Fight Mode = ON.
- Security > Settings: Browser Integrity Check = ON.

## G. Rate Limiting (protect forms)
Rules > Rate Limiting Rules, rule "Protect Renewal Form":
  IF: URI Path equals /online-renewal.html  (and POST)
  THEN: Block after 10 requests / 1 minute per IP, with a 429 response.

## H. Speed
- Speed > Optimization: Auto Minify HTML/CSS/JS = ON, Brotli = ON.
- Disable "Rocket Loader" and "Mirage" (unneeded for this site).

## I. Verify (target: A+ / 10/10)
- https://securityheaders.com/?q=www.banleongpawnshop.sg  -> A or A+
- https://www.ssllabs.com/ssltest/  -> A+
- curl -I http://banleongpawnshop.sg  -> 301 -> https://www.banleongpawnshop.sg
- curl -I https://www.banleongpawnshop.sg/online-renewal.html -> 301 -> https://www.online-banleong.com/
