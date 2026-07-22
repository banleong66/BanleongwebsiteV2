/* Shared header & footer injection - keeps every page consistent.
   Icons use Phosphor-style inline SVG (no external dependency). */
(function () {
  var ICONS = {
    menu: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M3 6h18M3 12h18M3 18h18"/></svg>',
    shield: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="m9 12 2 2 4-4"/></svg>',
    vault: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="16" rx="2"/><circle cx="12" cy="12" r="3.5"/><path d="M12 4v2M12 18v2M4 12h2M18 12h2"/></svg>',
    refresh: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12a9 9 0 1 1-3-6.7L21 8"/><path d="M21 3v5h-5"/></svg>',
    clock: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>',
    phone: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.9v3a2 2 0 0 1-2.2 2 19.8 19.8 0 0 1-8.6-3 19.5 19.5 0 0 1-6-6 19.8 19.8 0 0 1-3-8.6A2 2 0 0 1 4.1 2h3a2 2 0 0 1 2 1.7c.1.9.4 1.8.7 2.7a2 2 0 0 1-.5 2.1L8.1 9.9a16 16 0 0 0 6 6l1.4-1.2a2 2 0 0 1 2.1-.5c.9.3 1.8.6 2.7.7a2 2 0 0 1 1.7 2z"/></svg>',
    wa: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12.04 2C6.58 2 2.13 6.45 2.13 11.91c0 1.75.46 3.45 1.32 4.95L2 22l5.25-1.38a9.9 9.9 0 0 0 4.79 1.22h.01c5.46 0 9.91-4.45 9.91-9.91 0-2.65-1.03-5.14-2.9-7.01A9.82 9.82 0 0 0 12.04 2zm5.8 14.14c-.24.68-1.42 1.32-1.95 1.36-.5.04-.97.2-3.27-.68-2.76-1.07-4.5-3.83-4.64-4.01-.13-.18-1.1-1.46-1.1-2.79 0-1.33.7-1.98.95-2.25.24-.27.53-.34.7-.34.18 0 .35 0 .51.01.16.01.38-.06.59.45.24.57.83 1.99.9 2.13.07.14.12.3.02.49-.1.19-.14.3-.29.47-.14.17-.3.38-.43.51-.14.14-.29.29-.12.56.16.27.73 1.21 1.57 1.96 1.08.96 1.99 1.26 2.26 1.4.27.14.43.12.59-.07.16-.19.69-.8.87-1.08.18-.27.36-.23.61-.14.25.09 1.6.76 1.87.9.27.14.45.21.52.32.07.11.07.65-.17 1.33z"/></svg>',
    check: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>',
    pin: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 12-9 12s-9-5-9-12a9 9 0 0 1 18 0Z"/><circle cx="12" cy="10" r="3"/></svg>',
    star: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2.5l2.9 6 6.6.9-4.8 4.6 1.2 6.5L12 17.8 6.1 20.5l1.2-6.5L2.5 9.4l6.6-.9z"/></svg>',
    home: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9.5 12 3l9 6.5V21a1 1 0 0 1-1 1h-5v-7H9v7H4a1 1 0 0 1-1-1z"/></svg>',
    calc: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 1v22"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>',
    envelope: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></svg>'
  };

  function header(active) {
    var links = [
      ["Home", "/", "home"],
      ["Pawn Loan", "/#estimator", "pawn"],
      ["Online Renewal", "/online-renewal.html", "renewal"],
      ["Services", "/services.html", "services"],
      ["Blog", "/blog/", "blog"],
      ["About Us", "/about.html", "about"],
      ["Contact Us", "https://wa.me/6569109020", "contact"]
    ];
    var nav = links.map(function (l) {
      var cls = [];
      if (l[2] === active) cls.push('active');
      if (l[0] === 'Contact Us') cls.push('nav-contact');
      var attr = cls.length ? ' class="' + cls.join(' ') + '"' : '';
      if (l[2] === active) attr += ' aria-current="page"';
      return '<a href="' + l[1] + '"' + attr + '>' + l[0] + '</a>';
    }).join("");
    return '' +
      '<header class="site-header">' +
        '<div class="container nav">' +
          '<a class="brand" href="/">' +
            '<span class="brand-mark stack" aria-label="Ban Leong"><span>萬</span><span>隆</span></span>' +
            '<span class="brand-name"><b>BAN LEONG</b><span>Pawnshop</span></span>' +
          '</a>' +
          '<nav class="nav-links" id="primary-nav" aria-label="Primary">' + nav + '</nav>' +
          '<div class="nav-actions">' +
            '<a class="btn btn-soft btn-wa" href="https://wa.me/6569109020">' + ICONS.wa + ' WhatsApp</a>' +
            
            '<button class="nav-toggle" aria-label="Open menu" aria-expanded="false" aria-controls="primary-nav">' + ICONS.menu + '</button>' +
          '</div>' +
        '</div>' +
      '</header>';
  }

  function footer() {
    var year = new Date().getFullYear();
    return '' +
      '<footer class="site-footer">' +
        '<div class="container">' +
          '<div class="grid cols-4" style="align-items:start">' +
            '<div>' +
              '<a class="brand" href="/" style="color:#fff">' +
                '<span class="brand-mark stack" aria-label="Ban Leong"><span>萬</span><span>隆</span></span>' +
                '<span class="brand-name"><b style="color:#fff">BAN LEONG</b><span>Pawnshop</span></span>' +
              '</a>' +
              '<p class="footer-meta mt-4" style="max-width:34ch">Licensed Singapore pawnbroker since 2006. Fair rates, fast service and your valuables kept secure.</p>' +
              '<p class="footer-meta mt-3">Insured vault storage</p>' +
              '<p class="footer-meta">Daily, 8:30am to 8:00pm (except public holidays)</p>' +
            '</div>' +
            '<div><h4>Our services</h4>' +
              '<a class="footer-link" href="/#estimator">Pawn &amp; Sell</a><br>' +
              '<a class="footer-link" href="/online-renewal.html">Online Renewal</a><br>' +
              '<a class="footer-link" href="/#estimator">Get an estimate</a><br>' +
              '<a class="footer-link" href="/services.html">All services</a>' +
            '</div>' +
            '<div><h4>Company</h4>' +
              '<a class="footer-link" href="/">Home</a><br>' +
              '<a class="footer-link" href="/blog/">Blog</a><br>' +
              '<a class="footer-link" href="/about.html">About Us</a><br>' +
              '<a class="footer-link" href="https://wa.me/6569109020">Contact Us</a><br>' +
              '<a class="footer-link" href="/privacy.html">Privacy Policy</a>' +
            '</div>' +
            '<div><h4>Our branches</h4>' +
              '<p class="footer-meta" style="color:#cfcfd6">Admiralty Place Branch</p>' +
              '<p class="footer-meta mb-2">678A Woodlands Avenue 6, #01-11, Singapore 731678</p>' +
              '<p class="footer-meta" style="color:#cfcfd6">888 Plaza Branch</p>' +
              '<p class="footer-meta">888 Woodlands Drive 50, #01-749, Singapore 730888</p>' +
            '</div>' +
            '<div><h4>Get in touch</h4>' +
              '<a class="footer-link" href="tel:+6569109020">+65 6910 9020</a><br>' +
              '<a class="footer-link" href="tel:+6568912218">+65 6891 2218</a><br>' +
              '<a class="footer-link" href="https://wa.me/6569109020">WhatsApp: +65 6910 9020</a><br>' +
            '</div>' +
          '</div>' +
          '<div class="footer-bottom flex justify-between wrap gap-3">' +
            '<span>&copy; ' + year + ' Ban Leong Pawnshop Pte Ltd. All rights reserved.</span>' +
            '<span>Rates are indicative and confirmed in-store.</span>' +
          '</div>' +
        '</div>' +
      '</footer>';
  }

  var bottomNav = '' +
    '<nav class="bottom-nav" aria-label="Primary mobile">' +
      '<a href="/"' + ('' === 'home' ? '' : '') + '><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9.5 12 3l9 6.5V21a1 1 0 0 1-1 1h-5v-7H9v7H4a1 1 0 0 1-1-1z"/></svg>Home</a>' +
      '<a href="/#estimator"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 1v22"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>Estimate</a>' +
      '<a href="/online-renewal.html"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12a9 9 0 1 1-3-6.7L21 8"/><path d="M21 3v5h-5"/></svg>Renew</a>' +
      '<a href="https://wa.me/6569109020"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.9v3a2 2 0 0 1-2.2 2 19.8 19.8 0 0 1-8.6-3 19.5 19.5 0 0 1-6-6 19.8 19.8 0 0 1-3-8.6A2 2 0 0 1 4.1 2h3a2 2 0 0 1 2 1.7c.1.9.4 1.8.7 2.7a2 2 0 0 1-.5 2.1L8.1 9.9a16 16 0 0 0 6 6l1.4-1.2a2 2 0 0 1 2.1-.5c.9.3 1.8.6 2.7.7a2 2 0 0 1 1.7 2z"/></svg>Contact</a>' +
    '</nav>';

  // Skip link for keyboard / screen-reader users (WCAG 2.4.1)
  var skip = document.createElement("a");
  skip.className = "skip-link";
  skip.href = "#main";
  skip.textContent = "Skip to main content";
  document.body.insertBefore(skip, document.body.firstChild);

  var h = document.getElementById("site-header-root");
  if (h) {
    h.innerHTML = header(h.getAttribute("data-active"));
  }
  var f = document.getElementById("site-footer-root");
  if (f) f.innerHTML = footer();
  var bnRoot = document.getElementById("bottom-nav-root");
  if (bnRoot) {
    bnRoot.innerHTML = bottomNav;
    var a = bnRoot.querySelectorAll("a");
    var act2 = h && h.getAttribute("data-active");
    // Bottom-nav order: 0 Home, 1 Estimate, 2 Renew, 3 Contact
    var idx = { home:0, pawn:1, services:1, renewal:2, about:0, "":0 }[act2];
    if (idx != null && a[idx]) a[idx].classList.add("active");
  }

  // WhatsApp floating button
  // Preconnect to WhatsApp origin for faster FAB / contact links (perf hint, no visual change)
  (function(){ var l = document.createElement("link"); l.rel = "preconnect"; l.href = "https://wa.me"; l.crossOrigin = "anonymous"; if(!document.head.querySelector('link[rel=preconnect][href="https://wa.me"]')) document.head.appendChild(l); })();
  var fab = document.createElement("a");
  fab.className = "mobile-fab";
  fab.href = "https://wa.me/6569109020";
  fab.setAttribute("aria-label", "Chat on WhatsApp");
  fab.innerHTML = ICONS.wa + "<span>WhatsApp</span>";
  document.body.appendChild(fab);

  // Mobile nav toggle (delegate since header is injected)
  document.addEventListener("click", function (e) {
    var t = e.target.closest(".nav-toggle");
    if (t) {
      var links = document.getElementById("primary-nav");
      var open = links.classList.toggle("open");
      t.setAttribute("aria-expanded", open ? "true" : "false");
      return;
    }
    if (e.target.closest(".nav-links a")) {
      var l = document.getElementById("primary-nav");
      if (l) l.classList.remove("open");
    }
  });
})();




