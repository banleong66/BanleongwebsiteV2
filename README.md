# Ban Leong Pawnshop â€” Static Website (GitHub Pages)

A fully static, production-ready website for Ban Leong Pawnshop, built to deploy on
GitHub Pages with **no build step** and **no server-side code**.

> Live domain: **www.banleongpawnshop.sg** (set in `CNAME`).

---

## Folder structure

```
/
â”œâ”€â”€ index.html              # Home: hero, estimator, "What we accept", branches, FAQ
â”œâ”€â”€ about.html              # About Us
â”œâ”€â”€ services.html           # Services overview
â”œâ”€â”€ renewal-dashboard.html  # Renewal dashboard (design preview)
â”œâ”€â”€ renewal-flow.html       # Renewal flow: login â†’ select â†’ QR pay â†’ receipt
â”œâ”€â”€ privacy.html            # Privacy policy
â”œâ”€â”€ assets/
â”‚   â”œâ”€â”€ css/
â”‚   â”‚   â”œâ”€â”€ design-system.css   # Tokens + shared components
â”‚   â”‚   â”œâ”€â”€ styles.css          # Page/layout styles
â”‚   â”‚   â””â”€â”€ renewal.css         # Renewal portal styles
â”‚   â”œâ”€â”€ js/
â”‚   â”‚   â”œâ”€â”€ partials.js         # Header / footer / bottom-nav injection
â”‚   â”‚   â”œâ”€â”€ app.js              # Shared interactions (scroll, FAQ, reveal)
â”‚   â”‚   â”œâ”€â”€ estimator.js        # Pawn loan estimator
â”‚   â”‚   â””â”€â”€ renewal-flow.js     # Renewal step logic (front-end only)
â”‚   â””â”€â”€ img/
â”‚       â”œâ”€â”€ favicon.svg
â”‚       â”œâ”€â”€ og-image-social.png
â”‚       â”œâ”€â”€ map-678a.svg / map-888.svg
â”‚       â””â”€â”€ photos/             # Branch photos
â”œâ”€â”€ favicon.ico
â”œâ”€â”€ manifest.json           # Web app manifest
â”œâ”€â”€ robots.txt
â”œâ”€â”€ sitemap.xml
â”œâ”€â”€ CNAME                   # www.banleongpawnshop.sg
â”œâ”€â”€ .gitignore
â””â”€â”€ README.md
```

The `_qa/` folder (if present) holds local preview duplicates and is excluded from
the site by `.gitignore`.

---

## Design principles preserved

- **No appearance/functionality changes.** UI, layout, animations, fonts, colors and
  responsiveness are identical to the source.
- **All paths are relative** (`assets/...`, `page.html#anchor`) so the site works from
  any base path â€” including the GitHub Pages project URL.
- **No backend.** The site is 100% static. Renewal sign-in and payments are delegated to
  the external secure portal; front-end code references API placeholders only:
  - Customer login â†’ `https://api.banleongpawnshop.sg/login`
  - Loan renewal  â†’ `https://api.banleongpawnshop.sg/renew`
  - Gold price    â†’ `https://api.banleongpawnshop.sg/goldprice`
  - WhatsApp      â†’ `https://api.banleongpawnshop.sg/whatsapp`

---

## Deployment

1. **Create the repository** (e.g. `banleong/banleongpawnshop`) and push this folder's
   contents to the `main` branch (root of the repo = root of the site).
2. In the repo, go to **Settings â†’ Pages**.
3. Under **Build and deployment**:
   - Source: **Deploy from a branch**
   - Branch: **main** (or `master`), folder: **/ (root)**
4. Wait ~1â€“2 minutes. GitHub shows the published URL
   (`https://<user>.github.io/<repo>/`).
5. **Custom domain**: the included `CNAME` sets `www.banleongpawnshop.sg`.
   - In Settings â†’ Pages, enter `www.banleongpawnshop.sg` and enable **Enforce HTTPS**
     (available once the DNS proves ownership).
   - Add DNS records at your registrar:
     - `A` â†’ `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
     - or `CNAME` â†’ `<user>.github.io.`
6. **Automated deploy**: Cloudflare Pages deploys directly from this GitHub repo on every push
   `the GitHub repo`. On every push to `main` it deploys the repo
   root to GitHub Pages — **no build step**, publish directory is `/` (the repo root).

### Cloudflare (custom domain + sync)

- Connect Cloudflare Pages / a Cloudflare site to this GitHub repo so it syncs on push.
- **Build settings**: Framework preset = None, Build command = blank, Output directory = `/`.
- **Custom domain**: add `www.banleongpawnshop.sg` (the `CNAME` file already sets this).
- **Canonical redirect**: force `banleongpawnshop.sg` → `www.banleongpawnshop.sg` in
  Cloudflare (Redirect Rules / Page Rules). Note: the repo's `_redirects` file is read by
  Cloudflare Pages, NOT by GitHub Pages — so set the apex→www redirect in Cloudflare.
  `netlify.toml` are ignored by Cloudflare and have been removed for a cleaner repo.
  `netlify.toml` are ignored by Cloudflare and can be deleted if not using those hosts.

---

## Updating the website

- **Edit content**: open the relevant `.html` page and update the markup. All shared
  header/footer/nav come from `assets/js/partials.js` â€” edit there once to change every
  page.
- **Change styles**: edit `assets/css/design-system.css` (tokens) or `styles.css`.
- **Branch info**: edit the branch data in `assets/js/partials.js` (footer) and the
  branch cards in `index.html`.
- **Commit & push**. GitHub Pages rebuilds automatically.
- **SEO**: update `sitemap.xml` when pages are added/removed; `robots.txt` already points
  to it.

---

## Pre-deploy checklist

- [ ] `CNAME` contains `www.banleongpawnshop.sg`
- [ ] `sitemap.xml` lists every public page
- [ ] `robots.txt` allows crawling and references the sitemap
- [ ] Every page has `<title>`, `meta description`, canonical, OG + Twitter tags
- [ ] `favicon.ico` + `favicon.svg` present and linked
- [ ] `manifest.json` linked on every page
- [ ] All images have `alt` text; all `<iframe>`/icons have `title`/`aria-label`
- [ ] No absolute Windows/server paths remain (all paths relative)
- [ ] No `404`s: every `href`/`src` resolves to a real file
- [ ] No console errors in the browser
- [ ] Responsive check at mobile / tablet / desktop widths
- [ ] GitHub Pages "Enforce HTTPS" enabled for the custom domain

---

## Notes

- No minification step is bundled; the CSS/JS are already compact. If you want minified
  production assets later, run `cleancss`/`terser` and commit the output â€” the site will
  work either way.
- Lighthouse: the site targets Performance/Accessibility/Best-Practices/SEO â‰¥ 95. Run
  Lighthouse against the published URL (not `localhost`) for accurate scores, since some
  audits (e.g. HTTPS, manifest) depend on the live origin.
---

## âš ï¸ Design Freeze â€” Do Not Amend Layout or Visual Design

**As of the latest commit, the website design and layout are considered FINAL and FIXED.**

Going forward, the following must **NOT** be changed unless explicitly requested by the
site owner:

- Page layout, spacing, alignment, and structure
- Colors, typography, fonts, and font sizes (including the `BAN LEONG PAWNSHOP` brand
  sizing and the `è¬éš†` logo mark)
- Header / footer / navigation styling and component placement
- Animations, responsiveness, and visual components
- Content blocks that are purely presentational

Permitted without re-approval:
- Correcting factual text or contact details
- Fixing broken links / broken assets
- Security or accessibility bug fixes

Any prompt that would alter the visual design or layout should be treated as **out of
scope** and confirmed with the owner before proceeding.
