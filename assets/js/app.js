/* Ban Leong Pawnshop shared interactions (no dependencies) */
(function () {
  "use strict";

  // Header shadow on scroll
  var header = document.querySelector(".site-header");
  if (header) {
    var onScroll = function () { header.classList.toggle("scrolled", window.scrollY > 8); };
    window.addEventListener("scroll", onScroll, { passive: true });
    onScroll();
  }

  // Reveal on scroll
  var reveals = document.querySelectorAll(".reveal");
  if ("IntersectionObserver" in window && reveals.length) {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) {
        if (en.isIntersecting) { en.target.classList.add("in"); io.unobserve(en.target); }
      });
    }, { threshold: 0.12 });
    reveals.forEach(function (el, i) { el.style.transitionDelay = (i % 6) * 0.05 + "s"; io.observe(el); });
  } else {
    reveals.forEach(function (el) { el.classList.add("in"); });
  }

  // FAQ accordion
  document.querySelectorAll(".faq-item").forEach(function (item) {
    var btn = item.querySelector(".faq-q");
    var ans = item.querySelector(".faq-a");
    if (!btn || !ans) return;
    // Link each FAQ question button to its answer panel for assistive tech (WCAG 2.1 A)
    var ansId = "faq-ans-" + (window.__faqIdx = (window.__faqIdx || 0) + 1);
    ans.id = ansId;
    ans.setAttribute("role", "region");
    ans.setAttribute("aria-labelledby", btn.id || (btn.id = "faq-q-" + ansId));
    btn.setAttribute("aria-controls", ansId);
    btn.addEventListener("click", function () {
      var open = item.classList.toggle("open");
      btn.setAttribute("aria-expanded", open ? "true" : "false");
      ans.style.maxHeight = open ? ans.scrollHeight + "px" : "0px";
    });
  });

  // In-article table of contents: highlight the current section
  var tocLinks = Array.prototype.slice.call(document.querySelectorAll(".toc a"));
  var tocTargets = tocLinks
    .map(function (a) { return document.getElementById(a.getAttribute("href").slice(1)); })
    .filter(Boolean);
  if (tocLinks.length && "IntersectionObserver" in window && tocTargets.length) {
    var setActive = function (id) {
      tocLinks.forEach(function (a) {
        a.classList.toggle("active", a.getAttribute("href") === "#" + id);
      });
    };
    var spy = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) {
        if (en.isIntersecting) setActive(en.target.id);
      });
    }, { rootMargin: "-30% 0px -60% 0px", threshold: 0 });
    tocTargets.forEach(function (t) { spy.observe(t); });
    tocLinks.forEach(function (a) {
      a.addEventListener("click", function () { setActive(a.getAttribute("href").slice(1)); });
    });
  }
})();
