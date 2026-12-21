# PlaceWell - Canonical Product and Technical Context

Last updated: 2026-12-09

This refresh was checked against local source code. The December 8 scoped
font-fitting rollout was verified against running services, 110 runtime file
hashes, 40 public previews, and 120 production-rendered sampler label areas.
December 8 mobile testing and Android release are owner-reported; store
consoles and the latest binary IDs were not independently rechecked.
December 9 Shopify CLI/public-page checks confirmed live theme `168568127574`
and public Storage availability. Customer-centric changes are in unpublished
review theme `168880767062`; the companion portal ID correction is local only.

## Purpose and authority

This is the single canonical orientation document for PlaceWell. It is written
for team members and AI assistants that need to understand the product,
business direction, implemented system, current release state, and roadmap
before recommending work.

Project `README.md` files are short entry points for setup and links. Detailed
cross-project documentation belongs in `C:\PlaceWell\Docs`. Repository-local
agent guides and implementation notes may remain beside code when they are
specific to that repository.

When documents conflict:

1. Current source code and production configuration define implemented
   behavior.
2. Live stores and their owner consoles define actual release status.
3. The latest version-specific release collateral and validation checklist
   define the most recent documented release process.
4. `Docs\roadmap\ROADMAP.md` defines agreed priorities, subject to its update
   date and explicit owner changes.
5. Feature specifications define detailed behavior within their scope.
6. This file provides the broad, current synthesis.

## Product

PlaceWell combines premium physical labels without individual printed QR codes
with an optional local-first mobile organization system. A customer places a
label on a spice jar, pantry container, storage bin, drawer, basket, or similar
object. The customer scans the separate Order QR supplied with the order to
import its digital records, then uses Home or Search to retrieve them. The app
stores information that cannot fit on the physical label.

Core value:

- Premium physical labels remain useful and attractive without the app.
- One Order QR connects the purchased labels to their digital records.
- Everyday retrieval uses Home/Search, not scanning QR-free labels or recognizing
  their printed text.
- Users can quickly remember what something is, where it belongs, and what is
  stored inside.
- No account is required for the current product.
- Personal inventory data stays on the user's device.

The commercial focus is design-forward spice, pantry, and home-storage labels
sold through the existing BeNiralu business. Etsy remains an established
channel. Shopify spice product templates use `plain`. December 9 verification confirms the
Storage product is publicly accessible; earlier November draft notes are
historical. Live theme `168568127574` is unchanged by the new customer-centric
review in unpublished theme `168880767062`. Longer-term opportunities include
broader label categories, gifting kits, and B2B homebuilder or realtor programs.

## Current stage

- The current mobile source marketing version is `1.2.1`.
- On December 8 the owner reported testing the updated app on Android and iOS,
  releasing Android on Play Store, and completing the App Store submission
  walkthrough. Apple review/approval/publication status remains unverified.
- The previous store verification recorded Apple version 1.2.0, released on
  2026-09-18; this refresh did not recheck the live listing.
- The Google Play listing is public, but its public page does not expose the
  exact production version. Check Play Console before claiming the current
  Android production version.
- Version 1.2.0 was physically sanity-tested on iOS and Android before release.
- Version 1.2.0 adds empty-home scan guidance and a recurring three-step Order
  QR bulk-import walkthrough.
- The latest source validation passed 32 Jest suites and 482 tests.
- The 1.1.0 line introduced the remote stock-artwork system and related
  reliability improvements.
- The connected QR-free pipeline defaults to `label_mode: plain`. Internal
  operator/compiler QR layouts and legacy individual scan routes remain supported;
  QR is not a customer-facing product-mode choice.
- Source now imports writable blanks as editable `Blank1` through `BlankN`
  records (app change dated 2026-11-12). This is newer than the September
  release; inclusion in an installed store binary has not been verified.
- Shopify production supports one configured line item per order with explicit
  operator confirmation, exact physical positions, and a 498-physical-label cap.
  Spice quantities are physical sheets; version-6 storage quantities are
  twelve-label packs. Multi-line production and automatic retry/reprint remain
  unavailable.
- The editable Shopify form was deployed December 9 at 01:30 UTC, with Location/
  Zone controls before final generation. A later local correction separates the
  visible Shopify reference from its internal ID, prevents repeated prefixes,
  and preserves historical IDs/duplicate guards. All 84 UI tests passed; the ID
  correction has not been deployed.
- The current homepage uses a curated Shopify collection and product
  `custom.carousel_cards` references, with QR-free imagery and existing
  Pause/Play/interaction/reduced-motion safeguards. December 9's unpublished
  customer-centric review adds printed-label messaging, persistent Spice/
  Storage paths, a concrete optional-app example, and purchase reassurance.
  All 76 storefront tests and real browser preview checks passed. Proposed
  merchant descriptions remain staged, not applied; publication, policy/
  included-item confirmation, and released-app demonstration remain pending.
- The coordinated UI/PDF/QR package was deployed and verified on Linode on
  November 30. Current typography, color-matched frames, and 30/20-name spice
  presets are server-side; Shopify homepage publication remains separate.
  Health, 113 deployed file hashes, 20 public font/mode previews, and production
  rendering for all four SKUs passed. See `deployment/UI_Deployment.md`.
- The December 8 approved follow-up deployed shared visible horizontal glyph
  fitting/centering for all five fonts and four label formats. All 40 public
  previews and 120 revised sampler label areas match live rendering; only
  the UI service was restarted. Existing PDFs and mobile binaries are unchanged.
- Current customer-order/production Firestore volume was not re-verified for
  this update and must not be inferred from older status notes.

The version-specific 1.2.0 release packet is under
`Docs\release\store-listing\v1.2.0\`. Older release and roadmap files retain
historical 1.0/1.1 status and must be interpreted according to their update
dates.

## Ecosystem

| Repository | Role |
|---|---|
| `PlaceWellApp` | React Native/Expo customer app for scan, setup, recall, search, bulk import, photos, and freshness tracking |
| `PlaceWellQRService` | FastAPI trust and metadata service for allocation, signed scan URLs, lookup, redirects, and order retrieval |
| `PlaceWellUI` | Internal FastAPI operator interface for composing label orders and selecting templates |
| `PlaceWellPdfGenerator` | Python library that renders printable label sheets and order manifests |
| `PlaceWellAdmin` | Local control plane for shared category, template, and style configuration |
| `PlaceWell-StockImageMasters` | Prepared stock-artwork sources and deterministic release packaging |
| `Shopify\placewell-shopify-theme` | Direct-storefront theme and release tooling |

Central documentation is in the separate `PlaceWellDocs` repository mounted at
`C:\PlaceWell\Docs`.

## End-to-end order flow

1. An operator creates an order in PlaceWellUI or reviews one supported Shopify
   configuration and explicitly confirms production.
2. The UI resolves category defaults, SKU selection, printed names, and stock
   `image_key` values.
3. After applicable render preflight, PlaceWellQRService allocates globally
   unique six-character IDs for named labels, included writable blanks, and one
   Order QR, storing issued label/order metadata in Firestore even for Plain.
4. The service returns signed QR URLs.
5. PlaceWellPdfGenerator creates QR-free Plain labels and an order manifest
   carrying the functional Order QR outside the paid physical-label positions.
6. The physical labels are printed and delivered.
7. The customer optionally scans the Order QR in PlaceWellApp, imports named
   labels and blanks, and subsequently retrieves saved records through Home/Search.

## Mobile application

### Stack

- Expo SDK 54
- React Native 0.81.5
- React 19.1
- React Navigation 7
- AsyncStorage for structured local data
- Expo FileSystem for durable app-owned user photos and stock-artwork cache
- Expo Camera and Image Picker for scanning and photos
- EAS Build and EAS Submit for store binaries

The 1.2.0 release baseline has 32 Jest suites and 443 passing tests.

### Main experiences

- Empty-home Scan-button guidance and camera permission flow
- In-app QR scanner
- New-label setup wizard
- Existing-label detail and recall
- Spice freshness, best-by, in-use-since, brand, notes, and refill history
- Home carousel, recently viewed labels, search, and room/zone filters
- Custom user photos
- Order QR bulk import with global and per-label room/zone choices
- Writable blanks imported with stable issued IDs and app-only `BlankN` names;
  no printed-name or stock-artwork identity is invented for a blank
- Recurring three-step Order QR bulk-import walkthrough
- Settings for rooms, zones, archived labels, scan sound, and app information

### Local data ownership

User-managed records are stored locally:

- Current label name
- User photo
- Contents and notes
- Room and zone
- Freshness dates and refill history
- App preferences

Firestore is not a cloud backup for this personal inventory. Reinstalling the
app, clearing app data, or moving to another device does not restore local
inventory in the current version.

Android may restore AsyncStorage through automatic system backup after a
reinstall. For a genuinely clean test installation, clear PlaceWell's app
storage from Android settings.

### Issued metadata

The following values originate from the printed-label/order pipeline:

- `id`
- `printedLabelName`
- `category`
- `labelSku`
- `imageKey`
- Default location, zone, placeholder, and freshness category

Once non-null issued metadata is saved locally, normal user edits do not
replace it. Older or incomplete local records can request missing values from
PlaceWellQRService.

Deleting a Firestore record does not delete a label already saved on the same
app installation. It does prevent reliable enrichment, new-device setup, and
Order QR retrieval until the server record is restored.

## QR identity, trust, and lookup

Issued signed URL (printed on the Order QR; individual URLs remain internal
for Plain labels and supported for legacy/QR-mode scans):

```text
https://placewell.app/s/{LABEL_ID}-{SIGNATURE}?n={optional-name}
```

- `LABEL_ID` is six characters from the visually unambiguous PlaceWell
  alphabet.
- `SIGNATURE` is a four-character uppercase HMAC-derived value.
- The signature lets the app reject malformed or counterfeit signed URLs
  offline.
- The optional name is a display hint, not authoritative inventory data.
- Secrets and signing keys must never appear in documentation or prompts.

Scan behavior:

1. Parse and validate the PlaceWell URL.
2. Verify the HMAC signature locally when the signed HTTPS URL is available.
3. Look for the label in local app storage.
4. If it exists locally, open Recall or Detail even if the server is
   unavailable.
5. If it is new, perform a best-effort metadata lookup and open Label Setup.
6. If the record is an Order QR, fetch its order and open Bulk Import.

PlaceWellQRService stores two Firestore collections:

- `qr_codes`: issued label identity, order association, printed metadata,
  status, and aggregate scan counters.
- `orders`: order-level counts, categories, templates, status, and metadata
  used by bulk import.

User-entered photos, contents, notes, rooms, zones, and freshness records are
not stored in these collections.

## Physical labels and retained QR geometry

The current customer product uses `plain`: no individual QR or QR separator is
printed. Plain maps to the internal `standard` print profile; `qr` maps to
`smart`. These layout names must not be confused with connectivity: connected
Plain orders still allocate all issued records and a functional Order QR.
The legacy standalone generator `standard` mode is not equivalent to connected
`plain`; new production callers must pass the explicit connected mode.

Current production templates:

| Template | Physical size | Labels per Letter sheet | Frame treatment |
|---|---:|---:|---|
| `round-1.5` | 1.5-inch diameter | 30 | No outer or inner circle |
| `rect-portrait` | 1.25 x 2.125 inches | 20 | Outer die-cut frame removed; inset inner frame retained |
| `square-1.75` | 1.75 x 1.75 inches | 20 | Outer die-cut frame removed; inset inner frame retained |
| `sl522-template` (Storage) | 4 x 5 inches | 4 | Canonical generator-owned geometry/profiles |

The storage Shopify pack contains twelve labels across three physical sheets;
it is documented as a draft product. Round Plain writable blanks are completely
unprinted as of the 2026-11-25 generator change. Rectangle/Square Plain blanks
retain their writing treatment. Blank records still occupy physical positions
and remain importable through the Order QR.

Frames on the die-cut boundary were removed because normal printer and die-cut
registration drift caused them to straddle the physical edge or make otherwise
acceptable alignment look off-center.

The retained individual QR-mode geometry (not printed on current Plain labels) is:

- 0.5 x 0.5 inch overall, including the quiet zone
- Two quiet-zone modules per side
- Error-correction level M
- Vector artwork using explicit CMYK 0/0/0/100 (K-only) dark modules
- The same physical size across all three label SKUs

The 35-character signed sample URL used for historical QR-size testing (without an
optional name query) produces a version-3, 29 x 29 QR matrix. At 0.5 inch,
including the quiet zone, a module is approximately 0.385 mm. Longer optional
name queries can require a larger matrix. Experiments are testing smaller
printed QRs with the same sample URL are historical QR-mode research, not the
current QR-free product direction. The manifest Order QR uses separate geometry.

## Stock artwork

The stock-artwork system, introduced in the 1.1.0 line and retained in 1.2.0,
now includes remote artwork for 30 spices across three label SKUs, for 90
rendered assets (the initial release had 26 spices / 78 assets).

The previous owner-approved revision 2 was deployed and verified on Firebase and Linode:
Cardamom, Garam Masala, Fenugreek Seeds, and Saffron add twelve AI-assisted
images. The original 78 masters and exported entries are unchanged.
Release SHA-256:
`7dd668c1b323f0ff603fc708bae65611e099db4ae5a68f427b2f45ab4455bdd7`.
`release-catalog.json` now defines completeness explicitly rather than a fixed
image count. The four UI CSV mappings were deployed afterward and verified
across all three jar formats. Existing orders with
explicit null image keys are not automatically backfilled.

The owner has also approved QR-free Round, Square, Rectangle, Tote, and
Storage Box artwork. All 90 spice masters and their full-label-centered
geometry are now **deployed and verified as revision 3 on Firebase and Linode**:
`edd7d115512679e40bde0a6eeb28f9e32b5cd193eedb1c1fb14777d40d850c6c`.
The deployed package retains all 90 previous immutable WebPs alongside the 90
new objects. The app's five bundled sources, generated PNGs, geometry, and
provenance are updated locally too. Tote/Storage Box names retain their
measured angles and are centered on the whole QR-free patch. Bundled updates
require an app release; remote spice images travel with their matching
manifest geometry. Explicit deployment approval was obtained after local
preparation. All 180 Firebase objects and the Linode package passed verification,
as did all 90 deployed UI preview-handler combinations and the running
release-pinned portal. Both services are healthy; no app build or release was
performed. Older cached manifests can continue showing revision-2 artwork until
refresh, using their matching older geometry.

Supported SKUs:

- `round-1.5`
- `rect-portrait`
- `square-1.75`

`PlaceWellUI\data\spice.csv` is the catalog source for stable `image_key`
values. Keys match the renderer's spice identifiers one-to-one and are
resolved upstream from printed names. The app never guesses an image key from
an editable local name.

Artwork identity:

```text
imageKey | labelSku | quantity
```

The initial catalog uses the manifest's default quantity. Quantity-specific
artwork is a future expansion.

### Distribution and cache

- A static manifest and immutable, content-hashed WebP files are published
  byte-identically to Firebase Hosting and the Linode release store.
- The app downloads from the manifest's HTTPS base URL.
- The operator UI and QR service validate pinned releases from
  `/opt/placewell-stock/current`.
- Image content is accepted only after HTTP success, WebP MIME sanity, complete
  body download, and final SHA-256 verification against the manifest asset ID.
- Cache writes use a same-directory temporary file followed by atomic rename.
- Manifest ETag handling and last-known-good manifest storage support offline
  reuse.
- Downloads use bounded retries, four-transfer visible-first concurrency, and
  in-flight request deduplication.
- Cached stock images live in persistent app-owned storage and are excluded
  from native backups.

### Unified artwork precedence

Every visible app surface uses `LabelArtwork` and the same precedence:

1. Available user photo
2. Verified cached/downloaded stock artwork
3. Bundled category/SKU fallback artwork

Printed label text is rendered consistently over stock and bundled artwork.
Custom user photos use cover sizing and do not receive the stock label overlay.

Removing a user photo reveals stock artwork again. A missing manifest, offline
connection, failed download, corrupt cached bitmap, unavailable photo file, or
unknown `image_key` falls through safely without crashing or leaving a blank
screen.

## Production infrastructure

- Public domain: `placewell.app`
- Linode hosts PlaceWellQRService, the operator UI, and scan landing/redirect
  behavior behind Apache.
- Firestore stores issued QR and order metadata.
- Firebase Hosting serves the immutable stock-artwork package.
- EAS builds and signs iOS and Android applications.
- App Store Connect and Google Play distribute production builds.
- Universal Links and Android App Links connect HTTPS scans to the installed
  app.
- Shopify storefront source supports QR-free spice labels and draft storage
  packs; publication details must be read from dated rollout notes.

`placewell.app` is a permanent compatibility surface for issued labels and
released app binaries. A storefront launch must preserve:

- `/s/*` issued label and Order QR scan routes
- `/o/*` supported dedicated Order QR routes
- `/api/qr/lookup/*` app metadata lookups
- `/api/qr/order/*` app order retrieval
- `/.well-known/apple-app-site-association`
- `/.well-known/assetlinks.json`
- `/privacy`

Replacing only the root storefront is safe. Pointing the entire apex domain
directly to Shopify without path-aware routing would break existing labels,
bulk imports, released apps, and native link verification. The safest
architecture is Shopify on `www.placewell.app` with the apex preserving the
runtime routes and redirecting ordinary storefront traffic. If Shopify must
appear at the exact apex, use an edge router/reverse proxy. Narrow Apple's
association file to QR-owned paths before hosting ordinary storefront pages on
the same domain so product links do not attempt to open the app.

Production credentials are managed through environment files, EAS
environments, platform credential stores, and service-account configuration.
Never copy `.env` files, service-account JSON, certificates, API keys, HMAC
values, or store credentials into an AI context packet.

## Deterministic release testing

The QR-service fixture seeder provides reusable fixed-ID test data:

- The default `maestro` set supports automated smoke flows.
- The `mixed-stock` set creates `mixed_stock_test_kit` with 15 importable
  labels plus one Order QR.
- The mixed order contains five labels per SKU: three stock-art spices, one
  storage fallback, and one generic fallback.
- Reseeding atomically recreates the same IDs and signed URLs after Firestore
  test-data cleanup.

The reusable mixed QR pack is generated outside source control at:

```text
C:\PlaceWell\StockImageMixedTestPack-v2
```

Store reviewers receive deterministic setup and Order QR instructions.

## Reliability and offline principles

- Local labels must remain usable without a network connection.
- Network metadata enrichment is best-effort.
- Missing server records must not delete local labels.
- Missing artwork must resolve to a bundled fallback.
- User photos must be copied out of temporary picker storage before saving.
- Replacing or deleting photos must remove only app-owned files.
- Async operations use bounded retries rather than permanent failure ledgers.
- The app must never crash because a QR lookup, manifest, image, or cache write
  is unavailable.

## Closed decisions

Do not reopen these decisions without an explicit product reason:

- No individual printed QR on the current customer-facing labels; optional
  app connection through one Order QR, with Home/Search retrieval thereafter.
- Six-character IDs with short HMAC signatures.
- Local-first personal inventory with no required account in the current
  product.
- Firestore for issued label/order metadata.
- Server-owned `image_key`; the app does not infer artwork from editable text.
- Immutable, content-addressed WebP stock assets.
- Firebase Hosting for app artwork downloads and Linode for pinned internal
  release validation.
- One shared `LabelArtwork` component for all app image surfaces.
- User photo overrides stock artwork; removing it restores stock artwork.
- Retained QR rendering uses high-contrast vector K-only artwork; it does not
  imply that Plain labels carry individual QR codes.
- Existing `placewell.app` printed routes remain backward-compatible regardless
  of storefront hosting.
- Etsy/BeNiralu remains a sales channel; Shopify is the direct PlaceWell
  storefront, with draft/review work distinct from recorded live spice rollout.
- Firebase Analytics remains inactive until the planned Expo SDK upgrade and
  corresponding privacy declarations.

## Current priorities

Priorities remain subject to explicit owner approval. Current active themes
include:

1. Continue approved Shopify fulfillment and draft storage-product review
   without breaking apex-domain Order QR/API/deep-link compatibility routes.
2. Continue real-world QR-free label printing/alignment and Order QR import
   testing across supported styles/SKUs.
3. Keep release/store status and central documentation current.
4. Enable Firestore point-in-time recovery, scheduled backups, and delete
   protection before real customer allocations scale.
5. Complete product photography and commerce launch work.
6. Expand Maestro regression coverage and CI.
7. Plan deferred deep linking after installation.
8. Continue approved product exploration such as guided jar capture, quantity
   markers, and multi-photo labels.
9. Preserve the local-first default while evaluating optional household
   sharing/cloud synchronization.
10. Upgrade Expo before separately approving analytics activation.
11. Explore additional label categories and direct/B2B sales channels.

See `Docs\roadmap\ROADMAP.md` for the prioritized backlog. Do not silently
reorder roadmap items, and account for that document's update date when a newer
owner decision differs.

## Collaboration rules

- Follow feedback -> plan -> approval -> execution.
- Present one decision, question, or plan section at a time.
- Distinguish shipped behavior from proposals and roadmap ideas.
- Investigate existing implementations and documentation before designing a
  replacement.
- Preserve unrelated working-tree changes.
- Update central documentation with significant implementation or release
  changes.
- Never claim on-device behavior is complete without physical validation.
- Include the required Copilot co-author trailer in commits made by Copilot.

## Canonical document map

| Need | Document |
|---|---|
| Find documentation | `C:\PlaceWell\Docs\DOC_CATALOG.md` |
| Product/technical orientation | `C:\PlaceWell\Docs\context\PLACEWELL_CONTEXT.md` |
| Sanitized external-AI briefing | `C:\PlaceWell\Docs\AI\PLACEWELL_CHATGPT_CONTEXT.md` |
| AI upload/use instructions | `C:\PlaceWell\Docs\AI\README.md` |
| Architecture and data flow | `C:\PlaceWell\Docs\architecture\System_Overview.md` |
| Current roadmap | `C:\PlaceWell\Docs\roadmap\ROADMAP.md` |
| Release status | `C:\PlaceWell\Docs\release\Release_Validation_Checklist.md` |
| App setup | `C:\PlaceWell\Docs\setup\App_Setup.md` |
| Design system | `C:\PlaceWell\Docs\design\Design_System.md` |
| Stock-artwork contract | `C:\PlaceWell\Docs\roadmap\Stock_Image_Implementation_Plan.md` |
| Store collateral | `C:\PlaceWell\Docs\release\store-listing\` |
| Deployment and operations | `C:\PlaceWell\Docs\deployment\` |
| App-specific coding workflow | `C:\PlaceWell\PlaceWellApp\agents\workflow.md` |

## Source evidence for the QR-free refresh

Paths are relative to the PlaceWell workspace. These entry points establish
implemented behavior without inferring deployment from source.

| Behavior | Source |
|---|---|
| Plain customer templates, merchant-only mode | `Shopify/placewell-shopify-theme/templates/product.placewell-{labels,rectangle,square,catalog}.json`; `sections/placewell-label-product.liquid:798-805` |
| Current cart contracts: storage v6 packs, spice v7 sheets | `Shopify/placewell-shopify-theme/assets/pw-label-configurator.js:198-236` |
| Connected modes map to retained print profiles | `PlaceWellPdfGenerator/placewell_generator/production_registry.py:14-16` |
| Round Plain blank rendering | `PlaceWellPdfGenerator/placewell_generator/renderer/cell.py:68-73` |
| Separate Order QR and Plain setup/re-import instructions | `PlaceWellPdfGenerator/placewell_generator/renderer/header.py:374-453` |
| Allocation includes mode on issued items/orders | `PlaceWellQRService/app/allocate.py:84,273-303`; `app/order.py:242-248` |
| Confirmed single-line fulfillment, cap, preflight, duplicate guard | `PlaceWellUI/app/main.py:420-465,635-679` |
| Purchased-unit normalization | `PlaceWellUI/app/shopify_import.py:104-125` |
| Order QR routes into Bulk Import | `PlaceWellApp/src/screens/ScannerScreen.js:113-133` |
| Deterministic blank names and preservation on re-import | `PlaceWellApp/src/data/orderLabels.js:3-28`; `src/data/storage.js:448-472` |
| Recurring, non-persisted bulk-import tour | `PlaceWellApp/src/screens/BulkImportScreen.js:621-640` |

## Suggested AI briefing

For external AI tools, upload
`Docs\AI\PLACEWELL_CHATGPT_CONTEXT.md` and use
`Docs\AI\STARTER_PROMPT.txt`. Add the roadmap, system overview, design system,
or version-specific release packet only when the task needs that detail.

Never upload `.env` files, service-account JSON, certificates, API/HMAC values,
customer/order exports, financial records, or
`PlaceWellApp\PRE_BUILD_COMMANDS.txt`.
