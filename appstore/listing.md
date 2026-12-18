# VoltOnce — App Store Connect listing pack (PREPARED, not submitted)

Copy mirrors the Google Play listing record for the same app (source:
`/home/hatch/workspace/google-play-apps/voltonce/release/v1.0/listing/listing-text.md`),
with store wording adapted for the App Store. Pricing parity verified
2026-12-18 from the shipped core + BUILD-RECORD: **$0.99 PAID-UPFRONT**
download, **NO in-app purchases** (the filed Android build is the
unlocked paid-upfront rebuild — billing-string sweep of the signed
AAB/APK: pro_unlock / BILLING / billingclient / BillingBridge all 0).

## Identity
- **Name:** `VoltOnce: Electrician Calc` (27 — exact Play title parity)
- **Subtitle:** `NEC calculators, all included` (29)
- **Bundle ID:** com.mergifystudios.voltonce
- **SKU:** voltonce-ios
- **Categories:** Utilities (primary) — Play: Productivity; professional trade tool
- **Price:** $0.99 paid download. No IAP, no subscriptions, no ads.
- **Age rating:** expected 4+ (questionnaire at submission; no objectionable content).

## Promotional text (170 chars)
Field calculators for US electricians — NEC-first and honest about what they are. Pay once, every calculator is included. No subscription, no ads, no account.

## Description
Field calculators for US electricians — NEC-first, imperial-native, and honest about what they are: fast field estimates on the standard published tables, not a substitute for the code book.

EVERYTHING IS INCLUDED
You pay once on the App Store and every calculator is yours, in full — there is nothing else to buy:
• Voltage drop — single- and three-phase, copper and aluminum, with the 3% branch-circuit / 5% total guidance shown on every result
• Conduit fill — THHN conductors in EMT against the Chapter 9 fill limits (53% / 31% / 40%)
• Box fill — required box volume from conductors, grounds counted as one allowance, devices at two allowances, clamps at one
• Wire ampacity lookup — headline values by size, material and temperature column, with the small-conductor overcurrent caps flagged
• Motor full-load amps — by horsepower, phase and voltage
• Breaker sizing — continuous loads at 125%, motor branches up to 250% of table FLA, standard sizes
• Unlimited saved jobs — a job's calculations live together

No subscription. No ads. No account. No in-app purchases.

WHICH CODE EDITION?
The tables and formulas follow the NEC 2023 edition — the edition in force in most jurisdictions today. The NEC 2026 edition is published and state and local adoptions are rolling out through 2026–2027. Check which edition your jurisdiction has adopted, and always verify a result against the code book and your local amendments before you pull wire.

PRIVATE BY DESIGN
VoltOnce collects nothing. It contains no network code at all. Everything you calculate and save stays on this phone.

Made by Mergify Studios.

## Keywords (100 chars)
electrician calculator,voltage drop,conduit fill,box fill,ampacity,motor fla,breaker sizing,NEC

## URLs
- **Privacy Policy URL:** https://mergifystudios.com/voltonce/privacy.html
- **Support URL:** https://mergifystudios.com/ (fleet site; app page where published)

## App Privacy label
Data Not Collected — the app is fully on-device (localStorage only),
no accounts, no analytics, no tracking, no network code; calculations
and saved jobs never leave the device. Declare "Data Not Collected"
at submission.

## App Review Information
- **Sign-in required:** No.
- **Notes:** see the app's BUILD-RECORD-IOS.md for the bridge surface
  and the iOS cuts applied to the core (no promo-code entry exists in
  this app; paid-upfront — no paywall, no IAP, nothing held back).
