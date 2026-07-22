/* Pawn estimator logic - indicative only, mirrors in-store valuation ranges.
   We accept gold bars, gold jewellery and Rolex watches. Interest: first month 1% (promo, pawner
   redemption only), subsequent months 1.5%. */
(function () {
  var form = document.getElementById("estimator-form");
  if (!form) return;
  var value = document.getElementById("est-value");
  var term = document.getElementById("est-term");
  var out = document.getElementById("est-result");
  var advanceEl = document.getElementById("est-advance");
  var interestEl = document.getElementById("est-interest");
  var monthlyEl = document.getElementById("est-monthly");

  // Loan-to-value for accepted items (gold and watches).
  var ltv = 0.85;
  // Ongoing monthly interest rate (month 1 is 1% promo).
  var intRate = 1.5;

  // Accrued interest for a term: month 1 at 1% (promo), remaining months at 1.5%.
  function accrued(v, months) {
    if (months <= 0) return 0;
    var first = v * 0.01;
    var rest = (months - 1) * v * 0.015;
    return first + rest;
  }

  function calc() {
    var v = parseFloat(value.value) || 0;
    var t = parseInt(term.value, 10) || 3;
    var advanceLow = v * ltv * 0.92;
    var advanceHigh = v * ltv;
    // Standard monthly rate shown is the ongoing 1.5% (month 1 is 1% promo).
    var monthly = v * (intRate / 100);
    var totalInterest = accrued(v, t);
    if (advanceEl) advanceEl.textContent = "S$" + fmt(advanceLow) + " to S$" + fmt(advanceHigh);
    interestEl.textContent = "S$" + fmt(totalInterest) + " (1% first month, then 1.5%/mo)";
    monthlyEl.textContent = "S$" + fmt(monthly);
    out.hidden = false;
  }
  function fmt(n) { return Math.round(n).toLocaleString("en-SG"); }
  [value, term].forEach(function (el) {
    if (el) el.addEventListener("input", calc);
  });
  calc();
})();
