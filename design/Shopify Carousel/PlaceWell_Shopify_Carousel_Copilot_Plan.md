# PlaceWell — Homepage Smart Organization Carousel
**Implementation handoff for local GitHub Copilot**  
**Status:** Design approved; implementation NOT authorized or performed  
**Date:** November 29, 2026  
**Existing custom theme name:** `PlaceWell - Storage Product review` (underlying files not reviewed)

## 1. Executive decision summary
Replace the current first horizontal spice-jar homepage image section with a **collection-driven, gently curved, auto-rotating carousel**. The entire photo/card is clickable. No “View Labels” CTA and no directional arrows. Pagination dots are permitted. Use these approved words:

- **Headline:** Organize Your Home, Smarter.
- **Subtitle:** Smart Labels for spices, pantry, storage bins, and more.
- **Spice titles:** Round Labels; Tall Labels; Square Labels.
- **Storage titles:** Holiday Storage; Toy Storage; Garage Organization; Gift Wrap Storage.

Seven marketing cards link to **four actual products**: each of the three spice shapes links to its own Shopify product page; all four storage use-case cards link to the same storage-label product page. This is important: carousel card ≠ SKU ≠ Shopify product.

**Source-of-truth hierarchy:** existing theme code/configuration first; actual Shopify product/collection records second; approved card photography and user-supplied label PDFs third; mockup renders are *layout references only*. Do not extract label artwork from AI-generated layout mockups.

## 2. Product, business, and release context
- PlaceWell sells printed customizable organization labels through its live Shopify storefront (`www.shopplacewell.com`, live status reported by owner; not independently verified).
- The PlaceWell mobile apps are available for iOS and Android according to owner. The app is free, with no required subscription; preserve local-first, no-required-account behavior.
- Round spice labels: **1.5 inch diameter**. Tall/portrait rectangular spice labels: **1.25 × 2.125 inches**. Square spice labels: **1.75 × 1.75 inches**. Storage labels are described as **5 × 4 inches**; verify the final print-orientation/actual PDF geometry before asserting an exact on-container scale.
- Labels can be QR-enabled or standard/QR-free depending on the product offering. **Do not portray a QR-free label as a functional QR label.** Subtitle mentioning “Smart Labels” is approved marketing copy, but ensure product-detail information clearly distinguishes smart versus standard options.
- Existing printed QR URLs, identifiers, and issued physical labels are long-lived compatibility contracts. This storefront project must not modify them or any app behavior.
- No Shopify theme source, Shopify admin settings, production preview, mobile-device behavior, or physical printing has been independently reviewed or validated.

## 3. Shipped vs. approved vs. unverified
| Category | Current state |
|---|---|
| Existing shop | Owner reports Shopify storefront live |
| Existing home hero | Owner reports horizontal spice-jar scene; code not inspected |
| Custom Shopify theme | Name provided; theme files not inspected |
| 7 card photography concepts | Visually approved by owner in discussion |
| Curve, typography, desktop/mobile mockup | Visual design approved |
| Auto-rotation, clickable cards, dots | Requirements approved; not implemented |
| Collection and per-product multiple cards | Architecture proposal, not verified in theme |
| Digital labels vs. physical dimensions | Several proof iterations; no physical validation |
| Release in Shopify | Not implemented, not previewed, not deployed |

## 4. Approved visual layout
- Desktop: centered prominent 4:5 product card; adjacent cards show reduced scale and shallow Y-axis rotation to suggest a curved carousel. More distant cards may be partially visible. Avoid extreme perspective, distorted labels, or overlapping tap targets.
- Mobile: one dominant centered card and partial neighboring cards, horizontal swipe/drag. Title should remain legible, cards must not be cropped in a way that hides the label.
- Soft cream/white surroundings, deep green text, restrained clay/brown accent, unobtrusive shadows; reflect the existing storefront branding after inspecting theme styles.
- Headline centered above the cards, subtitle beneath headline. Card title underneath image. Do not put additional buttons on cards.
- No two directional arrows or curved arrow diagram. Pagination dots below cards only. A visible “AUTO-ROTATING” badge is not required and should not be added.
- All card images should be based on owner-approved assets, not invented or re-generated replacements. 4:5 master target ~1600 × 2000 pixels; approved proofs are often ~1122 × 1402. Preserve image fidelity and crop-safe zones.

## 5. Exact initial card map
| Order | Card title | Shopify destination | Image asset |
|---|---|---|---|
| 1 | Round Labels | Round spice-label product | Approved round jars image; Turmeric / Paprika / Oregano |
| 2 | Tall Labels | Portrait rectangular spice-label product | Approved three jars; Basil / Cumin / Cayenne Pepper |
| 3 | Square Labels | Square spice-label product | Latest approved square design; Cinnamon / Chili Flakes / Basil |
| 4 | Holiday Storage | Storage-label product | Black tote, yellow lid; Holiday Decor; approved latest clay PDF artwork |
| 5 | Toy Storage | Storage-label product | Clear tote, toys; Toys, Editorial Serif; approved proof |
| 6 | Garage Organization | Storage-label product | Black tote, yellow lid; Hand Tools, Mono Spec; approved proof |
| 7 | Gift Wrap Storage | Storage-label product | Clear tote, wrapping supplies; Gift Wrap, Modern Sans; final approved border version |

**Do not hardcode product URLs in the carousel.** Resolve them from Shopify product references to avoid broken links if handles change. Final image filenames and Shopify media IDs must be mapped locally; they are not asserted here.

## 6. Recommended configurable data model — validate against theme before coding
A normal Shopify collection returns each product once; it does **not** natively produce multiple distinct use-case cards for one product. Therefore use a **collection as the product inclusion gate**, plus an **admin-managed list of slide records per product**.

Preferred candidate design:
1. Create a Shopify collection, e.g. `homepage-carousel` (manual or automated per merchant choice). This controls which products are eligible.
2. Define a metaobject type `placewell_carousel_card` (working name), fields: `title` (single-line text), `image` (file reference), `image_alt` (text), `sort_order` (number, optional). Do **not** store a mutable freeform product URL in each card.
3. Add a **product metafield** such as `custom.carousel_cards` as a **list of metaobject references**. For each product in the collection, render its referenced records. All cards in that list link to that parent product's `product.url`.
4. Fallback: when a collection product has no card records, render one slide from its product featured image and product title. This ensures a newly eligible product appears without homepage template edits, assuming it has a usable featured image.
5. Allow per-product card image/title management from Shopify admin. For cross-product ordering, first use the collection's merchant-managed product order and within-product metaobject list order. **Caveat:** this groups a product’s multiple cards together, not arbitrary global interleaving. If full per-card cross-product ordering is required later, propose a separate ordered carousel-card metaobject source, but it weakens the collection-as-source constraint and requires explicit approval.

**Open implementation check:** confirm this exact metafield/metaobject setup and Liquid access are supported by the installed theme and current Shopify configuration; adapt to built-in theme conventions where possible. Do not assume files or namespace names exist.

## 7. Proposed build stages for local Copilot — no execution until owner approves plan
### Stage A — inspect and inventory (read-only)
- Check repository branch/worktree, current homepage template (`templates/index.json` or theme equivalent), associated section files, reusable sliders, global CSS/JS, cart/navigation styles and theme settings.
- Identify existing first horizontal spice-jar section and how it is configured, without removing or altering it yet.
- Record how `collection` settings, product cards, metafields, accessibility helpers, and image resizing are already handled.
- Produce a brief inventory of relevant files and dependencies, then report deviations from this plan for approval.

### Stage B — build in a copy / development branch
- Implement a self-contained carousel section, preserving existing homepage section for rollback.
- Section setting: collection selector; optional headline/subtitle, rotation enabled/disabled, interval, desktop/mobile presentation bounds.
- Loop through collection products and their card references (or fallback image). Respect unpublished/unavailable products and missing images. Every card should have a unique stable ID and an accessible name.
- Use native Shopify responsive image filters (`image_url`, `image_tag` or theme equivalents), appropriate `sizes`, `srcset`, width/height, and lazy-load non-priority slides. Avoid loading all seven full-resolution images as initial-viewport critical resources.
- Use CSS perspective and `transform: translate3d(...) rotateY(...) scale(...)` for understated depth, with transforms on **card containers** (not modifying asset pixels). Ensure no label text becomes unreadable in neighboring cards.
- Use small scoped JS for index changes and motion; ensure it tears down on Shopify theme editor section reload. Do not bring in a paid app or heavy library without review.

### Stage C — behavior and accessibility
- **5 seconds** initial suggested auto-rotation interval; merchant-configurable in section settings.
- Pause while hovered, keyboard-focused, touched/dragged, or when the page is hidden. After intentional user interaction, stop auto-advancing for the current visit/session to prevent unexpected movement.
- Honor `prefers-reduced-motion: reduce`: no automatic slide changes and minimize transforms/transition animation.
- Provide functional pagination dots (`button`s) with accessible labels and active state. No navigation arrows.
- Enable swipe/drag on mobile and pointer/keyboard access on desktop. Keep card links usable; avoid interpreting a swipe as a click.
- Ensure all card links remain keyboard reachable in a logical order and visually focused; hidden/offscreen slides must not create confusing focus traps.
- Avoid announcing every auto-rotation to screen readers (use deliberate, restrained live announcements only on user-initiated moves).
- Ensure content and carousel do not cause horizontal page overflow or significant layout shifts.

### Stage D — merchant configuration and publishing
- Create the collection, metaobject definition and product metafield using Shopify Admin or approved configuration, following current permission policies.
- Assign 3 spice products and the storage-label product to the collection; attach slide records. Map each image to the approved image file after checking names against actual exported assets.
- Add the new section to a **duplicate theme** or development preview only; keep existing hero available for rollback.
- Preview desktop/tablet/mobile and test all seven links and auto-rotation behavior. Owner reviews preview before publication.
- Publish only after a separate explicit owner approval and backup/rollback verification.

## 8. Illustrative Liquid pseudocode (not copy/paste-ready)
```liquid
{% assign featured_collection = section.settings.collection %}
{% for product in featured_collection.products %}
  {% assign cards = product.metafields.custom.carousel_cards.value %}
  {% if cards != blank %}
    {% for card in cards %}
      {%- comment -%} card image/title/alt from metaobject; href = product.url {%- endcomment -%}
    {% endfor %}
  {% else %}
    {%- comment -%} fallback to product.featured_image/product.title {%- endcomment -%}
  {% endif %}
{% endfor %}
```
**Important:** Exact Liquid expression shapes, sections schema and metafield `.value` behavior must be checked in the real theme/Shopify environment. This is architectural guidance, not deployment code.

## 9. Acceptance tests (must pass in preview)
- Correct seven initial titles and images; correct **four** unique product destinations. All four storage cards link to the single storage product.
- Publishing a new eligible product with a product featured image makes it appear without changing homepage code. Removing a product from the chosen collection removes its slides.
- Adding multiple slide records to a product adds cards to the carousel through Shopify configuration; deleting records removes them.
- All label artwork in production images comes from the approved sources; no AI-made QR, invented font treatment, shifted outline, or doubled sticker edges. Ensure QR-free samples remain QR-free.
- Desktop at common widths; mobile at narrow widths; carousel still usable with JS disabled if practical (fallback static/horizontal scroll).
- Pause-on-hover/focus/drag, reduced motion, screen-reader semantics, keyboard and touch behavior.
- No directional arrows or CTA buttons; card itself navigates. Dot count equals actual slide count, including fallback cards.
- Performance baseline before/after: LCP, CLS, image payload, script size and interaction latency; record actual results rather than assuming success.
- No regression to nav, product selection, checkout, QR flows, app links, or pre-existing page sections.

## 10. Risks, compatibility, and rollback
- **Unknown theme code:** this plan is provisional until the local repository is inspected. Prefer extending existing section styles and avoiding duplicated animation libraries.
- **Card count growth:** transform-based 3D layouts can become expensive and cluttered. Limit visible/animated neighbors while retaining accessible product discovery.
- **Autoplay usability:** honor user interaction and reduced-motion; avoid carousels that distract from purchasing.
- **Long-lived label compatibility:** do not alter label-generation code, printed QR URLs, mobile-app routes, or physical dimensions.
- **Visual fidelity:** prior mockups occasionally introduced decorative/icons/borders not in source PDFs; never use those mockup interiors as final product imagery.
- **Rollback:** publish from a duplicated theme; retain original homepage section/config, document old theme ID/name locally, and restore the previous published theme if needed. No production claims without owner confirmation.

## 11. Local Copilot handoff prompt
> First inspect the existing custom Shopify theme `PlaceWell - Storage Product review` in this local repository **read-only**. Find the homepage hero section, existing slider, collection and metafield patterns, and responsive CSS. Compare the repo to `PlaceWell_Shopify_Carousel_Copilot_Plan.md`. Report the files you would change, any conflicts, and a small staged plan. **Do not edit files, commit, deploy, or modify Shopify configuration until I explicitly approve your concrete plan.** Preserve all QR URLs, physical-label semantics, local-first and no-account app behavior. Never request or print secrets or user/customer data.

## 12. Decision gate
**Approved:** visual design, title/subtitle, card labels, seven-card destinations concept, no arrows, auto-rotate design goal, curved perspective.  
**Not yet approved:** exact technical design, theme file changes, Shopify admin changes, deployment, or performance/release signoff.  
**Next owner action:** run the read-only Copilot repository assessment, review its findings, then approve or revise the concrete implementation plan before edits.
