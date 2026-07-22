# Deploy: Cloudflare Pages (Ban Leong Pawnshop)
# Hosting model: Cloudflare Pages (deploys from this GitHub repo).
# Cloudflare is BOTH the DNS host and the edge. No GitHub Pages in the middle.

## Prereqs
- Domain banleongpawnshop.sg owned at registrar QOXY Singapore.
- GitHub repo banleong66/banleongpawnshop connected to Cloudflare.

## Step 1: Connect the domain to Cloudflare
- Cloudflare dashboard -> Add a site -> Connect a domain -> enter `banleongpawnshop.sg`.
- Cloudflare assigns TWO nameservers, e.g.:
    ollie.ns.cloudflare.com
    yisroel.ns.cloudflare.com
  (use the exact pair Cloudflare shows you)
- At QOXY Singapore: My Domains -> banleongpawnshop.sg -> Nameservers
  -> REPLACE the existing QOXY nameservers with the two Cloudflare ones.
- Wait until the domain status shows Active (SG usually minutes to a few hours; up to 24h).
- While Pending, the DNS table shows Cloudflare PLACEHOLDER records
  (127.0.0.1 / localhost / "expired"). These are junk - replace them in Step 4.

## Step 1b: Domain is Active (milestone)
When the Overview shows "Your domain is now protected by Cloudflare" and the
status is Active (no longer Pending), the nameservers are switched. Now do the
DNS cleanup - this is the real work:

- Go to DNS -> Records.
- DELETE the placeholder records Cloudflare auto-added while Pending:
  A 127.0.0.1, AAAA ::1, MX localhost, TXT "expired" (for *, @ and www).
- ADD the two real CNAMEs (Step 4b), both Proxied (orange).
- Then add the custom domain in Pages (Step 3) and confirm SSL is Full (strict).

## Step 2: Create the Pages project
- Cloudflare -> Workers & Pages -> Create -> Pages -> Connect to Git
  -> select this repo (banleong66/banleongpawnshop).
- Build command: (leave EMPTY - static site, no build step)
- Output directory: .
- Deploy branch: main
- Your Pages subdomain (confirmed):  banleongpawnshop.pages.dev
  (use this exact value as the CNAME target below)

## Step 3: Add the custom domain
- Pages project -> Settings -> Custom domains -> Add `www.banleongpawnshop.sg`
- Pages project -> Settings -> Custom domains -> Add `banleongpawnshop.sg`  (the APEX - easy to miss!)
- Cloudflare auto-verifies (DNS is already in Cloudflare) and issues the SSL cert.
- It may auto-create the DNS records - confirm BOTH are Proxied (orange).
  If not, add them manually per Step 4b.
- IMPORTANT: the apex MUST be added as a custom domain too, or
  http(s)://banleongpawnshop.sg returns 522 (Cloudflare cannot reach the
  origin). The _redirects apex->www rule only works once the apex reaches Pages.
- It may auto-create the www CNAME - confirm it is Proxied (orange).
  If not, add it manually per Step 4.

## Step 3c: Force Apex -> www (Redirect Rule, dashboard)
The _redirects host-based rule may NOT fire when the apex is also a custom
domain serving content (both www and non-www then serve the site). Add an
edge Redirect Rule to guarantee canonicalisation:
- Cloudflare -> Rules -> Redirect Rules -> Create rule
- Name: "Apex to www"
- IF: Hostname equals banleongpawnshop.sg
- THEN: Redirect to https://www.banleongpawnshop.sg/${path}
- Status: 301, Preserve query string: ON
Verify:
  curl -I https://banleongpawnshop.sg/      -> 301 -> https://www.banleongpawnshop.sg/
  curl -I https://banleongpawnshop.sg/blog/ -> 301 -> https://www.banleongpawnshop.sg/blog/
## Step 4: DNS records (Cloudflare DNS)
Target for ALL web records = banleongpawnshop.pages.dev (the Pages subdomain).
NEVER point a CNAME target at banleongpawnshop.sg itself (that loops).

### 4a. DELETE the placeholder records Cloudflare auto-added (they are junk):
  *.banleongpawnshop.sg   A      127.0.0.1
  banleongpawnshop.sg     A      127.0.0.1
  www.banleongpawnshop.sg A      127.0.0.1
  *.banleongpawnshop.sg   AAAA   ::1
  banleongpawnshop.sg     AAAA   ::1
  www.banleongpawnshop.sg AAAA   ::1
  *.banleongpawnshop.sg   MX     localhost
  banleongpawnshop.sg     MX     localhost
  www.banleongpawnshop.sg MX     localhost
  *.banleongpawnshop.sg   TXT    "expired"
  banleongpawnshop.sg     TXT    "expired"
  www.banleongpawnshop.sg TXT    "expired"

### 4b. ADD the real records (both Proxied = orange cloud):
  Type    Name                    Target                        Proxy
  CNAME   www                    banleongpawnshop.pages.dev    Proxied (orange)
  CNAME   banleongpawnshop.sg    banleongpawnshop.pages.dev    Proxied (orange)  [apex, CNAME-flattened]

- Orange (Proxied) is REQUIRED for DDoS protection, WAF, caching and the
  _redirects 301s to work. Grey (DNS only) gives none of those.
- No mail on this domain, so no MX/TXT needed unless you add email later.

## Step 5: Redirects (committed as _redirects, deploy automatically)
See _redirects in this repo. No dashboard work needed.

  http://banleongpawnshop.sg/*   -> https://www.banleongpawnshop.sg/:splat   301
  https://banleongpawnshop.sg/*  -> https://www.banleongpawnshop.sg/:splat  301
  /online-renewal.html           -> https://www.online-banleong.com/        301
  /renewal-dashboard.html        -> https://www.online-banleong.com/        301
  /renewal-flow.html             -> https://www.online-banleong.com/        301

## Step 6: Security headers (dashboard)
From CLOUDFLARE-CONFIG.md section C, copy the 9 response headers into
Rules -> Transform Rules -> Modify Response Header. This earns the A+ rating.

## Step 7: Verify
  curl -I http://banleongpawnshop.sg
     -> 301 -> https://www.banleongpawnshop.sg
  curl -I https://www.banleongpawnshop.sg/online-renewal.html
     -> 301 -> https://www.online-banleong.com/
  https://securityheaders.com/?q=www.banleongpawnshop.sg  -> A or A+
  https://www.ssllabs.com/ssltest/                        -> A+

- DNSSEC: do NOT enable at QOXY. Once nameservers point to Cloudflare and the
  domain is Active, enable DNSSEC in Cloudflare (DNS -> DNSSEC -> Enable).
  This is optional hardening, not required for the site to work.
## Notes
- GitHub Pages is NOT used. Do not configure a custom domain there.
- The CNAME file in this repo is ignored by Cloudflare Pages (harmless).
- Every push to main = automatic production deploy + a preview URL per push.
- Domain registrar is QOXY Singapore; only the NAMESERVERS change there
  (to Cloudflare's). After that, all DNS is managed in Cloudflare.




