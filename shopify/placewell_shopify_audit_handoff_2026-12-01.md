# PlaceWell Shopify Storefront — Prioritized Audit & Copilot Handoff

**Audit date:** 2026-12-01  
**Storefront:** https://shopplacewell.com  
**Purpose:** A review-first, evidence-driven issue backlog for a locally running Copilot coding agent.  
**Execution status:** **NO CODE CHANGES APPROVED.** Inspect the implementation, reproduce, propose specific changes and regression tests, then request owner approval before editing, committing, deploying, or changing Shopify content.

## 0. Read this first: audit scope and confidence

The publicly accessible storefront was rechecked on December 1, 2026 using page/text retrieval. Homepage, collections, four product pages, How It Works, FAQ, The App, and Shipping & Returns were accessible. **No interactive mobile viewport, tap/swipe, JavaScript execution, authenticated Shopify admin session, end-to-end test checkout, physical printing, or real-device app test was performed.** Do not equate content found in HTML with a visible user-facing error; some text is hidden in inactive states or used as a placeholder.

**Critical correction to the earlier preliminary audit:** The earlier claim that How It Works, FAQ, and App pages still instruct users to scan individual labels is **not supported by the fresh live check**. Those pages currently describe scanning the **Order QR**. Do **not** change them on the assumption that per-label QR instructions are still present. Instead perform a limited regression check for consistency.

**Confidence legend:**
- **Verified in retrieved live page content:** A specific string/claim appears in the publicly returned page text as of audit date. Its visibility and behavior after JavaScript runs may still be unverified.
- **Needs interactive reproduction:** Possible bug/UX weakness, not a confirmed defect.
- **Business decision:** Owner must approve a rule/copy/policy change.
- **Future improvement:** Optional optimization; do not silently change the current design.

**Priority legend:** P0 = confirmed purchase/data/compatibility blocker once reproduced; P1 = fix before launching paid acquisition; P2 = high-value quality and conversion; P3 = polish/optional.

## 1. Product and system guardrails

### Current documented design / decisions
- Business: Shopify store selling personalized, weatherproof printed PlaceWell labels, plus optional free companion app. No required account or subscription.
- Label formats: Round 1.5 in diameter, 30 labels/sheet; Tall/Rectangle 1.25 × 2.125 in, 20/sheet; Square 1.75 × 1.75 in, 20/sheet; Storage 4 × 5 in portrait, 12/pack.
- The printed individual labels **do not have per-item QR codes**. The single order-level QR is supplied with an order for optional app import/setup.
- The app is local-first; the public FAQ says personal edits/photos stay on device, and reimporting the order does not restore personal edits. Verify implementation before modifying any claims.
- Existing physical labels and printed QR URL formats are **long-lived compatibility contracts**. Preserve all deployed/printed links and payload interpretation.
- Existing label PDFs/artwork, typography, borders, exact dimensions, fonts, and colors are canonical; do not AI-recreate or loosely approximate them. Square-label artwork has an approved Josefin Sans decision. Storage font selection is customer-configurable (single selected font, not a collage of font styles on each product image).
- Physical production, QR scanning on devices, checkout settlement, App Store / Play Console releases, and printer results **have not been validated by this audit**.

### Current live content observed
- All four products and collection cards show **$10.53** in retrieved text on 2026-12-01. Do not replace with an older $21.53 figure absent fresh proof and owner approval.
- Pages currently say **Order QR** (How It Works, App, FAQ, product pages). This is the correct current design.
- Shopify storefront is live. App landing page displays App Store and Google Play links. This verifies published links exist, not actual installed build behavior.

### Known unknowns
- Theme version/source file locations; whether Shopify theme, app embed or custom script owns configurator behavior.
- Exact relationship between storefront preview, server-side PDF generation and printed output.
- Which messages are hidden until an error/state is active.
- Shipping service levels actually met, pricing/discount/tax rules, and whether any app/data claims changed after publishing.

**Agent discovery instruction:** First inventory the current code structure, theme blocks/snippets, storefront JavaScript, preview generation, cart metadata/properties, and the app/order-QR integrations. Report findings before proposing a replacement. Do not request or print secrets, keys, tokens, HMACs, customer orders, service-account files, or financial records. Use synthetic test data only.

## 2. Priority summary

| ID | Priority | Type | Finding | Evidence/Status |
|---|---|---|---|---|
| PW-01 | **P1** | Copy/logic | Storage configurator says **“View included spice names”** and **“0 labels included”** in retrieved content | Verified text; check rendered state before edit |
| PW-02 | **P1** | Purchase-critical QA | Preview generation and failure handling untested for all four SKUs | Needs interactive reproduction; fallback error string appears in returned HTML |
| PW-03 | **P1** | Purchase-critical QA | Cart/order customization, quantities, and distinct configurations untested | Needs end-to-end validation |
| PW-04 | **P1** | Mobile QA | 30/20/12-name form, keyboard, paste, swatches, previews and CTA untested on real/mobile-size screens | Needs interactive reproduction |
| PW-05 | **P1** | Claim consistency | “Printed exactly as shown” vs preview of only **representative named labels** | Verified wording; assess promise and final approval flow |
| PW-06 | **P2** | Business rule | Storage requires **at least 9 names** in 12-label pack; only 3 blanks | Verified disclosed rule; change only after owner approval |
| PW-07 | **P2** | Pricing QA | Verify product, collection, cart and checkout totals across custom sheets/packs | Current retrieved price $10.53 consistent; old price discrepancy **not reproduced** |
| PW-08 | **P2** | Homepage UX | Headline and “smart” language may not immediately explain printed labels and order QR | Copy opportunity, not a bug |
| PW-09 | **P2** | Mobile navigation | Autoplay carousel, swipe/tap targets, reduced-motion and alternate shop path need testing | Needs interactive reproduction |
| PW-10 | **P2** | Image QA | Label borders, size, PDF-faithfulness, zoom, and load experience need mobile review | Needs image/interactive verification |
| PW-11 | **P2** | Shipping trust | Same-business-day claim, delivery estimates, materials/care and policy alignment require owner verification | Claim published; operational accuracy unknown |
| PW-12 | **P2** | Accessibility/performance | Keyboard/focus, contrast, screen readers, image performance, responsive overflow | Not measured; test before claiming defects |
| PW-13 | **P3** | Copy | “Save Time Everyday” should read “Save Time Every Day” | Verified homepage text |
| PW-14 | **P3** | Merchandising | SKU format/size/count/price comparison and optional app explanation can be clearer | Future improvement |
| PW-15 | **P3** | Legal/content review | Check privacy and terms wording against current local-first app behavior | Owner/legal review; no observed legal finding |
| PW-16 | **Regression only** | QR architecture | Current pages already use **Order QR** correctly | No active defect; preserve existing design |

> Priority is for investigation and handling. Do not mark speculative QA items as confirmed failures. If a purchase blocker is reproduced, escalate that item to **P0**.

## 3. Detailed tickets

### PW-01 — Storage configurator contains spice-specific and misleading placeholder wording — P1

**URL:** https://shopplacewell.com/products/storage-labels-boxes-totes

**Evidence:** Public page retrieval includes “3. Names (Predefined Set)”, “0 labels included View included spice names”, while this product is a 12-label storage pack offering Kids Room/Garage/Basement/Custom. The same page shows “12 labels per pack.”

**Investigation:** Determine whether these strings are visible after JS loads and when selecting each preset. Inspect shared template code for incorrect hardcoded spice-specific strings and the source of the zero count.

**Proposed correction (subject to approval):** Use storage-specific copy such as “View included storage names” and count based on selected preset; maintain meaningful handling of custom/empty state. Do not modify rules or data as part of a copy fix.

**Acceptance criteria:** Each preset shows its correct name list/count; Custom shows a truthful empty state; other SKUs retain spice-specific wording where appropriate; no JS console exceptions; mobile layout is readable.

### PW-02 — Preview rendering, approval, fallback and exact label fidelity — P1

**URLs:** All four product pages listed below.

**Evidence:** Retrieved markup contains “Preview not available. Please try again.” This is likely a fallback/error container and **does not prove preview fails**. Storage explicitly states it previews representative named labels, not every label.

**Test matrix:** All SKUs × predefined/custom × font choices × ink choices × minimum/maximum names × blank positions × long/multiline names × punctuation/unicode and duplicate names. Verify preview requests, loading/timeout states, retry, visual borders, text fit and dimensions against existing approved rendering/PDF; do not fabricate new artwork.

**Acceptance criteria:** Preview succeeds for valid synthetic selections; meaningful error and retry when intentionally simulated; no errors silently swallowed; preview accurately reflects chosen format/font/color/names and correctly discloses sample-only scope. If full-PDF rendering is an architectural change, propose separately for owner approval.

### PW-03 — Cart, configuration isolation and quantity integrity — P1

**Evidence:** Forms support adding sheets/packs and a separate quantity UI (“Sheet quantity follows your configured sheets”). Relationship between adding multiple distinct named sets vs copies of the same set is unclear without interaction.

**Test matrix:** (1) One predefined sheet; (2) one custom sheet; (3) two sheets with different names; (4) two matching sheets; (5) multiple font/color configurations; (6) cart edit/removal; (7) back navigation; (8) browser refresh; (9) cart-to-checkout summary; (10) tax/shipping preview. Use a non-purchasing test checkout, Shopify test environment or approved method; **do not place real paid orders**.

**Acceptance criteria:** Prices/quantity correct; no merging of distinct configurations; no name/font/color loss; final order metadata needed for fulfillment is preserved; no duplicate charge or unintended doubling; cart display understandable.

### PW-04 — Mobile customization usability and functional regression — P1

**Status:** Not tested on a rendered device or mobile viewport. Do not claim a defect until reproduced.

**Target sizes:** 320, 375/390, 414, and 768 CSS px, plus desktop. Browser priorities: iPhone Safari and Android Chrome; browser emulation is screening, not physical-device confirmation.

**Test:** Header and cart drawer; category navigation; image gallery swipe; selectable fonts/ink swatches; scrolling through 30/20/12 fields; mobile keyboard obscuring controls; Paste a List; validation focus/scroll; font/color selection; preview and retry; Add to Cart tap target; orientation; back/refresh; no horizontal overflow. Check 200% text zoom and large text where possible.

**Acceptance criteria:** No occluded fields/buttons, accidental selections, forced horizontal scrolling, lost entries, non-scrollable overlays or inaccessible CTA. Record screenshots, viewport, browser, reproduction steps and severity for every actual issue.

### PW-05 — Preview promise vs representative samples — P1

**Evidence:** FAQ says custom labels print exactly as they appear in the approved preview. Storage says generated preview checks representative named labels, not every label. Product pages also display “Printed exactly as shown.” This creates an expectation gap, even if implemented as designed.

**Decision needed:** Does the final approval screen show all names or only samples? If only samples, propose truthful concise copy and explicit name review, **without changing print algorithm**. Determine whether any other SKU has the same limitation.

**Acceptance criteria:** Every page accurately explains what is and is not previewed; customer can review actual names/spelling/quantities before cart/checkout; final-sale promise is not overstated.

### PW-06 — Storage minimum names / writable blank limitation — P2; owner decision

**Evidence:** Public page says 9 of 12 names required; up to 3 unnamed positions become writable blanks. Other spice SKUs allow at least one name and remaining blanks.

**Question for owner:** Is 9-name minimum a deliberate packaging/fulfillment requirement? Do not change validation or backend until answered.

**Acceptance criteria:** Restriction is clearly explained if retained; UI and server enforce same rule; blank-label behavior is reflected in fulfillment if modified with owner approval.

### PW-07 — Price and quantity consistency — P2 QA

**Evidence:** On recheck, public product pages and collection show $10.53. Earlier suggestion of $21.53 pricing is not confirmed as a current issue.

**Test:** Cards, per sheet/pack price, added custom sheets, cart subtotal, discount, taxes, shipping and total. Flag only reproducible mismatch, recording timestamp and environment. Avoid changing merchant pricing automatically.

### PW-08 — Homepage messaging and actual buying proposition — P2 opportunity

**Evidence:** Homepage headline “Organize Your Home, Smarter.” Subline “Smart Labels for spices, pantry, storage bins, and more.” Footer states “Beautiful labels. A useful app. No subscription required.”

**Opportunity:** A first-time buyer may not know whether QR codes are on each label or whether the app is needed. Propose copy emphasizing personalized printed labels, no required account/app, and included optional order QR. Avoid implying per-label scanning.

**Acceptance criteria:** Owner approves proposed copy; mobile hero still works; no unsupported claims or changes to products.

### PW-09 — Carousel interaction / accessibility — P2 QA

**Status:** The homepage publishes links to Round, Tall, Square and storage use cases. Autoplay, swipe, focus order and reduced-motion behavior are **not tested**.

**Test:** Correct destination for all cards; swipe and keyboard navigation; stop/pause under interaction; respect prefers-reduced-motion; no inaccessible hidden links; clear alternate Shop navigation; no cumulative layout shift.

### PW-10 — Product-gallery fidelity and zoom — P2 QA

**Status:** Four products show main image and thumbnails. This audit did not independently compare product imagery pixel-by-pixel with the approved label PDFs.

**Test:** Main plus all gallery images per SKU; mobile fit/zoom, correct label names, borders, logos, alignment, aspect ratios, and no per-label QR. Follow approved product-gallery assets and existing PDFs. Flag inconsistencies; do not regenerate labels with AI or replace user-approved images without review.

### PW-11 — Shipping/materials/care trust assertions — P2 business confirmation

**Evidence:** Shipping policy says typically personalized, prepared and shipped same business day for orders on business days; ships to US/Canada; shipping cost displayed at checkout; cancellation within two hours if not processed; damage claims within seven days. Product pages describe weatherproof labels.

**Action:** Ask owner to validate operations, carrier methods, material performance and return handling; ensure checkout estimates and policy are internally consistent. Provide wording proposal only when current assertion is inaccurate. Do not invent shipping guarantees or material claims.

### PW-12 — Accessibility, responsive stability and page performance — P2 QA

**Test:** Lighthouse/axe where available; keyboard focus and trapped dialogs; color swatch accessible names; form labels, error announcements and headings; image alt text; legibility/contrast; 200% zoom; Core Web Vitals/mobile images, lazy loading, script size and layout shifts. Separate measured metrics from guesses. Avoid broad theme rewrites; make targeted fixes after owner approval.

### PW-13 — Grammar — P3

**Evidence:** Homepage uses “Save Time Everyday.” Proposed text: “Save Time Every Day.”

**Acceptance criteria:** Only intended visible copy changes; translated/localized variants handled if applicable.

### PW-14 — Product comparisons and merchandising — P3

**Opportunity:** On collection/homepage cards, optionally show dimensions, labels per sheet/pack and price, and a single clear Shop All destination. Current shop collection already lists a short size line for products. Provide low-impact proposed mockups/copy; get owner approval first.

### PW-15 — Privacy, policies, app release and data claims — P3 review

**Action:** Verify live published policy wording against actual app local-first data handling, any current app release, and Shopify integrations. Production and release status need checking in Shopify admin, App Store Connect or Play Console as appropriate; public listing alone is insufficient. Legal review by owner/qualified reviewer; no automatic policy rewrite.

### PW-16 — Order QR regression only — no active bug

**Live 2026-12-01 observations:**
- How It Works says “Scan the Order QR included with your order.”
- FAQ says “Scan the Order QR” to add an order; describes local-only personal edits.
- The App page says “Scan the Order QR included with your order.”
- All four product pages mention Order QR, not per-item QR scanning.

**Do not reopen older per-label QR behavior.** Regression tests should verify old physical QR URLs and current printed order QR remain supported. Any URL format/routing change requires separate compatibility analysis and owner approval.

## 4. Agent workflow and release safeguards

### Step A — Discovery, no edits
1. Identify Shopify theme repo, branch, local runtime, version, custom configurator ownership and deployment pipeline.
2. Map product templates, CSS, JavaScript, preview renderer, server endpoints, cart line-item metadata and QR/app dependencies.
3. Inspect relevant tests and compare the actual production source to the observed site.
4. Reproduce each ticket in a safe environment using synthetic inputs. Tag **confirmed**, **not reproduced**, **blocked**, or **decision needed**.
5. Return a short report with file references, screenshots, reproduction steps, risk, proposed scoped changes, and regression plan.

### Step B — Propose before editing
- Submit a phase-1 proposal scoped to PW-01, any verified PW-02/PW-03/PW-04 failures, and PW-05 wording.
- For PW-06 / PW-08 / policy changes, present choices and ask owner for a decision.
- No hidden architecture, customer-facing behavior, print-generation, QR, price, legal-policy or production changes.

### Step C — Only after explicit approval
- Make smallest targeted changes; include tests; review diffs; keep rollback plan.
- Validate desktop and mobile emulator plus physical-device testing **only when owner actually performs/confirms it**.
- Keep snapshots/test evidence; deploy only after separate explicit approval. Never claim production, printer, store, mobile or app releases verified from simulated checks.

### Output format requested from Copilot
For each ticket return:
```
ID / Priority:
Status: confirmed | not reproduced | blocked | owner decision
Affected URL(s) and file(s):
Steps to reproduce:
Expected / actual behavior:
Evidence: screenshot/log (redacted; no secrets/customer data)
Root cause (if established):
Minimal proposed fix:
Compatibility/QR/printing risks:
Test plan and results:
Approval required:
```

## 5. Test scenario matrix

| Scenario | Round 30 | Tall 20 | Square 20 | Storage 12 |
|---|---|---|---|---|
| Predefined names populated and correct | Test | Test | Test | Test each preset |
| Custom minimum and maximum names | Test | Test | Test | Test 9–12; decide on minimum |
| Blanks render and fulfill as specified | Test | Test | Test | Test max 3 |
| Font/ink choice preserved | Test | Test | Test | Test |
| Preview success/error/retry | Test | Test | Test | Test |
| Label dimensions/borders/fonts | Test vs PDF | Test vs PDF | Test vs PDF | Test vs PDF |
| Multiple configured sheets/packs | Test | Test | Test | Test |
| Cart summary and back navigation | Test | Test | Test | Test |
| 375px mobile form and buttons | Test | Test | Test | Test |
| 320px/mobile edge and zoom | Test | Test | Test | Test |
| Distinct configurations not merged | Test | Test | Test | Test |

**Other checks:** carousel navigation and reduced motion, menu/cart overlays, gallery swipe and zoom, shipping/checkout estimates, contact/support links, app store outbound links, sizes/actual-size fit-guide downloads, and owner-approved production/physical-device validation.

## 6. Sources and verification URLs (rechecked 2026-12-01)

- Homepage: https://shopplacewell.com/
- All products: https://shopplacewell.com/collections/all
- Round: https://shopplacewell.com/products/1-5-round-labels
- Tall: https://shopplacewell.com/products/1-25-rectangular-labels
- Square: https://shopplacewell.com/products/1-75-square-labels
- Storage: https://shopplacewell.com/products/storage-labels-boxes-totes
- How it works: https://shopplacewell.com/pages/how-it-works
- FAQ: https://shopplacewell.com/pages/faq
- App: https://shopplacewell.com/pages/the-placewell-app
- Shipping/returns: https://shopplacewell.com/pages/shipping-returns

**Note:** Public HTML extraction can include inactive/template UI, so the agent must check actual rendered states before fixing apparent failures or copy errors.

## 7. Definition of done

- Every priority item is classified with reproducible evidence or explicitly marked not reproduced/needs decision.
- No per-label QR introduced; existing order QR/old printed URLs remain compatible.
- No regression to no-account/local-first experience.
- Names/fonts/colors/print dimensions/quantity/cart order properties remain correct.
- Mobile QA has environment details and screenshots; physical-device checks are claimed only with owner confirmation.
- No user funds, real checkout, customer data, secrets, deployment, or physical printing used without explicit permission.
- Owner has reviewed and approved the exact plan **before implementation** and any separate production deployment.
