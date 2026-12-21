# PlaceWell decorative labels
Current implementation and rollout plan • Updated December 20, 2026

## Decision
Offer four background choices: the existing no-background style plus Ivory Marble (Carrara artwork), Emerald and Blush. Retain the existing style as the default. Prepare options for the existing storage and three spice formats rather than starting with a storage-only pilot.

The December 19 decision retains all five existing customer fonts and adds all nine new fonts: 14 approved styles. Josefin Sans remains the default. Background and font are independent customer choices; suggested pairings are not fixed bundles. Preserve the familiar name-entry process.

The original Shopify-first sequence has progressed to a draft storefront and local portal/PDF integration. Development does not establish production approval. Before accepting paid decorative-label orders, obtain merchant review, verify an approved fulfillment path, complete physical print acceptance and explicitly approve deployment/publication. Keep the current decorative checkout guards until those requirements are met.

The 12 background-only review templates have been generated beside the original SKU PDFs under `PlaceWell/Label Templates`; source supplier PDFs are unchanged. Shopify review changes are uploaded to an unpublished theme. Portal/PDF design integration exists locally but is not deployed. Physical print approval remains pending.

Decorative filenames use permanent IDs, not display names: `<vendor-sku>_<background-id>_Background_v<artwork-version>.pdf`, for example `SL522-XW_A_Background_v1.pdf`. A = Ivory Marble (Carrara artwork), B = Emerald and C = Blush. The human-readable mapping is in `Label Templates/readme.txt`; automation uses the review JSON manifest's `backgrounds` mapping and per-template records. Never reuse retired IDs. Renaming a display name does not change its ID or filename; revised artwork receives a new version. Official supplier filenames remain unchanged.

The concrete proofing plan is [Label Templates / Decorative Template Review / Proof-Plan.md](../../../Label%20Templates/Decorative%20Template%20Review/Proof-Plan.md). Four historical lettered SKU review PDFs were generated locally on December 18 under `Label Templates/Decorative Template Review/Lettered Proofs`. Four newer production-renderer integration review PDFs exist under `Generated Labels/Decorative Integration Review`, with White, Ivory Marble, Emerald and Blush pages. These are review artifacts, not physical print approval or evidence of a deployed generator.

## Current status - December 20

| Area | Current state | Remaining gate |
|---|---|---|
| Fonts and palette | All 14 fonts approved; Emerald uses Warm Cream only | Physical readability and print acceptance |
| Shopify | Connected dropdowns and sample previews uploaded to unpublished theme `169328640086` | Merchant review and explicit publication approval |
| Portal/PDF generator | Local design import, validation, preview and rendering implemented | Coordinated backend deployment and deployed verification |
| Review PDFs | Four local integration PDFs plus four approved mixed-design showcase PDFs generated | Actual-size plain-paper and PET checks |
| Paid decorative orders | New backgrounds and N01-N09 remain checkout-gated | Approved fulfillment, print acceptance and deliberate guard removal |

The recorded Shopify review URL is
https://shopplacewell.com/?preview_theme_id=169328640086.
Deployment notes identify live theme `168568127574`; this plan update did not
independently query or change remote theme status. Local source
`enable_design_options` defaults remain off; the review theme enables them.

On December 20, all 12 current Shopify design-option tests and all seven PDF
design-integration tests passed locally. The PDF tests exercise all 14 fonts on
all four backgrounds across four SKUs (224 preview combinations), production/
preview comparison, blank treatment and invalid-design rejection. This is
digital validation, not physical registration or exact browser-to-print parity.

## Selected designs

### December 19-20 personalization review

- Connected custom dropdowns place thumbnails, font names and color
  swatches inside their controls, with no visible radio buttons or detached
  samples. Font names render in their own styles at larger optical sizes.
  This revised layout is uploaded to unpublished Shopify theme `169328640086`
  for merchant review. No theme has been published.
- Customer-facing name for Carrara: **Ivory Marble**. The permanent
  background ID remains **A**; supplier files and artwork filenames do not change.
- **Approved revised Emerald palette: Warm Cream only, `#FFF0CE`.** This replaces
  the earlier visually accepted Sage/Clay/Amber rule in the Shopify review theme.
  Warm Cream passed the previous digital safe-area and proof-lettering screens;
  physical print approval remains required. Other backgrounds retain their six
  existing font colors. Do not silently replace a saved incompatible color.
  For readability, the background-free names table displays cream designs in
  Ink with an explanatory note; the design preview uses the actual Warm Cream.
- **Approved decorative blank treatment:** writable blank labels receive the
  selected decorative background too, including Emerald. Preserve their sheet
  positions and existing no-background behavior. This approval does not establish
  physical print alignment or ordinary-pen readability on dark backgrounds.

| Background ID | Customer-facing name | Allowed text colors | Suggested starting font |
|---|---|---|---|
| `existing` | White / No background | Original six colors | Josefin Sans |
| `A` | Ivory Marble | Original six colors | N01 Elegant Serif |
| `B` | Emerald | Warm Cream `#FFF0CE` only | N02 Graceful Italic |
| `C` | Blush | Original six colors | N05 Parisian Script |

The original six colors are Ink `#1C1B19`, Navy `#244A73`, Forest `#2E5D3F`,
Sage `#667C52`, Clay `#A45A44` and Amber `#AD6518`. Warm Cream is not offered on
White, Ivory Marble or Blush. Earlier study colors `#332521` and `#722A41`
are not current selectable text colors. Any of the 14 fonts can be selected
independently; the starting pairings above are not enforced bundles.

Include all four backgrounds in review. The previous portrait study illustrates
orientation only; use each existing SKU template for dimensions. Decorative
frames are part of the versioned background PDFs: Ivory Marble has a simulated
gold single frame, Emerald a simulated gold double frame with rules, and Blush
has no frame. The runtime must not add another frame to decorative artwork.
Round labels remain free of borders, rings and decorative rules on every
background because printer/die-cut registration drift makes circular borders
appear misaligned.

## Font inventory
**Approval update - December 19, 2026:** Keep all five existing fonts, including
Modern Sans, and add all nine new fonts below: 14 styles total. Josefin Sans
remains the default. The approved customer-name / permanent-ID / exact-file
mapping is `Label Templates/Decorative Template Review/Font Selection/Font-Name-Mapping-v1.json`;
`Font-Mapping-readme.txt` beside it provides the human-readable table and
integration rules. Preserve existing IDs and use N01-N09 for the nine additions.
These font IDs are independent of background IDs A/B/C and historical study
codes such as B04. Use permanent font IDs, not old study row numbers, for saved
orders and new proofs. Font selection is approved and local integration tests
pass; deployed behavior, exact browser/print typography and physical alignment
remain separate validation tasks.

| Permanent ID | Customer-facing name | Exact family/style mapping |
|---|---|---|
| `josefin-sans-ultralight` | Josefin Sans | Josefin Sans Regular |
| `mono-spec` | Mono Spec | DM Mono Regular |
| `editorial-serif` | Editorial Serif | Cormorant Garamond Regular |
| `modern-sans` | Modern Sans | Existing `Jost-Medium.ttf` asset |
| `classic-script` | Classic Script | PlaceWell Classic Script Medium Italic |
| `N01` | Elegant Serif | Bodoni Moda Regular |
| `N02` | Graceful Italic | Cormorant Garamond Italic |
| `N03` | Formal Script | Great Vibes |
| `N04` | Refined Serif | Prata |
| `N05` | Parisian Script | Parisienne |
| `N06` | Heritage Capitals | Cinzel, weight 400 |
| `N07` | Playful Script | Dancing Script, weight 400 |
| `N08` | Delicate Script | Allura |
| `N09` | Signature Script | Sacramento |

All nine additions use the SIL Open Font License 1.1. Keep copyright and license
notices with distributed font files. Pin weight 400 for Cinzel and Dancing Script.
The runtime packages static instances as `pw-font-n01-v1.ttf` through
`pw-font-n09-v1.ttf`; source and packaged hashes are recorded in
`PlaceWellPdfGenerator/placewell_generator/design_assets/manifest-v1.json`.
Modern Sans retains its exact existing asset even though its embedded PostScript
name is Jost-Regular. Do not substitute based on a family name or filename.

Existing per-SKU typography is retained. New fonts use zero added tracking,
HarfBuzz shaping, visible-glyph bounds and shared fitting; namespaced font
registration prevents distinct files with the same PostScript name from being
aliased. Style-default casing is uppercase for Josefin Sans, Mono Spec and
Heritage Capitals, and titlecase for the other styles; preserve-case mode retains
print-ready names, including acronyms.

Shopify theme assets already contain the nine new fonts and their licenses,
registered through the approved font-face snippet. Operator static assets
contain matching fonts. Check actual loading, missing glyphs, fit and mobile
readability before launch; a fallback font must not count as successful rendering.

## Background files and geometry
All sizes are width × height in inches. The available source artwork is A, B and C without lettering under `Backgrounds/Original` and `Backgrounds/Textures`. The previously described sized PNG exports are not present in the current kit; the generated PDFs use the unframed portrait textures and original SKU die paths directly.

| Folder | Finished size | PNG pixels | Notes |
|---|---|---|---|
| Original | Unframed | 690 × 552 | Original extracted landscape swatches |
| Textures | Unframed | 552 × 690 | Same pixels rotated clockwise for portrait |

The background PDFs are trim-clipped review artwork with separately drawn vector
frames on non-round labels only; physical production approval is pending. Local
PDF generation embeds these exact, hash-verified PDFs as clipped PDF forms rather
than recreating or rasterizing them. Label dimensions must match the asset;
stretching to a different size fails explicitly. Shopify uses SKU-specific PNG
tiles derived from the review artwork for screen previews.

| Production SKU | Width × height | Labels per Letter sheet |
|---|---|---:|
| `round-1.5` | 1.5 × 1.5 in | 30 |
| `rect-portrait` | 1.25 × 2.125 in | 20 |
| `square-1.75` | 1.75 × 1.75 in | 20 |
| `sl522-template` | 4 × 5 in, portrait | 4 |

The portrait texture supplies 138 native ppi at 4 × 5; resampling adds no source
detail. Check texture sharpness on paper and PET and obtain higher-resolution art
if needed. Smaller shapes use center crops. Any approved crop/artwork change
requires a new asset version, while historical versions remain available for
reprints. Never add a border to round labels.

## Phase 1: Template and font proofing - assets ready, physical checks pending
1. Reuse the existing templates under `PlaceWell/Label Templates` for each SKU. Confirm the correct files, actual page dimensions, cut paths, pitch, gutters, margins, orientation and bleed against the physical sheets. Obtain supplier clarification only where information is missing. Never infer positions from a sample board.
2. The 12 separately named and versioned A/B/C background templates are generated. Keep the original no-background templates unchanged and retain existing review assets unless a versioned revision is approved. Background template identity and font selection remain distinct; do not create a separate production template for every font unless the existing file format requires it.
3. Prepare one full-sheet proof per new background per format, 12 initial sheets, and compare with the existing no-background output. Preserve page boxes, label count and positions. Put texture beneath existing art, keep type as vector text, and exclude nonprinting guides from output. Use template-defined bleed where allowed. For round labels extend the unmasked texture into any bleed. Keep frame and text within safe areas.
4. The 14-font selection is approved. Continue actual-size checks across backgrounds with short, long, mixed-case and accented names, including Holiday Decor, Gift Wrap and Oregano where appropriate. Check contrast, fine strokes, italic overhang and missing glyphs; approval of the font list is not approval of every physical combination.
5. Review overlays at full size. Check first, central and last positions, frame symmetry, clipping, gutters, line breaks and blank labels. Preserve the existing storage pack's three blanks and apply the selected decorative background to them, as approved. Maintain the single order-level QR and legacy URLs.
6. Print at actual size on plain paper first. Compare with stock, then test on PET using the Xerox C320. Check registration, edge coverage, toner adhesion and visibility on a jar or bin. Record results and approve each format separately. This plan does not establish physical validation.
7. Use approved PDF artwork for Shopify examples and photographs. Composite it deterministically onto blank containers, verify scale and alignment and use genuine app screenshots only.

## Phase 2: Shopify - draft implemented, review and launch pending
- Current review theme `169328640086` has four background choices, all 14 fonts and connected thumbnail/font/swatch dropdowns with keyboard support. Keep existing products, the no-background default and existing personalization behavior intact.
- Browser design previews show at most two populated samples: the shortest name and the name with highest estimated screen utilization, deduplicated when identical. They are watermarked "PREVIEW - NOT FOR PRINT", omit blank slots and do not call the legacy PDF preview API. Screen fitting is an estimate, not production print validation.
- The names table remains background-free. Emerald lettering appears in Ink there with an explanatory note; the actual preview uses Warm Cream. December 20 editor-only font sizes are 18px for sans/capitals, 22px for serif/italic and 26px for scripts, with 48px field heights; these do not change printed typography.
- Preserve exact saved choices. An explicit background change announces a required color replacement; restoring an incompatible saved palette fails rather than silently changing it.
- Carry stable background/style IDs, a design version and font identity alongside the existing personalization through cart and order data. Check cart editing, restored selections, quantities and standard no-background orders. Retain backward compatibility with orders without new decorative fields.
- Reopen a test order and manually produce its print file from the approved template and font. Compare names, background, font, color, line breaks, geometry and blank-label treatment with the approved customer-facing result. Confirm the manual route can fulfill all offered options before taking paid orders while portal support is pending.
- Local portal/PDF integration is now implemented; it does not enable the draft checkout or replace the deployed endpoint. New backgrounds and N01-N09 remain blocked from paid ordering. Complete merchant review, deployed fulfillment verification and physical print acceptance before explicitly removing guards and publishing.
- Keep the companion app optional, local-first and account-free. No companion-app release is needed for this rollout.

## Phase 3: PlaceWell UI portal and PDF generator - local integration, not deployed
- Shopify import, editable production review and `/api/shopify/label-preview` preserve and validate `backgroundId`, `backgroundVersion: 1`, `fontMappingVersion: 1`, `fontKey` and `colorHex`. Generated orders/jobs persist the corresponding snake-case design fields for reprints; configurations without new fields retain existing behavior.
- All four SKUs support all 14 styles locally. Decorative backgrounds are Plain/Standard only; decorative QR layouts are not enabled. Physical labels remain QR-free for this rollout, with the existing single order-level QR and legacy URLs preserved.
- New fonts/designs preflight the actual production renderer before QR allocation or job registration. Unsupported IDs, versions, palettes, missing glyphs, damaged assets and fit failures surface explicitly rather than becoming white labels or fallback-font output.
- Production PDFs and generator sample previews share font fitting, artwork clearance, cell geometry and composition. Decorative blanks retain their selected background and sheet positions with no extra frame or writable lines; existing white blank treatment is unchanged.
- Deploy the generator package, versioned `design_assets`, fonts, operator static font assets and both dependency manifests together. The declared PDF dependencies include `pdfrw==0.4` and `uharfbuzz==0.51.0`. Obtain deployment approval and verify actual deployed import, preview, rendering and reprints before enabling paid designs.
- Compare printed output against approved physical proofs before replacing any interim printing route. Digital generator/preview comparison does not certify screen-to-print typography, texture quality, pen readability or registration.

## Next work and approval boundaries
1. The owner approved mixed-background sheets, not one page per background. Four PDFs are generated under `Generated Labels/Mixed_Design_Showcase_2026-12-20`: 28 named examples per SKU, totaling one Round page, two Tall pages, two Square pages and seven Storage pages (12 Letter sheets). Each font appears twice on different backgrounds; each background has seven examples, with all six original colors represented on White/Ivory Marble/Blush and Warm Cream only on Emerald. The separate CSV reference key identifies all 112 labels; unused spice-sheet positions are unprinted.
2. Review the selected samples digitally, then print Actual Size / 100% on plain paper and PET. Record alignment, texture sharpness, contrast, toner adhesion and writable-blank usability separately for each SKU.
3. Complete Shopify merchant review and approve coordinated backend deployment. Verify deployed design fulfillment before deliberately enabling decorative checkout and publishing.

The mixed showcase uses Oregano, Paprika, Turmeric, Basil, Cumin, Cayenne Pepper,
Cinnamon and Chili Flakes for the spice SKUs. Storage uses Holiday Decor,
Gift Wrap, Party Supplies, Building Blocks, Stuffed Animals, Camping Gear,
Sports Gear, Outdoor Toys, Power Tools, Hardware and Cords & Cables.
The first eight storage names and all spice names were verified in live store
photos; the owner added the last three garage names. Every selected name appears,
with curated repeats rather than every name on every font/background/color.
The generated PDFs preserve production label dimensions, cell positions, font
files and background artwork. All 112 label areas were checked against their
production-renderer samples, with font/color/fit/coverage and page counts verified.
No QR identities, orders, backend deployment or storefront publication were made.

The selectable matrix contains 266 font/background/color combinations per SKU:
14 fonts × (six colors on each of three backgrounds + one on Emerald).
A curated showcase can cover every font, background and allowed color without
covering every pairing; do not describe it as exhaustive validation.

## Post-launch review
Review after two weeks. Compare product views, adds to cart, paid orders, reprints and manual minutes per pack against the existing no-background style. Separate private trials. If traffic is sparse, continue testing before ranking designs. Use the results to refine backgrounds and fonts; storage-only gating and delayed independent font choice are no longer the proposed rollout.

## References
- Approved fonts: `Label Templates/Decorative Template Review/Font Selection/Font-Name-Mapping-v1.json`.
- Runtime asset manifest: `PlaceWellPdfGenerator/placewell_generator/design_assets/manifest-v1.json`; validation: `placewell_generator/designs.py`.
- Implementation and deployment boundaries: `PlaceWellPdfGenerator/README.md`, `PlaceWellUI/README.md`, and `Shopify/placewell-shopify-theme/PLACEWELL_DEPLOYMENT_NOTES.md`.
- [Google Fonts sources](https://github.com/google/fonts/tree/main/ofl) and [OFL FAQ](https://openfontlicense.org/ofl-faq/)
- [Shopify custom fonts](https://shopify.dev/docs/storefronts/themes/architecture/settings/fonts)
