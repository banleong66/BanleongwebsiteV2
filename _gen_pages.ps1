$root = "C:\Users\hlam6\OneDrive\Desktop\Ban Leong Website\ban-leong-redesign"
$DOM = "https://www.banleongpawnshop.sg"

function Head($title, $desc, $canon, $json) {
  return @"
<!DOCTYPE html>
<html lang="en-SG">
<head>
  <script>document.documentElement.classList.add("js");</script>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$title</title>
  <meta name="description" content="$desc">
  <link rel="canonical" href="$canon">
  <meta name="theme-color" content="#f7f8fa">
  <link rel="manifest" href="$DOM/manifest.json">
  <meta name="theme-color" content="#121317" media="(prefers-color-scheme: dark)">
  <link rel="icon" href="assets/img/favicon.svg" type="image/svg+xml">
  <link rel="icon" href="favicon.ico" sizes="32x32 16x16" type="image/x-icon">
  <link rel="stylesheet" href="assets/css/design-system.css">
  <link rel="stylesheet" href="assets/css/styles.css">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="Ban Leong Pawnshop">
  <meta property="og:title" content="$title">
  <meta property="og:description" content="$desc">
  <meta property="og:url" content="$canon">
  <meta property="og:image" content="$DOM/assets/img/og-image-social.png">
  <meta name="twitter:card" content="summary_large_image">
  <meta property="twitter:title" content="$title">
  <meta name="twitter:description" content="$desc">
  <meta name="twitter:image" content="$DOM/assets/img/og-image-social.png">
$json
</head>
"@
}

function Foot($active, $body) {
  return @"
<body>
  <div id="site-header-root" data-active="$active"></div>
<main id="main">
$body
</main>
  <div id="site-footer-root"></div>
  <div id="bottom-nav-root"></div>
  <script src="assets/js/partials.js"></script>
  <script src="assets/js/app.js"></script>
</body>
</html>
"@
}

function LBJSON($pageUrl, $bc) {
  $b = ""
  $p = 1
  foreach ($x in $bc) { $b += "      { `"@type`": `"ListItem`", `"position`": $p, `"name`": `"$($x[0])`", `"item`": `"$DOM/$($x[1])`" },`n"; $p++ }
  return @"
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "FinancialService",
    "name": "Ban Leong Pawnshop Pte Ltd",
    "image": "$DOM/assets/img/og-image-social.png",
    "url": "$pageUrl",
    "telephone": "+65 6910 9020",
    "priceRange": "$$",
    "address": [
      { "@type": "PostalAddress", "streetAddress": "678A Woodlands Avenue 6, #01-11", "addressLocality": "Singapore", "postalCode": "731678", "addressCountry": "SG" },
      { "@type": "PostalAddress", "streetAddress": "888 Woodlands Drive 50, #01-749", "addressLocality": "Singapore", "postalCode": "730888", "addressCountry": "SG" }
    ],
    "areaServed": [
      { "@type": "City", "name": "Admiralty" },{ "@type": "City", "name": "Woodlands" },{ "@type": "City", "name": "Marsiling" },
      { "@type": "City", "name": "Sembawang" },{ "@type": "City", "name": "Yishun" },{ "@type": "City", "name": "Singapore" }
    ],
    "openingHoursSpecification": [ { "@type": "OpeningHoursSpecification", "dayOfWeek": ["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"], "opens": "08:30", "closes": "20:00" } ]
  }
  </script>
  <script type="application/ld+json">
  { "@context": "https://schema.org", "@type": "BreadcrumbList", "itemListElement": [
$b  ] }
  </script>
"@
}

function FAQJSON($items) {
  $o = ""
  foreach ($it in $items) { $o += "      { `"@type`": `"Question`", `"name`": `"$($it[0])`", `"acceptedAnswer`": { `"@type`": `"Answer`", `"text`": `"$($it[1])`" } },`n" }
  return @"
  <script type="application/ld+json">
  { "@context": "https://schema.org", "@type": "FAQPage", "mainEntity": [
$o  ] }
  </script>
"@
}

function Hero($eyebrow, $h1, $lead) {
  return @"
    <section class="page-hero">
      <div class="container">
        <span class="eyebrow">$eyebrow</span>
        <h1 class="h1 mt-3" style="max-width:22ch">$h1</h1>
        <p class="lead mt-3" style="max-width:56ch">$lead</p>
      </div>
    </section>
"@
}

function CTA() {
  return @"
    <section class="section">
      <div class="container">
        <div class="cta-band reveal">
          <h2 class="h2">Ready to unlock cash from your valuables?</h2>
          <p class="lead mt-3">Visit a branch for a free, no-obligation valuation, or start your pawn loan online.</p>
          <div class="hero-cta justify-center mt-4">
            <a class="btn btn-dark btn-lg" href="/#estimator">Get a Pawn Loan</a>
            <a class="btn btn-ghost btn-lg" href="/online-renewal">Renew Pawn Ticket</a>
          </div>
        </div>
      </div>
    </section>
"@
}

function Card3($items) {
  $o = '    <section class="section">`n      <div class="container">`n        <div class="grid cols-3">`n'
  $d = 0
  foreach ($c in $items) {
    $o += '          <article class="card card-hover reveal' + $(if($d -eq 1){' delay-1'}elseif($d -eq 2){' delay-2'}else{''}) + '">'
    $o += '<span class="icon-tile" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="m9 12 2 2 4-4"/></svg></span>'
    $o += "<h3 class=`"h3 mt-4`">$($c[0])</h3><p class=`"muted mt-2`">$($c[1])</p></article>`n"
    $d++
  }
  $o += '        </div>`n      </div>`n    </section>`n'
  return $o
}

function Steps3($items) {
  $o = '    <section class="section">`n      <div class="container">`n        <div class="section-head center reveal"><h2 class="h2 mt-3">'+$($items[0])+'</h2></div>`n        <div class="grid cols-3 mt-6">`n'
  $d=0
  foreach ($s in $items[1]) {
    $o += '          <div class="card reveal' + $(if($d -eq 1){' delay-1'}elseif($d -eq 2){' delay-2'}else{''}) + '"><h3 class="h3">'+$s[0]+'</h3><p class="muted mt-2">'+$s[1]+'</p></div>`n'
    $d++
  }
  $o += '        </div>`n      </div>`n    </section>`n'
  return $o
}

function FAQSection($items) {
  $o = '    <section class="section">`n      <div class="container">`n        <div class="section-head center reveal"><h2 class="h2 mt-3">Frequently asked questions</h2></div>`n        <div class="faq reveal mt-5">`n'
  foreach ($it in $items) {
    $o += '          <div class="faq-item"><button class="faq-q" aria-expanded="false">'+$it[0]+'<svg class="chev" viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6"/></svg></button><div class="faq-a"><p>'+$it[1]+'</p></div></div>`n'
  }
  $o += '        </div>`n      </div>`n    </section>`n'
  return $o
}
# ================= SERVICE / TOPIC PAGES =================

# GOLD PAWN
$g = Hero "Gold pawn loan" "Pawn your gold for instant cash" "Bring 24k, 22k or 18k gold bars and jewellery to Ban Leong Pawnshop for a secured loan. Keep ownership of your gold, get cash the same visit, and redeem anytime."
$g += Card3 @(@("Gold bars & coins","Investment gold and bullion valued against the live spot price, with a firm offer on the spot."),@("Gold jewellery","Chains, rings and bangles assessed by purity and weight. No melting needed for a pawn loan."),@("Fair, transparent rates","First month 1% (promo for pawner redemptions), then 1.5% a month. Rates confirmed before you sign."))
$g += Steps3 @("How a gold pawn loan works", @(@("1. Bring your gold","Walk into either Woodlands branch with your gold and a valid ID. No appointment needed."),@("2. Get valued","We test purity and weight, then give you a firm loan offer while you wait."),@("3. Walk out with cash","Accept the offer and receive cash immediately. Redeem or renew anytime.")))
$gfaq = @(@("What gold can I pawn?","We accept 24k, 22k and 18k gold bars, coins and jewellery. Each item is tested for purity and weighed before we make an offer."),@("Do I lose ownership of my gold?","No. A pawn loan is secured against your gold. You keep ownership and can redeem your item by repaying the loan plus interest."),@("How fast do I get paid?","Valuation and payment happen in a single visit. Most customers walk out with cash in under fifteen minutes."))
$g += FAQSection $gfaq; $g += CTA
Set-Content -Path (Join-Path $root "gold-pawn.html") -Value ((Head "Gold Pawn Loan in Singapore | Ban Leong Pawnshop" "Pawn gold bars, coins and jewellery for instant cash at Ban Leong Pawnshop. Fair rates, insured vaults, redeem anytime. Two Woodlands branches." "$DOM/gold-pawn" ((LBJSON "$DOM/gold-pawn" @(@("Home",""),@("Gold Pawn","gold-pawn"))) + (FAQJSON $gfaq))) + (Foot "services" $g)) -NoNewline
Write-Host "gold-pawn.html"

# JEWELLERY PAWN
$j = Hero "Jewellery pawn loan" "Pawn your jewellery for quick cash" "Pledge gold, diamond and branded jewellery for a secured loan at Ban Leong Pawnshop. Free valuation, firm offer, cash the same visit, redeem anytime."
$j += Card3 @(@("Gold jewellery","Chains, bangles, rings and earrings assessed by purity and weight for a fair loan."),@("Diamond jewellery","Diamond rings and pieces valued on cut, carat, colour and clarity by our experienced team."),@("Secure vault storage","Pledged jewellery is kept in insured vaults and handled discreetly at all times."))
$j += Steps3 @("How a jewellery pawn works", @(@("1. Visit a branch","Bring your jewellery and ID to either Woodlands branch. Walk-ins are welcome."),@("2. Free valuation","We assess your piece and give a firm loan offer while you wait."),@("3. Get cash","Accept and receive cash immediately. Redeem or renew whenever suits you.")))
$jfaq = @(@("Can I pawn diamond jewellery?","Yes. We value diamond rings and pieces on cut, carat, colour and clarity, alongside any gold setting."),@("Is my jewellery safe?","Your pledged jewellery is stored in insured vaults and returned on redemption."),@("What do I need to bring?","Just the item and a valid photo ID. No appointment is required."))
$j += FAQSection $jfaq; $j += CTA
Set-Content -Path (Join-Path $root "jewellery-pawn.html") -Value ((Head "Jewellery Pawn Loan Singapore | Ban Leong Pawnshop" "Pawn gold and diamond jewellery for instant cash. Free valuation, insured vaults, fair rates. Two Woodlands branches, open daily." "$DOM/jewellery-pawn" ((LBJSON "$DOM/jewellery-pawn" @(@("Home",""),@("Jewellery Pawn","jewellery-pawn"))) + (FAQJSON $jfaq))) + (Foot "services" $j)) -NoNewline
Write-Host "jewellery-pawn.html"

# ROLEX PAWN
$r = Hero "Luxury watch pawn" "Pawn your Rolex for top value" "Get a secured loan against your Rolex and luxury watches at Ban Leong Pawnshop. Expert valuation, discreet handling, cash the same visit."
$r += Card3 @(@("Rolex models","Submariner, Datejust, Daytona, GMT-Master and more, valued by reference and condition."),@("Other luxury watches","Selected Omega, Patek Philippe, Audemars Piguet and Panerai pieces considered."),@("Discreet & insured","Your watch is stored securely in insured vaults and returned on redemption."))
$r += Steps3 @("How a watch pawn works", @(@("1. Bring your watch","Visit with your Rolex, box and papers if available, plus ID."),@("2. Expert valuation","We verify authenticity and condition, then offer a firm loan."),@("3. Receive cash","Accept and get paid immediately. Redeem or renew anytime.")))
$rfaq = @(@("Which Rolex models do you accept?","We accept most Rolex models including Submariner, Datejust, Daytona and GMT-Master, subject to verification."),@("Do I need the box and papers?","They help confirm authenticity and can improve your offer, but a watch can still be assessed without them."),@("Is my watch insured while pledged?","Yes. Pledged watches are kept in insured vaults and handled discreetly."))
$r += FAQSection $rfaq; $r += CTA
Set-Content -Path (Join-Path $root "rolex-pawn.html") -Value ((Head "Rolex Pawn Loan Singapore | Ban Leong Pawnshop" "Pawn your Rolex for a secured cash loan. Expert valuation, insured vaults, discreet service. Two Woodlands branches." "$DOM/rolex-pawn" ((LBJSON "$DOM/rolex-pawn" @(@("Home",""),@("Rolex Pawn","rolex-pawn"))) + (FAQJSON $rfaq))) + (Foot "services" $r)) -NoNewline
Write-Host "rolex-pawn.html"

# LUXURY WATCH PAWN
$l = Hero "Luxury watch pawn" "Pawn luxury watches for instant cash" "Secure a loan against prestige timepieces at Ban Leong Pawnshop. Fair, expert valuation and cash the same visit, with insured storage."
$l += Card3 @(@("Branded watches","Rolex, Omega, Patek Philippe, Audemars Piguet and other luxury marques assessed."),@("Condition matters","Serviced, boxed watches in good condition receive stronger offers."),@("Fast & confidential","Valuation and payment in one visit, handled discreetly."))
$l += Steps3 @("How a luxury watch pawn works", @(@("1. Bring your watch","Visit with the watch and ID; box and papers welcome."),@("2. Valuation","We check authenticity, model and condition, then quote a firm loan."),@("3. Get cash","Accept and walk out with cash. Redeem or renew anytime.")))
$lfaq = @(@("What watches can I pawn?","We consider Rolex and other luxury brands such as Omega, Patek Philippe and Audemars Piguet."),@("How is the loan amount decided?","By brand, model, condition and market demand, confirmed with you before you sign."),@("Is the process confidential?","Yes. All valuations and transactions are handled discreetly."))
$l += FAQSection $lfaq; $l += CTA
Set-Content -Path (Join-Path $root "luxury-watch-pawn.html") -Value ((Head "Luxury Watch Pawn Singapore | Ban Leong Pawnshop" "Pawn luxury watches for a secured cash loan. Expert valuation, insured storage, discreet service. Woodlands branches." "$DOM/luxury-watch-pawn" ((LBJSON "$DOM/luxury-watch-pawn" @(@("Home",""),@("Luxury Watch Pawn","luxury-watch-pawn"))) + (FAQJSON $lfaq))) + (Foot "services" $l)) -NoNewline
Write-Host "luxury-watch-pawn.html"

# DIAMOND PAWN
$d = Hero "Diamond pawn loan" "Pawn diamonds for instant cash" "Secure a loan against loose diamonds and diamond jewellery at Ban Leong Pawnshop. GIA-aware valuation, fair offers, cash the same visit."
$d += Card3 @(@("Loose diamonds","Assessed on carat, colour, clarity and cut for a fair secured loan."),@("Diamond jewellery","Rings, pendants and earrings valued as a complete piece."),@("Insured storage","Your diamonds are kept in insured vaults and returned on redemption."))
$d += Steps3 @("How a diamond pawn works", @(@("1. Bring your diamonds","Visit with the stone or jewellery and a valid ID."),@("2. Valuation","We grade the diamond and present a firm loan offer."),@("3. Receive cash","Accept and get paid immediately. Redeem or renew anytime.")))
$dfaq = @(@("Do you accept loose diamonds?","Yes. Loose diamonds are valued on the 4 Cs: carat, colour, clarity and cut."),@("Are GIA certificates needed?","A certificate helps confirm quality and may improve your offer, but is not required."),@("How are diamonds kept safe?","In insured vaults, returned in the same condition on redemption."))
$d += FAQSection $dfaq; $d += CTA
Set-Content -Path (Join-Path $root "diamond-pawn.html") -Value ((Head "Diamond Pawn Loan Singapore | Ban Leong Pawnshop" "Pawn loose diamonds and diamond jewellery for instant cash. GIA-aware valuation, insured vaults. Woodlands." "$DOM/diamond-pawn" ((LBJSON "$DOM/diamond-pawn" @(@("Home",""),@("Diamond Pawn","diamond-pawn"))) + (FAQJSON $dfaq))) + (Foot "services" $d)) -NoNewline
Write-Host "diamond-pawn.html"

# ================= PROCESS / INFO PAGES =================

# PAWN RENEWAL
$pr = Hero "Pawn ticket renewal" "Renew your pawn ticket easily" "Extend your pawn loan and keep your valuables safe with Ban Leong Pawnshop. Renew online in minutes or at either Woodlands branch."
$pr += Card3 @(@("Online renewal","Log in to our secure portal, select a ticket and pay interest via PayNow or PayLah."),@("Branch renewal","Visit either Woodlands branch before expiry and renew over the counter."),@("Stay protected","Renewing extends your loan so your pledged item remains with us, insured."))
$pr += Steps3 @("How renewal works", @(@("1. Sign in","Log in to your account on the renewal portal."),@("2. Review & pay","See the amount, interest and new due date, then pay."),@("3. Extended","Your ticket is extended and your item stays insured with us.")))
$prfaq = @(@("Can I renew online?","Yes. Online renewal is available for 678A Admiralty Branch tickets through our secure portal."),@("What if I cannot redeem in time?","Renew your ticket to extend the loan. If not renewed or redeemed, the item may be forfeited after the legal grace period."),@("How quickly does renewal take effect?","Online renewal updates your ticket status within 5 to 10 minutes of payment."))
$pr += FAQSection $prfaq; $pr += CTA
Set-Content -Path (Join-Path $root "pawn-renewal.html") -Value ((Head "Pawn Ticket Renewal Singapore | Ban Leong Pawnshop" "Renew your pawn ticket online or in branch. Extend your loan, keep your valuables insured. Simple, transparent, secure." "$DOM/pawn-renewal" ((LBJSON "$DOM/pawn-renewal" @(@("Home",""),@("Pawn Renewal","pawn-renewal"))) + (FAQJSON $prfaq))) + (Foot "renewal" $pr)) -NoNewline
Write-Host "pawn-renewal.html"

# HOW PAWNING WORKS
$hp = Hero "How pawning works" "Pawning made simple" "Understand exactly how a pawn loan works at Ban Leong Pawnshop, a licensed pawnbroker regulated under the Pawnbrokers Act of Singapore."
$hp += Steps3 @("The pawning process", @(@("1. Bring your item","Visit a branch with your gold, jewellery or watch and a valid ID."),@("2. Free valuation","We assess purity, weight and condition, then give a firm offer."),@("3. Get cash & redeem later","Accept and receive cash. Repay the loan plus interest to redeem your item.")))
$hp += Card3 @(@("You keep ownership","A pawn is a loan secured by your item. Ownership stays with you until redeemed."),@("Regulated & safe","Licensed under the Pawnbrokers Act, with insured vault storage."),@("No credit checks","Approval is based on your item's value, not your credit history."))
$hpfaq = @(@("Is pawning the same as selling?","No. Pawning is a loan against your item; you can redeem it later. Selling transfers ownership."),@("What documents do I need?","A valid photo ID. No bank statements or payslips are required."),@("How is the loan amount decided?","By the resale value of your item, confirmed with you before you sign."))
$hp += FAQSection $hpfaq; $hp += CTA
Set-Content -Path (Join-Path $root "how-pawning-works.html") -Value ((Head "How Pawning Works in Singapore | Ban Leong Pawnshop" "Learn how a pawn loan works: bring your item, get a free valuation, receive cash and redeem anytime. Licensed and regulated." "$DOM/how-pawning-works" ((LBJSON "$DOM/how-pawning-works" @(@("Home",""),@("How Pawning Works","how-pawning-works"))) + (FAQJSON $hpfaq))) + (Foot "about" $hp)) -NoNewline
Write-Host "how-pawning-works.html"

# PAWN INTEREST RATES
$pi = Hero "Pawn interest rates" "Clear, fair interest" "Ban Leong Pawnshop charges transparent monthly interest on pawn loans, with no hidden fees. Rates are confirmed in-store before you sign."
$pi += Card3 @(@("First month 1%","Promo rate of 1% for the first month on pawner redemptions, then 1.5% a month."),@("No hidden fees","The interest shown is what you pay. No administration surprises."),@("GST absorbed","GST is absorbed on resale, keeping your effective cost clear."))
$pi += Steps3 @("How interest is charged", @(@("1. Agreed up front","Your loan amount and interest are shown before you sign."),@("2. Charged monthly","Interest accrues monthly on the loan principal."),@("3. Pay to redeem","Repay the loan plus accrued interest to redeem your item.")))
$pifaq = @(@("What is the interest rate?","1% for the first month (promo for pawner redemptions), then 1.5% per month, with no hidden fees."),@("Are there other charges?","Online renewal carries a small admin fee to maintain the payment gateway. All charges are shown before you confirm."),@("When is interest due?","Monthly on the loan amount. You can redeem or renew at any time."))
$pi += FAQSection $pifaq; $pi += CTA
Set-Content -Path (Join-Path $root "pawn-interest-rates.html") -Value ((Head "Pawn Interest Rates Singapore | Ban Leong Pawnshop" "Transparent pawn loan interest: 1% first month, 1.5% monthly after. No hidden fees. Rates confirmed before you sign." "$DOM/pawn-interest-rates" ((LBJSON "$DOM/pawn-interest-rates" @(@("Home",""),@("Pawn Interest Rates","pawn-interest-rates"))) + (FAQJSON $pifaq))) + (Foot "about" $pi)) -NoNewline
Write-Host "pawn-interest-rates.html"

# FAQS
$fq = Hero "FAQs" "Common questions, answered plainly" "Straightforward answers about pawning, renewals, interest and licensed pawnbroking at Ban Leong Pawnshop."
$fqfaq = @(
  @("Is Ban Leong Pawnshop licensed?","Yes. We are a licensed pawnbroker regulated under the Pawnbrokers Act of Singapore, operating since 2006."),
  @("What can I pawn?","Gold, jewellery, diamonds and branded Rolex or luxury watches. Bring your item for a free valuation."),
  @("How is interest calculated?","Interest is charged monthly on the loan amount at rates confirmed in-store before you sign. No hidden fees."),
  @("How do I renew my pawn ticket?","Log in to the renewal portal, select your ticket, scan the QR to pay, and your status updates within 5 to 10 minutes. Or visit a branch."),
  @("What if I cannot redeem in time?","Renew your ticket to extend the loan. If not renewed or redeemed, the item may be forfeited after the legal grace period."),
  @("Do you do credit checks?","No. A pawn loan is secured by your item, so approval is based on its value, not your credit history.")
)
$fq += FAQSection $fqfaq; $fq += CTA
Set-Content -Path (Join-Path $root "faqs.html") -Value ((Head "Pawn Shop FAQs Singapore | Ban Leong Pawnshop" "Answers to common questions about pawning gold, jewellery and watches, interest rates, renewals and licensed pawnbroking." "$DOM/faqs" ((LBJSON "$DOM/faqs" @(@("Home",""),@("FAQs","faqs"))) + (FAQJSON $fqfaq))) + (Foot "" $fq)) -NoNewline
Write-Host "faqs.html"

# CONTACT
$ct = Hero "Contact us" "Visit or reach us anytime" "Two Woodlands branches, open daily. Call, WhatsApp or walk in for a free, no-obligation valuation."
$ct += @"
    <section class="section">
      <div class="container">
        <div class="grid cols-2" style="align-items:start; gap:clamp(2rem,5vw,4rem)">
          <div class="reveal">
            <h2 class="h2">Admiralty Branch</h2>
            <p class="lead mt-3">678A Woodlands Avenue 6, #01-11, Singapore 731678</p>
            <ul class="feature-list mt-3">
              <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Daily, 8:30am to 8:00pm</li>
              <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Tel: +65 6910 9020</li>
            </ul>
            <a class="btn btn-ghost mt-4" href="https://www.google.com/maps/search/?api=1&query=Ban+Leong+Pawnshop+Woodlands+Singapore" target="_blank" rel="noopener">View on map</a>
          </div>
          <div class="reveal delay-1">
            <h2 class="h2">888 Plaza Branch</h2>
            <p class="lead mt-3">888 Woodlands Drive 50, #01-749, Singapore 730888</p>
            <ul class="feature-list mt-3">
              <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Daily, 8:30am to 8:00pm</li>
              <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Tel: +65 6891 2218</li>
            </ul>
            <a class="btn btn-ghost mt-4" href="https://www.google.com/maps/search/?api=1&query=Ban+Leong+Pawnshop+Woodlands+Singapore" target="_blank" rel="noopener">View on map</a>
          </div>
        </div>
        <div class="cta-band reveal mt-7">
          <h2 class="h2">Prefer to chat?</h2>
          <p class="lead mt-3">Message us on WhatsApp for a quick, no-obligation estimate.</p>
          <div class="hero-cta justify-center mt-4">
            <a class="btn btn-dark btn-lg" href="https://wa.me/6569109020">WhatsApp Us</a>
            <a class="btn btn-ghost btn-lg" href="tel:+6569109020">Call +65 6910 9020</a>
          </div>
        </div>
      </div>
    </section>
"@
Set-Content -Path (Join-Path $root "contact.html") -Value ((Head "Contact Ban Leong Pawnshop | Woodlands Branches" "Reach Ban Leong Pawnshop by phone, WhatsApp or visit our two Woodlands branches. Open daily 8:30am to 8:00pm." "$DOM/contact" (LBJSON "$DOM/contact" @(@("Home",""),@("Contact","contact")))) + (Foot "" $ct)) -NoNewline
Write-Host "contact.html"

# ================= LOCATION PAGES =================
function LocPage($slug, $name, $lead, $extra, $faq) {
  $b = Hero "Pawnshop near $name" "Licensed pawnshop near $name" $lead
  $b += @"
    <section class="section">
      <div class="container">
        <div class="grid cols-2" style="align-items:start; gap:clamp(2rem,5vw,4rem)">
          <div class="reveal">
            <h2 class="h2">Our nearest branches</h2>
            <p class="lead mt-3">$extra</p>
            <ul class="feature-list mt-3">
              <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Admiralty Branch: 678A Woodlands Avenue 6, #01-11</li>
              <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> 888 Plaza Branch: 888 Woodlands Drive 50, #01-749</li>
              <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Open daily 8:30am to 8:00pm</li>
            </ul>
            <a class="btn btn-ghost mt-4" href="/contact">Full contact details</a>
          </div>
          <div class="reveal delay-1">
            <div class="card">
              <h3 class="h3">Why customers near $name choose us</h3>
              <div class="kv"><span>Licence</span><span>Pawnbrokers Act (SG)</span></div>
              <div class="kv"><span>Service</span><span>Gold, jewellery, watches</span></div>
              <div class="kv" style="border-bottom:0"><span>Travel</span><span>Short ride from $name</span></div>
            </div>
          </div>
        </div>
        <div class="cta-band reveal mt-7">
          <h2 class="h2">Need cash near $name?</h2>
          <p class="lead mt-3">Walk in for a free valuation, or message us on WhatsApp.</p>
          <div class="hero-cta justify-center mt-4">
            <a class="btn btn-dark btn-lg" href="/#estimator">Get a Pawn Loan</a>
            <a class="btn btn-ghost btn-lg" href="https://wa.me/6569109020">WhatsApp Us</a>
          </div>
        </div>
      </div>
    </section>
"@
  $b += FAQSection $faq
  $bc = @(@("Home",""),@("Locations","location"),@($name,"location/$slug"))
  Set-Content -Path (Join-Path $root "location/$slug.html") -Value ((Head "Pawnshop near $name | Ban Leong Pawnshop Singapore" "Licensed pawnshop near $name. Pawn gold, jewellery and Rolex watches. Two Woodlands branches, open daily." "$DOM/location/$slug" ((LBJSON "$DOM/location/$slug" $bc) + (FAQJSON $faq))) + (Foot "" $b)) -NoNewline
  Write-Host "location/$slug.html"
}

New-Item -ItemType Directory -Force -Path (Join-Path $root "location") | Out-Null
$locs = @{
  "admiralty" = @("Admiralty","Pawn or sell gold, jewellery and Rolex watches at a licensed pawnshop minutes from Admiralty MRT. Two Woodlands branches serve Admiralty daily.","Admiralty residents are a short trip from both our Woodlands branches, with easy access by MRT and bus.")
  "woodlands" = @("Woodlands","A licensed pawnshop in the heart of Woodlands. Pawn gold, jewellery and watches with fair rates and insured vaults.","Woodlands is home to both our branches, so help is always close by.")
  "marsiling" = @("Marsiling","Licensed pawnshop near Marsiling for gold, jewellery and watch loans. Quick cash, fair rates, open daily.","Marsiling is a short ride from our Woodlands branches via MRT and bus.")
  "sembawang" = @("Sembawang","Licensed pawnshop near Sembawang for instant cash against gold and watches. Free valuation, insured storage.","Sembawang customers reach our Woodlands branches easily by MRT and bus.")
  "yishun" = @("Yishun","Licensed pawnshop near Yishun for gold, jewellery and Rolex loans. Fair rates, discreet service.","Yishun is a short trip from our Woodlands branches, well served by MRT and bus.")
  "north-singapore" = @("North Singapore","Serving the North Region of Singapore with licensed pawnbroking. Gold, jewellery, diamonds and luxury watches.","We are the North Region authority for licensed pawnbroking, with two Woodlands branches.")
}
$locFaq = @(@("Which branch is closest?","Both branches are in Woodlands, a short MRT or bus ride from your location."),@("Do I need an appointment?","No. Walk-ins are welcome at both branches during opening hours."),@("What can I pawn near me?","Gold, jewellery, diamonds and branded Rolex or luxury watches, with a free valuation."))
foreach ($k in $locs.Keys) {
  LocPage $k $locs[$k][0] $locs[$k][1] $locs[$k][2] $locFaq
}

# ================= BLOG PAGES =================
function BlogPage($slug, $title, $desc, $h1, $paras, $faq) {
  $b = Hero "Blog" $h1 $desc
  $b += '    <section class="section">`n      <div class="container" style="max-width:760px">`n        <article class="stack" style="gap:2rem">`n'
  foreach ($p in $paras) { $b += "          <p class=`"muted mt-2`">$p</p>`n" }
  $b += '        </article>`n      </div>`n    </section>`n'
  $b += FAQSection $faq
  $b += CTA
  $bc = @(@("Home",""),@("Blog","blog"),@($title,"blog/$slug"))
  Set-Content -Path (Join-Path $root "blog/$slug.html") -Value ((Head "$title | Ban Leong Pawnshop" $desc "$DOM/blog/$slug" ((LBJSON "$DOM/blog/$slug" $bc) + (FAQJSON $faq))) + (Foot "" $b)) -NoNewline
  Write-Host "blog/$slug.html"
}

New-Item -ItemType Directory -Force -Path (Join-Path $root "blog") | Out-Null

$blogFaq = @(@("Is this general guidance?","Yes. Figures and rules can change; always confirm rates and terms in-store before you transact."),@("Do I need an appointment?","No. Walk into either Woodlands branch for a free valuation."))

BlogPage "gold-price-singapore" "Singapore Gold Price Guide" "How gold prices in Singapore affect your pawn loan, and what to know before you pledge gold." "How Singapore gold prices affect your pawn loan" @(
  "Gold prices in Singapore track global spot rates, influenced by the US dollar, interest rates and demand. When prices rise, the loan value of your gold can rise too.",
  "At Ban Leong Pawnshop, gold loans are based on the live market value of your item, assessed by purity and weight. We explain the valuation before you sign.",
  "If you are unsure whether to pawn now or later, remember a pawn loan lets you keep ownership of your gold and redeem it when prices suit you."
) $blogFaq

BlogPage "how-to-pawn-gold" "How to Pawn Gold in Singapore" "A simple step-by-step guide to pawning gold safely with a licensed pawnbroker." "How to pawn gold: a step-by-step guide" @(
  "Bring your gold and a valid ID to a licensed branch. No appointment is needed.",
  "The pawnbroker tests purity and weighs your item, then offers a secured loan amount based on its value.",
  "Accept the offer and receive cash the same visit. You keep ownership and can redeem your gold by repaying the loan plus interest."
) $blogFaq

BlogPage "how-to-renew-pawn-ticket" "How to Renew Your Pawn Ticket" "Renew a pawn ticket online or in branch to extend your loan and keep your item safe." "How to renew your pawn ticket online" @(
  "Online renewal is available for 678A Admiralty Branch tickets through our secure portal.",
  "Sign in, select the ticket, review the interest and new due date, then pay via PayNow or PayLah.",
  "Your ticket status updates within 5 to 10 minutes of payment, and your pledged item stays insured with us."
) $blogFaq

BlogPage "licensed-pawnshop-guide" "Licensed Pawnshop Guide Singapore" "Why choosing a licensed pawnbroker under the Pawnbrokers Act protects you." "Why choose a licensed pawnshop in Singapore" @(
  "Licensed pawnbrokers in Singapore are regulated under the Pawnbrokers Act, which sets clear rules on interest, redemption and storage.",
  "Your pledged items are kept in insured vaults, and rates are confirmed with you before you sign.",
  "Choosing a licensed shop like Ban Leong Pawnshop means fair treatment, transparent costs and a business accountable to the regulator."
) $blogFaq

