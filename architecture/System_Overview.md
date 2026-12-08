# PlaceWell System Overview

Last source refresh: 2026-11-28. Deployment statements describe recorded rollouts,
not a fresh production check.

PlaceWell combines QR-free physical labels with optional local-first home organization. One Order QR imports the purchased labels into the app; Home/Search provides everyday retrieval. The QR service still registers stable identities for every named label and writable blank. Individual QR layouts and scan routes remain internal/legacy compatibility paths, not a customer purchase choice. The operator UI creates orders, the PDF generator renders production-ready sheets and the Order QR manifest, and the admin tool manages shared configuration.

## Ecosystem at a glance

| Project | Primary role | Key outputs / dependencies |
|---|---|---|
| **PlaceWellApp** | React Native + Expo mobile app for scan, setup, recall, search, and management | Scans PlaceWell QR labels, validates HMAC offline, optionally looks up metadata from PlaceWellQRService, stores user inventory locally |
| **PlaceWellQRService** | FastAPI service for QR allocation, lookup, and scan redirects | Allocates label IDs, stores QR records in Firestore, serves `/s/` scan URLs, returns label metadata to the app |
| **PlaceWellUI** | FastAPI operator portal for building print orders and compiling new SKU templates | Discovers production SKUs from PdfGenerator, orchestrates connected Plain/QR orders, and hosts the authenticated compiler dashboard |
| **PlaceWellPdfGenerator** | Python library and canonical SKU authority | Extracts official template geometry, validates versioned SKU JSON, computes render plans, and generates production/proof PDFs |
| **PlaceWellAdmin** | Local configuration manager across the ecosystem | Updates shared template/style/category config in sibling repos so App, UI, and PDF generation stay in sync |

## End-to-end production flow

```text
PlaceWellAdmin
  | updates shared templates, styles, categories
  v
PlaceWellUI
  | operator selects category, template, style, footer, and per-label overrides
  | calls POST /api/qr/allocate
  v
PlaceWellQRService
  | allocates LABELIDs and QR URLs
  | writes qr_codes + orders records
  v
Firestore
  | stores allocation records for lookup, redirect, and order import
  ^
  |
PlaceWellQRService returns QR URLs to PlaceWellUI
  |
  v
PlaceWellPdfGenerator
  | renders label sheet PDF + manifest PDF
  v
QR-free Plain labels + separate manifest Order QR
```

## Current Order QR import and retrieval flow

```text
QR-free labels applied to containers (app optional)
  |
Separate Order QR supplied with the order
  -> app scanner / native-camera link
  -> QRService order lookup
  -> Bulk Import: named labels + writable blanks (Blank1 ... BlankN)
  -> local records, user photos, rooms/zones, notes, spice freshness
  -> subsequent retrieval through Home / Search
```

The Order QR itself is never imported as an inventory label. Existing local
IDs are skipped on re-import, preserving edits and archived status. Re-import
on a fresh installation restores issued metadata, not personal data. There
is no printed-text recognition or scan-to-recall on a QR-free physical label.

## Retained individual QR scan flow

The following flow applies to legacy/QR-mode labels and internal issued URLs,
not to the current customer-facing Plain labels.

```text
Physical PlaceWell label
  |
  | QR encodes https://placewell.app/s/{LABELID}-{SIGNATURE}?n={name}
  v
Phone camera or in-app scanner
  |
  +--> Installed app path:
  |      PlaceWellApp opens via deep link / universal link / app link
  |      -> full HTTPS links validate HMAC offline
  |      -> custom-scheme fallback links were already resolved by the server
  |      -> optionally calls QRService lookup for metadata enrichment
  |      -> opens setup for new labels or recall/detail for existing labels
  |
  +--> Browser path:
         placewell.app/s/... hits PlaceWellQRService
         -> server redirects to PlaceWell deep link target
         -> if app is not installed, web landing/fallback can send user to store download flow
```

For component boundaries and sequence diagrams covering the major runtime and
production paths, see
[`Visual_Call_Flows.md`](Visual_Call_Flows.md).
If your Markdown viewer does not render Mermaid, open
[`Architecture_Diagrams.html`](Architecture_Diagrams.html) for static PNG
versions of every diagram.

For the current Linode/Firebase service inventory and the Firestore-versus-SQL
decision, see
[`Firebase_Linode_SQL_Decision.md`](Firebase_Linode_SQL_Decision.md).

## Project-to-project relationships

### 1. PlaceWellApp -> PlaceWellQRService -> Firestore
- The Order QR is the gateway into optional app setup for current Plain labels.
- It performs **offline HMAC verification first** so counterfeit or malformed labels can be rejected immediately.
- When online, it can call the QR service to fetch label metadata such as label name, category, and physical SKU.
- The QR service reads and writes allocation data in Firestore; the app itself remains local-first for user-managed inventory data in v1.
- The app does **not** connect directly to Firestore. User-entered contents,
  notes, rooms, zones, freshness data, and photos remain on the device.

### 2. PlaceWellUI -> PlaceWellPdfGenerator
- PlaceWellUI is the operator-facing order builder.
- Its production SKU choices, capacities, modes, enabled fonts, and colors are
  discovered from PdfGenerator rather than duplicated in UI configuration.
- The Operations Portal exposes separate Create Spice Labels and Create
  Storage Labels actions. Both use the shared production backend, while each
  route filters discovered SKUs by capability category and renders only
  workflow-relevant fields.
- Operator workflows default to Plain (`plain`) and also support QR (`qr`).
  Location, Zone, and Placeholder remain available and are submitted in both.
- Mode is independent of SKU identity. The forms adapt copies of generator
  Standard/Smart capabilities to Plain/QR; compiler API/JSON retains its
  existing internal profile names.
- It gathers category presets, per-label names, template selection, style options, footer options, and any blanks needed to fill a sheet.
- The spice preset defaults to 26 named labels for the 30-position round SKU
  and the first 16 CSV rows for each 20-position rectangle/square SKU. Each
  default adds four printable blanks; operator row edits remain allowed and
  sheet composition is recalculated from the edited customer-label count.
- One Order QR record is still allocated for the manifest and bulk-import flow,
  but it is metadata-only and never consumes or renders in a paid label slot.
- Both modes request allocation with the explicit selected mode. Canonical
  orders allocate every named and writable blank position plus one non-printing
  Order QR, but first pass a non-mutating PdfGenerator render preflight so text
  fit failures occur before Firestore allocation. Legacy spice blanks remain
  optional. Plain named labels have no printed QR or separator underline.
- The QR client requires a matching mode confirmation from the service. The
  matching UI, generator, and QR Service integration was deployed to Linode on
  2026-11-11; future releases must keep these components coordinated.
- PlaceWellApp Bulk Import shows freshness controls only when at least one
  imported spice label carries freshness metadata; storage-only orders never
  show or receive automatic best-by behavior.
- Storage Box and Generic Container fallback text uses artwork-derived
  rotation geometry so dynamic text follows each perspective label patch;
  spice fallback geometry is unchanged.
- That order dictionary is passed directly into PlaceWellPdfGenerator, which outputs two PDFs per order: a printable label sheet and a manifest.
- PdfGenerator renders both outputs to temporary sibling files and publishes
  the pair only after both documents complete; caught render/publication
  failures restore any prior pair.
- Shopify product pages call one public, route-scoped PlaceWellUI preview
  endpoint only when the customer clicks **Preview My Labels**. The endpoint
  parses the same versioned `_pw_configuration` used by the cart, validates all
  names through the production renderer, and returns a no-store JSON response
  containing a watermarked PNG plus an actual-size PDF. QR previews use an
  invalid production-shaped sample QR and never allocate QR identities or
  access Firestore; Plain previews contain no QR.
- Shopify review remains non-mutating, but one supported configured line item
  can now enter production through explicit Confirm & Generate PDFs approval.
  Production preserves names, casing, styles, positions, blank sheets, and mode.
  Version-5/7 spice quantities buy physical sheets; version-6 storage quantities
  buy twelve-label packs. Quantities must be whole multiples of configured
  units, avoiding double multiplication. The single batch caps physical labels
  at 498. A persistent job record blocks duplicate registration and retains the
  issued order before rendering; automatic retry/reprint and multi-line
  production are not enabled.
- The shared parser accepts versions 2 through 7 and
  `plain`/`qr`, defaults missing modes to Plain with a review warning, and maps
  explicit `standard` to `plain` and `smart` to `qr`. Mixed modes are rejected
  after normalization. Preview rendering maps back to internal layout names;
  reviewing or previewing never allocates identities.
- All four label product templates (three spice formats plus storage catalog)
  select Plain
  and emits explicit `plain`/`qr` values for previews and cart configurations.
  The mode is merchant-only. Compatible older saved modes retain their
  meaning; mismatched or unidentified cart layouts are blocked rather than
  silently converted. Rollout notes record publication of theme `167591018582`
  on 2026-11-12. Storage remains a draft product under separate unpublished
  review theme `167737229398`; later review-theme changes are not live.
  Physical/cart acceptance and product photography remain separate gates.
- Homepage source now replaces the fixed formats area with configurable
  `label_card` blocks in `placewell-approved-home`. Images, headings, captions,
  destinations, and order are merchant-managed; no per-SKU homepage layout is
  required. Native horizontal scrolling is progressively enhanced with arrows
  and configurable automatic rotation (five-second default), with Pause/Play,
  interaction/offscreen/hidden-tab/editor pauses, and reduced-motion support.
  Three cards show on desktop, two on tablet, and one with a mobile peek. Initial
  cards use real QR-free photos from `PlaceWell/Images`; image-picker selections
  take precedence, and new blocks do not default to another product's photo.
  This November 28
  change is local only: no upload or publication has occurred. Storage's initial
  card is informational until a published destination is configured.
- The authenticated SKU Template Compiler separately accepts one official
  SheetLabels PDF, keeps it in a short-lived single-process workspace, and
  calls only the public PdfGenerator compiler facade. PdfGenerator owns
  extraction, normalization, recommendation, coupled adjustments, validation,
  production proofs, metrics, and the downloadable change bundle.
- One recommendation/bundle contains both reviewed mode profiles over the same
  locked source geometry. Typography, frame, and name-zone controls apply to
  both profiles; QR and separator controls apply only to QR. The operator
  compiler defaults to Plain and labels the profiles Plain/QR throughout its
  controls, proofs, and bundle instructions. Internal API/JSON keys remain
  `standard`/`smart`, so existing SKU definitions need no migration. Finalization
  validates both profiles and returns the complete bundle before the browser
  explicitly deletes the temporary workspace.
- Reviewed canonical JSON is installed under
  `placewell_generator/skus/`; after restart, the UI discovers it without a
  per-SKU code or registry change.

### 3. PlaceWellAdmin across all projects
- PlaceWellAdmin is the control plane for shared configuration.
- Legacy template edits remain coordinated during migration; new physical SKU
  definitions are canonical PdfGenerator JSON discovered by the UI.
- Style edits update typography/color configuration used by rendered labels and operator choices.
- Category edits update operator dropdowns and mobile-app category behavior so newly generated labels scan into the correct experience.

### 4. Stock artwork keys (`image_key`)
- `data/spice.csv` in PlaceWellUI is the **single source of truth** for `image_key`, the stable category-neutral key that binds a label to remote stock artwork.
- Keys match the renderer spice IDs in `spice-jar-renderer-code-assets/config/spices/*.json` **1:1** — 26 spices, no orphans on either side. A pytest guard (`PlaceWellQRService/tests/test_image_catalog_keys.py`) fails if the two ever diverge.
- `order_builder.build_item_skeletons` resolves the key **server-side by display name** (case- and whitespace-insensitive). Operators never type it, so a typo cannot produce a label with unreachable art. An unknown name resolves to `None`, which falls back to the generic per-SKU jar.
- The key flows: `spice.csv` -> `order_builder` -> `qr_client` -> `allocate` -> Firestore `qr_codes.image_key` -> `lookup` / `order` responses -> app.
- Blanks and Order QRs never carry a key.
- Missing/null `image_key` is backward-compatible and resolves the bundled
  fallback. This does not establish current customer-label volume; assess any
  production backfill against actual issued records rather than older development
  assumptions.
- One deterministic stock release is published byte-identically to Firebase
  Hosting and `/opt/placewell-stock/releases/<manifest-sha256>`. The app follows
  the manifest's Firebase `baseUrl`; UI/QR server consumers ignore `baseUrl`,
  resolve `file` under `/opt/placewell-stock/current/img/`, and never expose the
  filesystem root as a public Apache alias.
- Full spec: `Docs/roadmap/Stock_Image_Implementation_Plan.md`.

## QR URL format and deep-link strategy

### QR URL format

```text
https://placewell.app/s/{LABELID}-{SIGNATURE}?n={name}
```

| Part | Meaning |
|---|---|
| `https://placewell.app/s/` | Public scan endpoint hosted by PlaceWellQRService |
| `{LABELID}` | Short unique label identifier |
| `{SIGNATURE}` | Short HMAC-derived checksum used by the app for offline authenticity checks |
| `?n={name}` | Optional pre-printed label name hint |

### Deep-link strategy
- **Issued scan route:** signed Order QR records and retained individual QR
  links use `/s/`; current Plain physical labels have no individual printed URL.
- **Installed app:** iOS Universal Links and Android App Links route PlaceWell URLs into the mobile app when available.
- **Offline trust check:** when the app receives the original signed HTTPS URL,
  it verifies the HMAC-derived signature locally before it trusts the scan.
- **Online enrichment:** after local validation, the app can call the QR service to fetch metadata and order information.
- **Server fallback:** if Universal/App Link association does not open the app,
  the public `/s/` endpoint resolves the label in Firestore and may open
  `placewell://scan/{LABELID}`. This custom-scheme URL no longer contains the
  signature, so the app treats it as server-resolved rather than repeating
  local HMAC verification.
- **App-absent behavior:** the web endpoint presents a landing/download
  experience when the app is not installed.

## Firestore schema

### Plain / QR service contract (deployed 2026-11-11)

The QR service allocation endpoint now accepts request-level `label_mode`:
`plain` (default) or `qr`. Both register the same stable identities and issued
metadata for named labels, writable blanks, and the Order QR. Every item and
order document stores the submitted mode. Allocation echoes it; individual
lookup and each order-lookup item return it. For the Order QR record, the mode
describes the physical labels in the order, not the scannability of the Order
QR itself.

Per-item signed URLs are still generated for both modes; rendering is a separate
responsibility. Existing records missing the field read as `qr`, while new
requests missing it default to `plain`. Invalid values are rejected.

Matching deployed UI/PDF integration now connects both operator modes and sends
the selected mode explicitly. Deploy matching versions together, not this
service in isolation. App source dated 2026-11-12 includes blanks in bulk import,
using stable issued IDs and deterministic app-only `BlankN` names. Verify the
installed app version separately; this is newer than the September release.

### Connected Plain / QR PDF contract (deployed 2026-11-11)

PdfGenerator now accepts explicit `label_mode: plain | qr` orders.
Plain selects the existing Standard print profile: named labels have no
individual QR or separator underline. Round Plain blanks render nothing as of
2026-11-25; Rectangle/Square Plain blanks retain their writing treatment.
QR selects the existing Smart print profile. Both require exactly
one allocated, non-blank Order QR with an HTTPS URL; it renders on the manifest
only. Internally allocated item URLs may accompany Plain items but are never
printed on the physical labels.

Plain manifests explain optional app setup, importing via the Order QR, finding
records in Home/Search, and keeping the card. Re-import does not recover
personal device-local edits. Canonical preflight accepts the new names, while
compiler profiles, preview APIs, and advertised SKU capabilities keep their
existing Smart/Standard vocabulary.

Existing generator `smart`/`standard` inputs and omitted-mode behavior are
preserved for other callers. PlaceWellUI operator forms now default to Plain
and explicitly pass `plain`/`qr` to allocation and PDF generation. The Shopify
parser normalizes to those same values, while compiler schemas and preview
rendering retain internal layout names. The server components are deployed;
the spice theme publication is recorded on 2026-11-12, while the separate storage
review theme remains unpublished.

### `qr_codes` collection

```json
{
  "id": "YEYC26",
  "order_id": "placewell_20250523_001",
  "item_id": "spice_basil_003",
  "is_blank": false,
  "label_name": "Basil",
  "category": "spice",
  "label_sku": "round-1.5",
  "image_key": "basil",
  "created_at": "Timestamp",
  "status": "active",
  "camera_scan_count": 0,
  "app_scan_count": 0,
  "last_scanned_at": null
}
```

### `orders` collection

```json
{
  "order_id": "placewell_20250523_001",
  "content_category": "spice",
  "username_prefix": "placewell",
  "total_labels": 24,
  "named_label_count": 23,
  "blank_label_count": 1,
  "order_qr_count": 1,
  "template_skus": ["round-1.5"],
  "freshness_category_counts": {"ground_spice": 12},
  "named_label_count_by_category": {"spice": 23},
  "status": "allocated",
  "created_at": "Timestamp",
  "schema_version": 1
}
```

## Key design decisions

1. **Local-first mobile inventory:** user-managed inventory data lives in the app so setup and recall remain useful even without a backend session.
2. **Order connectivity independent of printing:** current labels are QR-free;
   the Order QR imports issued records, and Home/Search retrieves them.
3. **Short signed QR URLs:** QR codes stay compact enough for physical labels while still carrying an authenticity signal.
4. **Offline validation, online enrichment:** the app can reject bad codes immediately and only depends on the network for richer metadata.
5. **Separate order and label records:** Firestore stores per-label allocation in `qr_codes` and higher-level batch/order facts in `orders`.
6. **Generator-owned SKU logic:** PdfGenerator is authoritative for canonical
   SKU geometry, typography, QR policy, adjustments, validation, and production
   capabilities; PlaceWellUI only orchestrates and displays results.
7. **One server, isolated internal services:** Apache fronts public traffic while QR Service and UI run on internal localhost ports.

## Analytics

### Scan tracking (Firestore — `qr_codes` collection)

Each label document tracks two scan counters:

| Field | Incremented by | When |
|---|---|---|
| `camera_scan_count` | PlaceWellQRService `/s/` redirect | Physical QR scan via phone camera → browser |
| `app_scan_count` | PlaceWellQRService `/api/qr/lookup/` | In-app scanner scan |

Both use Firestore's atomic `fs.Increment(1)` — safe under concurrent scans. Writes are best-effort and do not block the user-facing response.

### Firebase Analytics (PlaceWellApp — `src/utils/analytics.js`)

The app has a Firebase Analytics wrapper that is currently a **silent no-op**.
Production activation is deferred because the React Native Firebase integration
conflicts with the current Expo SDK 54/New Architecture setup. Re-evaluate it
with the planned Expo SDK upgrade; the event call sites can remain in place.

| Event | Trigger |
|---|---|
| `scanner_opened` | User opens the in-app scanner |
| `label_scanned` | Every QR scan — params: `label_id`, `label_category`, `is_rescan` (0/1) |
| `label_created` | Label saved in create mode — params: `has_photo`, `has_location`, `is_spice` |
| `label_edited` | Label saved in edit mode |
| `label_deleted` | Delete confirmed on LabelRecall or LabelDetail screen |
| `label_refilled` | Refill confirmed on LabelRecall screen — param: `freshness_category` |
| `freshness_date_set` | User manually sets a Best By date |
| `home_label_opened` | Label card tapped on HomeScreen |
| `bulk_import_started` | Order QR scan triggers bulk import flow |
| `bulk_import_completed` | All labels created — params: `created_count`, `skipped_count` |

### Future production activation

After upgrading to a compatible Expo SDK/integration:

1. Install and configure the supported Firebase Analytics package.
2. Add `google-services.json` (Android) and
   `GoogleService-Info.plist` (iOS).
3. Add the required app plugins/native configuration.
4. Build and validate production binaries on both platforms.

The existing event wrapper and call sites are intended to avoid feature-level
rewrites when activation becomes safe.
