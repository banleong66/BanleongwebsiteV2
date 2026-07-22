/* Renewal flow (front-end only; backend API not implemented here).
   Future backend API placeholders:
     Customer login : https://api.banleongpawnshop.sg/login
     Loan renewal   : https://api.banleongpawnshop.sg/renew
     Gold price     : https://api.banleongpawnshop.sg/goldprice
     WhatsApp       : https://api.banleongpawnshop.sg/whatsapp
   Steps: 1) log in  2) select ticket  3) scan QR and pay  4) success.
*/

(function () {
  "use strict";
  if (!document.getElementById("flow-login")) return;

  // Demo data is gated behind ?demo so no fake customer records ship to production.
  var isDemo = /[?&]demo\b/.test(window.location.search);
  var tickets = isDemo ? {
    "BL2006": { branch: "Admiralty Place Branch", item: "22k gold bracelet", loan: 3200, interest: 80, due: "2 Aug 2026", next: "2 Sep 2026" },
    "BL8888": { branch: "888 Plaza Branch", item: "Rolex watch", loan: 5400, interest: 216, due: "28 Jul 2026", next: "28 Aug 2026" }
  } : {};
  function money(n) { return "S$" + n.toLocaleString("en-SG"); }
  function fmtDate() { return new Date().toLocaleString("en-SG", { dateStyle: "medium", timeStyle: "short" }); }

  var selected = null;
  function setText(elId, val) { var el = document.getElementById(elId); if (el) el.textContent = val; }

  var panels = ["flow-login", "flow-select", "flow-qr", "flow-success"];
  var stepOrder = { "flow-login": 0, "flow-select": 1, "flow-qr": 2, "flow-success": 3 };
  function show(which) {
    panels.forEach(function (k) { document.getElementById(k).hidden = (k !== which); });
    document.querySelectorAll(".timeline .tl-step").forEach(function (s, i) {
      s.classList.remove("active", "done");
      if (i < stepOrder[which]) s.classList.add("done");
      else if (i === stepOrder[which]) s.classList.add("active");
    });
    window.scrollTo({ top: 0, behavior: "smooth" });
  }

  // --- Step 1: Login ---
  var loginForm = document.getElementById("flow-login-form");
  loginForm.addEventListener("submit", function (e) {
    e.preventDefault();
    var idEl = document.getElementById("flow-login-id");
    var pwEl = document.getElementById("flow-login-pw");
    var err = document.getElementById("flow-login-err");
    if (!idEl.value.trim() || !pwEl.value) { err.hidden = false; return; }
    err.hidden = true;
    renderTickets();
    show("flow-select");
  });

  // --- Step 2: Select ticket ---
  function renderTickets() {
    var list = document.getElementById("flow-tickets");
    list.innerHTML = "";
    Object.keys(tickets).forEach(function (id) {
      var t = tickets[id];
      var card = document.createElement("button");
      card.type = "button";
      card.className = "ticket-pick";
      card.setAttribute("data-ticket", id);
      card.innerHTML =
        '<div class="tp-top"><span class="ticket-no">' + id + '</span>' +
        '<span class="due-pill">Due ' + t.due + '</span></div>' +
        '<div class="tp-meta"><span>' + t.branch + '</span><span>' + t.item + '</span></div>' +
        '<div class="tp-amt">Renewal: <b style="color:var(--gold-strong)">' + money(t.interest) + '</b></div>';
      card.addEventListener("click", function () {
        selected = id;
        list.querySelectorAll(".ticket-pick").forEach(function (c) { c.classList.remove("selected"); });
        card.classList.add("selected");
        document.getElementById("flow-to-qr").disabled = false;
      });
      list.appendChild(card);
    });
  }

  document.getElementById("flow-to-qr").addEventListener("click", function () {
    if (!selected) return;
    var t = tickets[selected];
    setText("q-ticket", selected);
    setText("q-amount", money(t.interest));
    setText("q-next", t.next);
    drawQR(selected + "|" + t.interest);
    document.getElementById("flow-waiting").hidden = false;
    show("flow-qr");
  });

  // --- Step 3: QR pay (demo QR, no external lib) ---
  function drawQR(payload) {
    var box = document.getElementById("flow-qr-img");
    box.innerHTML = "";
    var n = 21, cell = 100 / n;
    var svg = '<svg viewBox="0 0 100 100" width="100%" height="100%" shape-rendering="crispEdges" aria-hidden="true">';
    svg += '<rect width="100" height="100" fill="#ffffff"/>';
    // deterministic pseudo-random modules from payload
    var seed = 0; for (var i = 0; i < payload.length; i++) seed = (seed * 31 + payload.charCodeAt(i)) >>> 0;
    function rnd() { seed = (seed * 1103515245 + 12345) & 0x7fffffff; return seed / 0x7fffffff; }
    function finder(r, c) {
      svg += '<rect x="' + (c * cell) + '" y="' + (r * cell) + '" width="' + (7 * cell) + '" height="' + (7 * cell) + '" fill="#1b1c20"/>';
      svg += '<rect x="' + ((c + 1) * cell) + '" y="' + ((r + 1) * cell) + '" width="' + (5 * cell) + '" height="' + (5 * cell) + '" fill="#ffffff"/>';
      svg += '<rect x="' + ((c + 2) * cell) + '" y="' + ((r + 2) * cell) + '" width="' + (3 * cell) + '" height="' + (3 * cell) + '" fill="#1b1c20"/>';
    }
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        var inFinder = (r < 7 && c < 7) || (r < 7 && c > n - 8) || (r > n - 8 && c < 7);
        if (inFinder) continue;
        if (rnd() > 0.55) svg += '<rect x="' + (c * cell) + '" y="' + (r * cell) + '" width="' + cell + '" height="' + cell + '" fill="#1b1c20"/>';
      }
    }
    finder(0, 0); finder(0, n - 7); finder(n - 7, 0);
    svg += '</svg>';
    box.innerHTML = svg;
  }

  document.getElementById("flow-paid").addEventListener("click", function () {
    var t = tickets[selected] || tickets["BL2006"];
    setText("s-ticket", selected);
    setText("s-amount", money(t.interest));
    setText("s-ref", "BL-RN-" + Math.floor(100000 + Math.random() * 899999));
    setText("s-date", fmtDate());
    setText("s-next", t.next);
    show("flow-success");
  });

  // Back navigation
  document.querySelectorAll("[data-back]").forEach(function (b) {
    b.addEventListener("click", function (e) {
      e.preventDefault();
      show("flow-" + b.getAttribute("data-back"));
    });
  });
})();
