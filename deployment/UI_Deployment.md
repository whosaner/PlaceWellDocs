# PlaceWell UI · Linode Deployment Guide

**Server:** `45.56.71.137` (AlmaLinux 9) — same server as the QR Service
**URL:** `https://placewell.app/ui`
**Auth:** HTTP Basic Auth (username + password via Apache)
**Internal port:** 8080 (localhost only — Apache proxies to it)

## December 27, 2026 label rows shown as text with Edit

With owner approval, deployed UI `main` commit
`2a6c7a8f53a9701b7a6a89d921fda33b7084303d` at 20:26 UTC. Each label row now
shows only the name as an editable field. Design, artwork, freshness and any
row-specific location appear as text. A row's **Edit** button shows that row's
fields and becomes **Done**. **Preview label** is now a text link, and the
artwork Preview button is removed. The artwork preview API itself is unchanged.

Four files changed: `README.md`, `app/static/style.css` (cache version 13),
`app/templates/form.html` and `tests/test_artwork_routes.py`. Before
installation, all 67 tracked repository files matched `e1acab9`. All 108 UI
tests passed locally and on production Python; the server run created no
files. Headless Chrome checks on both forms covered the text view, Edit/Done,
row changes reflected in the text, the Preview label dialog, and no
horizontal scrolling at 1280 px. Live checks passed health, both forms, the
stylesheet, matching, and public `/ui` authentication.

Only the UI restarted: PID `7401`, active with zero automatic restarts. QR
Service, generator, dependencies, environment and historical data are unchanged.

```text
/opt/placewell-ui/backups/row-edit-20261227T202549Z/verified-receipt.json
/opt/placewell-ui/deployed-main.json
```

## December 27, 2026 location set once per form

With owner approval, deployed UI `main` commit
`e1acab95ecc2918cf7c5aca4f64547899c0186cf` at 19:30 UTC. Label rows no longer
show a category field; each uses the form's Spice or Storage category.
Location, Zone and Placeholder are set once under **Location for All Labels**
and apply to rows immediately, replacing **Apply to All**. Each row keeps its
fields behind a **Change location** link; changed rows show their values, keep
them when the shared values change, and **Use defaults** restores the shared
values. Imported Shopify rows that differ from the first row show their own
values. Freshness remains a visible per-label column for spice.

Four files changed: `README.md`, `app/static/style.css` (cache version 12),
`app/templates/form.html` and `tests/test_artwork_routes.py`. Before
installation, all 67 tracked repository files matched `3fe4447`. All 108 UI
tests passed locally and on production Python; the server run created no
files. Headless Chrome checks covered shared-value updates, per-row overrides,
Use defaults, custom paste with matching, Storage rows, no horizontal scrolling
at 1280 px, and the submitted category, location and placeholder for each row.
Live checks passed health, both forms, the stylesheet, matching, and public
`/ui` authentication.

Only the UI restarted: PID `6464`, active with zero automatic restarts. QR
Service, generator, dependencies, environment and historical data are unchanged.

```text
/opt/placewell-ui/backups/location-once-20261227T193045Z/verified-receipt.json
/opt/placewell-ui/deployed-main.json
```

## December 27, 2026 stacked label row fields

With owner approval, deployed UI `main` commit
`3fe4447ae65945540a4fcedde97c80ae7f87cb88` at 19:16 UTC. Each label row now
stacks Category, Location and Zone in one column and Placeholder and Freshness
in another, each with a small label above its dropdown, so row details no longer
require horizontal scrolling. Storage rows show Location/Zone and Placeholder.
Field names, values and submission are unchanged.

Four files changed: `app/templates/form.html`, `app/static/style.css`
(cache version 11), and the two test files that the earlier matching release
had not installed. Production now matches every tracked file in this commit.
All 108 UI tests passed locally and on production Python; the server run
created no files. Headless Chrome checks confirmed no horizontal scrolling at
1280 px, preserved values, Location → Zone updates and automatic matching.
Live checks passed health, both forms, the stylesheet, matching, and public
`/ui` authentication.

Only the UI restarted: PID `5669`, active with zero automatic restarts. QR
Service, generator, dependencies, environment and historical data are unchanged.

```text
/opt/placewell-ui/backups/stacked-row-fields-20261227T191636Z/verified-receipt.json
/opt/placewell-ui/deployed-main.json
```

## December 27, 2026 automatic kitchen artwork matching

With owner approval, deployed UI `main` commit
`4f6347de7ff885ff6086ebb8866bfa961b1d6702` at 19:04 UTC. Spice names pasted
through Category → Custom, typed, or renamed now pick up matching kitchen
stock artwork and freshness automatically. Matching ignores case, plurals and
descriptive words, supports a short alternate-name list, and adjusts freshness
for words like Seeds or Sticks. Ambiguous or unknown names stay without
artwork, and operator-edited fields are never overwritten. Storage and imported
Shopify review rows are unchanged unless renamed.

Only four files changed: `app/main.py`, `app/order_builder.py`,
`app/templates/form.html` and `README.md`. Before installation, all four live
files matched the previous commit `dcb2970`. All 108 UI tests passed locally on
Python 3.9, and a headless Chrome check covered paste, rename, preserved manual
edits and preset renames. Live checks passed health, Spice/Storage forms,
authentication on the new endpoint and public `/ui`, and expected matches. All
30 kitchen items have live artwork for every spice SKU. Verification created no
output files or allocations.

Only the UI restarted: PID `5147`, active with zero automatic restarts. QR
Service, generator, dependencies, environment and historical data are
unchanged.

```text
/opt/placewell-ui/backups/kitchen-name-matching-20261227T190448Z/verified-receipt.json
/opt/placewell-ui/deployed-main.json
```

## December 23, 2026 Storage label-set dropdown

Deployed complete UI `main` commit
`dcb297062104d65b8d3d00e591b2b184163e2881`. The manual Storage form now offers
Custom, Kids Room, Garage and Basement. Each predefined set loads the exact 12
approved Shopify catalog names into editable rows, filling three four-label
sheets. Rows inherit current design/location defaults and retain independent
styling. Replacing edited rows requires confirmation; Custom entry and imported
Shopify review behavior are preserved.

All 104 UI tests passed locally and against the production Python runtime.
Desktop/mobile Chrome checks verified every preset, all 36 canonical names,
sheet counts, serialization, independent styles, replacement cancellation,
Custom entry, and unaffected Spice/Shopify review forms. Live form checks and
all 195 source hashes passed. All 174 existing output/job files are unchanged;
verification created no output files or real allocations.

Only the UI restarted: PID `1596160`, active with zero automatic restarts.
QR service PID `1588832`, generator source, dependencies, environment and
historical data are unchanged. Production remains on canonical GitHub `main`,
without a separate feature-only source variant.

```text
/opt/placewell-ui/backups/storage-presets-20261223T122607Z/verified-receipt.json
/opt/placewell-ui/deployed-main.json
/opt/placewell-service/deployed-main.json
```

## December 22, 2026 complete GitHub main release

With explicit owner approval, deployed complete committed UI and QR Service
source plus the generator runtime package. This includes the previously held
order-reference fix; there is no separate feature-only production variant.
GitHub `main` is the canonical source:

```text
PlaceWellUI:           db12a5a372f2bda1f032078c78c0c4dadcdab58e
PlaceWellPdfGenerator: 2da22e846ab4fdebd065b7068ae6f84146febdc0
PlaceWellQRService:    078e461d902b4ac113cb9c939605e43513fe2a10
```

New manual and reviewed Shopify orders support individual label fonts,
backgrounds and colors, including writable blanks and private production-backed
previews. New physical labels save versioned immutable print designs through
the creation-only allocation endpoint. Existing orders and Firestore labels
are not migrated. Starting font sizes increase by 15%, retaining the 72 pt
maximum; fitting still reduces only the label whose own text needs it.
Shopify order references normalize repeated prefixes and block equivalent
existing local jobs without changing historical IDs.

Verification on production Python 3.9 passed all 102 UI tests, 16 synthetic
production checks covering 320 named labels across all four SKUs, both modes,
and legacy/per-label metadata, plus isolated creation/conflict checks with the
real Google SDK and a fake database. Live checks passed four manual/review
forms, 16 private previews, 20 public storefront previews, service health,
order-reference normalization, allocation-contract validation, and unchanged
operator authentication. No real allocation was performed.

All 194 release files match the committed source hashes. All 174 existing
output/job files and production credentials are unchanged; no output files or
customer orders were created by verification. No dependencies, Shopify theme,
mobile binary, or historical Firestore documents were changed. Both services
are active with zero automatic restarts: UI PID `1588834`, QR PID `1588832`.
Broad legacy allocation idempotency and mixed-line-item orders remain separate
backlog work.

Rollback backup and persistent verification evidence:

```text
/opt/placewell-ui/backups/full-main-20261222T123852Z/verified-receipt.json
/opt/placewell-ui/backups/full-main-20261222T123852Z/live-verification.json
/opt/placewell-ui/deployed-main.json
/opt/placewell-service/deployed-main.json
```

## December 21, 2026 per-label fitting and border clearance

With owner approval, deployed six generator files at 21:12 UTC:
`designs.py`, `renderer/cell.py`, `renderer/label_sheet.py`,
`product_preview.py`, `sku/render_plan.py`, and `sku/production.py`.

All four SKUs now fit each named label independently in production and
storefront previews. Each starts at its calibrated preferred size and shrinks
in 0.25 pt steps only when its own text needs it. Other ordered names and
unordered spice presets no longer reduce its size. Words wrap only at spaces;
unfittable names fail preflight at the existing minimum size.

Bordered designs retain at least 4 pt (1.41 mm) of horizontal visible-text
clearance inside the printed frame, including the stroke. Larger existing
clearances, borderless designs, font/color choices, artwork, frame geometry,
vertical placement, and QR geometry are preserved.

Backup and persistent verification receipt:

```text
/opt/placewell-ui/backups/per-label-fitting-20261221T211249Z/
/opt/placewell-ui/backups/per-label-fitting-20261221T211249Z/verified-receipt.json
```

Verification passed 93 generator/preview/compiler tests, 96 UI tests, 93
Shopify tests, and 19 template-tool tests locally. Exact staged and deployed
runtime checks each rendered four synthetic 20-name production orders
(19 SALT plus one EVERGLADES per SKU): all 76 short labels kept their preferred
size, while the four long labels fitted independently. Each runtime also passed
24 Plain/QR preview independence checks, including reordered names.
Twenty real public PNG/PDF previews passed across all four SKUs, both White
modes, all three decorative backgrounds, and original/new fonts. Public White
PDF guides retain SALT's preferred size alongside the smaller EVERGLADES.

All 143 runtime files match expected hashes, and all 174 existing output/job
files were preserved. UI restarted successfully: PID `1579857`, active, zero
automatic restarts. QR service stayed at PID `1395170`. No dependencies,
UI/theme files, original artwork, customer jobs, or QR allocations were changed.
Synthetic production files were generated only in isolated verification
directories. The older local UI order-reference correction is not part of this
deployment, even though its source is included in the separate GitHub check-in.

## December 20, 2026 editable operator backgrounds

At 21:58 UTC, deployed only `app/main.py` and `app/templates/form.html` to add
background selection to manual Spice/Storage forms and editable Shopify review.
Both workflows support White, Ivory Marble, Emerald and Blush with all 14 fonts.
Original purchased configurations remain in saved jobs; reviewed background
edits reach the production order without changing that source snapshot.
Manual defaults remain White/Ink. Emerald permits only Warm Cream; changing
backgrounds announces any required color replacement. Decorative backgrounds
are Plain-only, while White retains QR support.

Manual and reviewed submissions validate design IDs/versions/palettes and
preflight actual production rendering before QR allocation or job registration.
Missing background fields preserve older import behavior; unsupported custom
canonical SKUs retain their existing White behavior. No generator, dependency,
QR-service, Shopify-theme or environment files changed. The unrelated local
December 9 order-reference correction was excluded by applying only this task's
delta to downloaded deployed source.

Backup, previous/incoming files, expected runtime hashes, output inventory,
read-only rendered forms and final receipt:

```text
/opt/placewell-ui/backups/operator-backgrounds-20261220T215850Z/
/opt/placewell-ui/backups/operator-backgrounds-20261220T215850Z/verified-receipt.json
```

Verification: all 94 applicable exact-staged UI tests passed, including 12
actual decorated manual label PDFs, White/new-font metadata, editable/legacy
imports, preserved source snapshots and invalid selections rejected before
allocation. Two unrelated order-reference tests were excluded. Chrome checked
manual and review forms on desktop Spice/mobile Storage: all 14 fonts, four
backgrounds, default selections, color changes, Plain/QR restrictions and
unchanged name rows. Read-only deployed form checks and two real public
Emerald/N02 PNG/PDF previews passed; public health is 200 and anonymous operator
access remains 401.

All 143 runtime files match expected hashes, and all 170 existing output/job
files are unchanged. Only UI restarted: PID `1572331`, active, zero automatic
restarts. QR service remains at PID `1395170`. No customer orders or QR
allocations were created by deployment/verification. Physical print acceptance
remains separate from these digital functional checks.

## December 20, 2026 decorative label backend rollout

With explicit owner approval, a 70-file design-only UI/PDF release was installed
at 19:35 UTC. It adds the nine approved fonts (retaining the five existing
fonts), original Ivory Marble/Emerald/Blush PDF artwork, strict version/palette
validation, decorative writable blanks, production-fit previews and saved
Shopify design metadata. Only `pdfrw==0.4` and `uharfbuzz==0.51.0` were installed;
dependency checks passed. The 92 baseline guards matched before installation.

Public verification exposed memory pressure on the 764 MB server. Two
generator files received a guarded follow-up, completed at 20:12 UTC:
`designs.py` now scopes mutable pdfrw forms to their output document, while
`product_preview.py` releases decorative native image caches and completed
document cycles, including on composition failure. Original artwork bytes
remain unchanged; no image quality, label geometry or typography was reduced.
After the complete verification matrix, UI memory was approximately 184 MiB
and host available memory was 378 MiB; the earlier timeouts did not recur.

Backups and persistent verification receipts:

```text
/opt/placewell-ui/backups/design-options-20261220T193554Z/
/opt/placewell-ui/backups/design-options-memory-20261220T200510Z/
/opt/placewell-ui/backups/design-options-memory-20261220T201211Z/verified-receipt.json
```

The first directory retains the complete previous code archive, previous
selected files, incoming release, package baseline and output inventory. The
final directory retains the two-file follow-up, previous versions, expected
runtime hashes, public verification script/results and final receipt.

Final verification:

- All 143 guarded/released runtime files match their expected SHA-256 hashes.
- All 170 existing output/job files retain their exact inventory/content hashes.
- All 224 public font/background/SKU previews and 40 legacy Plain/QR previews
  pass: valid PNG/PDF, US Letter fit-guide pages, representative fit,
  design acknowledgement, distinct backgrounds and correct preview QR mode.
- Six invalid design/version/palette/QR requests return 422. Shopify Origin
  CORS and `no-store` headers pass; public health is 200 and anonymous `/ui/`
  remains 401.
- Local generator: 110 tests, 109 passed and one optional-fixture skip.
  Exact deployed-baseline UI plus both fixes: all 88 applicable tests passed.
  Two unrelated local order-reference tests are intentionally excluded.
- Only `placewell-ui` restarted: final PID `1571514`, active, zero automatic
  restarts. QR service remains active at PID `1395170`, unchanged.

The unrelated local December 9 order-reference correction was explicitly
excluded; deployed reference behavior is unchanged. No QR service, Apache,
environment, Firestore allocation, customer order output, Shopify theme
publication or mobile binary changed. The draft Shopify theme `169328640086`
still uses browser previews and keeps decorative checkout blocked; live theme
`168568127574` was untouched. The unpublished draft was subsequently connected
to the verified preview endpoint on December 20 through a separate two-file
Shopify upload. Seven real browser combinations across all four products
verified PNGs, US Letter PDF guides and independent checkout blocking.
The merchant subsequently published theme `169328640086` and explicitly
authorized removing the temporary design sales gates. A three-file Shopify
update enabled approved backgrounds/fonts while retaining PDF fit and strict
cart design validation. All 93 storefront tests and seven live-browser
intercepted submission checks passed. No real orders were placed; physical
print acceptance remains pending. This did not require further backend changes.

## December 9 order-reference correction - local, not deployed

The approved follow-up separates the Shopify order number from its read-only
internal production ID. New production adds `shopify_` exactly once for
supported ordinary/prefixed references. Before claiming a new job, the UI
also checks canonicalized historical job filenames; a previous double-prefix
record blocks equivalent new references and retains its issued ID in review.
Keep all persistent `shopify-jobs` records. No existing Firestore keys, PDF
filenames, or Order QR links are migrated; retry/reprint and recovery from
missing job records remain separate work.

All 84 UI tests and local Chromium Storage/Spice/manual/historical-ID checks
passed, including reference editing, metadata serialization, and duplicate
rejection without real allocation. This follow-up has **not** been deployed,
committed, or pushed. The December 20 design-only rollout preserves the editable
review release's order-reference behavior; neither rollout includes this
local reference correction.

## December 9, 2026 editable Shopify review rollout

With explicit owner approval, the editable Shopify handoff was deployed at
01:30 UTC (December 8 locally). Import now opens **Review & Edit Label Details**
in the shared production form before final generation. Imported quantities,
names/casing, blanks, SKU, font/color, and mode are pre-populated but editable;
Location, dependent Zone, and Placeholder controls are available per row or
through Apply to All. The original source configuration stays in the job
snapshot. Duplicate-job protection, the 498-physical-label limit, and the
single-configured-line restriction remain.

Only these four files changed on the server:

- `app/main.py`
- `app/shopify_import.py`
- `app/templates/form.html`
- `app/templates/shopify_import.html`

Previous files, incoming copies, and checksum evidence are retained under:

```text
/opt/placewell-ui/backups/shopify-editable-review-20261209T013058Z/
```

All 113 runtime/requirements files matched the expected baseline before
deployment and the new local source afterward. The guarded rollout compiled
Python 3.9/Jinja templates, imported the new helper, and restarted only
`placewell-ui`. Both services are active with zero automatic restarts; UI PID
is `1454820`, and QR service PID remains `1395170`. Internal UI health and public
QR health passed. Anonymous operator access still returns HTTP 401 as expected;
no credentials or authentication settings changed.

Local validation passed all 82 UI tests, mobile Storage/desktop Spice browser
checks, and real local PDF generation from captured browser submissions with
only allocation mocked. Live mobile Storage verification used a temporary
localhost-only authenticated SSH tunnel, removed after testing. It verified
24 prefilled rows, editable fields, dependent Location/Zone controls, and
serialized metadata with no JavaScript errors. Final generation was never
submitted. All 162 existing output/job files retained their inventory and
content hashes.

No dependencies, QR-service source, Firestore records, existing customer PDFs,
Shopify theme/product publication, or native app binaries changed. No mobile
rebuild is required. Source check-in and owner acceptance remain pending.

## December 8, 2026 shared font fitting rollout

The approved correction measures visible horizontal glyph bounds for all
five styles across Round, Rectangle, Square, canonical Storage, and shared
product previews. Fitting, whole-word wrapping, and centering now use the same
ink bounds at ReportLab's actual unkerned advances, including signed tracking.
Square "Editorial Serif" wraps onto two lines at its existing calibrated size;
there is no font-specific reduction or change to font files, colors, weights,
frames, vertical centering, or QR geometry.

The coordinated runtime change consists of these generator files:

- `placewell_generator/renderer/text_layout.py`
- `placewell_generator/renderer/cell.py`
- `placewell_generator/sku/compiler.py`

Local Python 3.9 validation: 101 generator tests (100 passed, one optional
fixture skipped), all 79 UI tests, 40 preview combinations (four SKUs, five
styles, Plain/QR), and 120 revised sampler label areas matched against local
production entry points at 144 DPI. The four `_v2.pdf` samplers under
`Generated Labels` are local-review outputs; originals are preserved.

With explicit owner approval, these three files were deployed together on
December 8 at 23:24 UTC. Before installation, all 110 UI/generator/QR-service
runtime source/data/font/schema files matched the expected baseline; only the
three typography files differed from the new local source.

The previous files and checksum manifest are retained under:

```text
/opt/placewell-ui/backups/font-visible-bounds-20261208T232417Z/
```

The guarded rollout compiled/imported the new code with
`/opt/placewell-ui/venv` (Python 3.9), restarted only `placewell-ui`, and
verified internal/public health and the operator portal. All 110 runtime
files now match local SHA-256 hashes. All 40 public previews passed (four SKUs,
five fonts, Plain/QR, valid PNG/PDF and Shopify CORS). All 120 revised sampler
label areas are pixel-identical at 144 DPI to in-memory production rendering
on the server. Thus `_v2.pdf` review samplers now match live label rendering.

Both services are active with zero automatic restarts. The QR service PID
remained `1395170`; no dependencies, environment, QR allocations, customer
order outputs, Shopify theme/product publication, or mobile binaries changed.
Existing order PDFs remain unchanged. Physical print acceptance is still
required; this server-side correction does not require a mobile rebuild.

## November 30, 2026 coordinated deployment from macOS

The owner-authorized `Docs/scripts/deploy.ps1` deployment completed on Linode
at approximately 18:09 CST (December 1, 00:09 UTC). It installed the local
operator UI/catalog, PDF generator, and QR Service source and restarted
`placewell-ui` and `placewell.service`. Both services are active with zero
automatic restarts; internal health, public HTTPS health, and `/ui` responded.

The deployer now resolves the workspace from its own location (or
`-WorkspaceRoot`), uses unique cross-platform temporary staging, checks archive
creation, excludes Python caches/macOS metadata, backs up deployed code, checks
production Origin settings before extraction, and preserves installed
dependencies when manifests are unchanged and `pip check` succeeds. PowerShell
7 plus SSH/SCP/tar are required on macOS. Cleanup uses forced removal of only
the invocation's staging directory so hidden template files cannot cause an
interactive prompt. The separate opt-in stock-artwork pipeline was not run.

Python 3.9 preflight found evaluated union annotations in the new typography
helpers. Postponed annotations were added in `renderer/cell.py` and
`renderer/text_layout.py`; no rendering behavior changed. Three Windows-only
test globs were made portable.

Verification:

- Generator: 100 tests run, 99 passed and one skipped, on Python 3.9.
- Operator UI: all 78 tests passed on Python 3.9.
- All 113 deployed app/catalog/generator/font/schema/requirements files checked
  matched their local SHA-256 hashes.
- All 20 public Blue Round/Rectangle previews passed: five fonts, both
  Plain/QR modes, valid PNG/PDF responses, and expected Shopify CORS.
- Deployed production rendering generated manifests and label PDFs for Round,
  Rectangle, Square, and canonical Storage in both modes, including writable
  blanks. Smoke PDFs used temporary directories only; no QR identities were
  allocated and no customer order outputs were written.

The **original pre-deployment code** is retained in:

```text
/opt/placewell-ui/backups/deploy-20261201T000858Z-1352860/ui-pdf.tar.gz
/opt/placewell-ui/backups/deploy-20261201T000858Z-1352860/qr.tar.gz
```

The first invocation deployed successfully but exited during local hidden-file
cleanup. After correcting cleanup, a second complete invocation succeeded;
its additional backup is
`/opt/placewell-ui/backups/deploy-20261201T000935Z-1353071/`.
Backups contain code/data/manifests, not virtualenv snapshots; dependency
rollback requires restoring the corresponding requirements.

This deployment includes current font sizing/centering, color-matched frames,
and 30/20-name spice presets. Shopify theme/carousel, mobile binaries, stock
artwork, production environment files, and existing order PDFs were not changed.
Physical printing and real customer-order acceptance remain separate checks.

## November 25, 2026 scoped UI/PDF rollout

With explicit approval, the UI version-6 storage-pack parser and matching
PdfGenerator positioned rendering were deployed together. Product-preview
PNGs no longer include sample-selection captions; actual PNG/PDF watermarks
remain. The QR service, stock artwork, environment, order outputs, and Shopify
live theme were not changed.

Dependencies matched the deployed manifests and `pip check` passed; no packages
were installed. The previous code is retained in
`/opt/placewell-ui/backups/ui-pdf-review-20261125.tar.gz`. Deployment stopped
only `placewell-ui`, installed the coordinated package, compiled/imported it,
restarted it, and verified health and source checksums. Public Plain previews
for Round, Rectangle, Square, and storage were checked without allocating
identities. Product activation and customer cart/checkout acceptance remain
separate gates.

The subsequent explicitly approved spice quantity rollout installed version 7
support. New spice orders use paid physical-sheet quantities rather than copies
of an already-expanded configuration; versions 2-6 retain their contracts.
The previous code is retained in
`/opt/placewell-ui/backups/ui-pdf-shared-sku-20261125.tar.gz`. Generator code
and the QR service were unchanged in this targeted update. Public v7 previews,
per-sheet empty-name rejection, health, and deployed checksums were verified
without allocation.

### Round writable-blank rendering follow-up

On 2026-11-26 UTC (November 25 locally), the owner explicitly approved removal
of the circular writing guide from Round Plain/Standard blanks. Only
`placewell_generator/renderer/cell.py` was deployed, with a baseline-hash guard,
backup, rollback, compilation/render smoke check, and UI health verification.
The previous renderer is retained in
`/opt/placewell-ui/backups/pdf-round-blanks-20261126.tar.gz`.

A synthetic deployed production PDF retained 26 named labels and four
completely white blank positions, without allocation or writing to order
outputs. Named labels, other formats, blank metadata, and Order QR handling
are unchanged. The QR service PID/start time was unchanged; no dependencies,
artwork, environment, Shopify theme, or existing order files were modified.
Existing PDFs retain their prior artwork; this affects newly generated PDFs.

---

## Overview

The UI runs alongside the existing QR Service on the same Linode server:

| Service | Internal Port | Public URL |
|---|---|---|
| QR Service | 8000 | `https://placewell.app/api/qr/*` and `/s/*` |
| PlaceWell UI | 8080 | `https://placewell.app/ui` |

Both are reverse-proxied through the same Apache HTTPS config.

---

## Part 1 — Copy Files to the Server

### Step 1 — Create the project directory on the server

SSH into the server:

```
ssh root@45.56.71.137
```

Create the directories:

```bash
mkdir -p /opt/placewell-ui/output
mkdir -p /opt/placewell-ui/runtime/sku-compiler
```

### Step 2 — Copy project files from Windows

Open a **new Command Prompt on your Windows machine**:

```
scp -r C:\PlaceWellUI\app root@45.56.71.137:/opt/placewell-ui/
scp -r C:\PlaceWellUI\data root@45.56.71.137:/opt/placewell-ui/
scp C:\PlaceWellUI\requirements.txt root@45.56.71.137:/opt/placewell-ui/
scp C:\PlaceWellUI\.env.example root@45.56.71.137:/opt/placewell-ui/
scp -r C:\PlaceWell\PlaceWellPdfGenerator\placewell_generator root@45.56.71.137:/opt/placewell-ui/
```

Deploy the UI and `placewell_generator` in the same maintenance operation.
The SKU compiler dashboard calls the generator-owned adjustment API, so
mixing versions is unsupported.

### Step 3 — Verify files arrived

On the server:

```bash
ls -la /opt/placewell-ui/
```

You should see: `app/`, `data/`, `output/`, `requirements.txt`, `.env.example`

---

## Part 2 — Set Up the Python Environment

### Step 4 — Create virtual environment and install dependencies

```bash
cd /opt/placewell-ui
python3 --version
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
pip check
deactivate
```

The pinned compiler dependencies support Python 3.9 through the local Python
3.13 development runtime. Do not install unpinned newer Pillow, jsonschema,
pikepdf, or PyMuPDF releases into this environment.

---

## Part 3 — Configure Environment Variables

### Step 5 — Create the .env file

```bash
cp /opt/placewell-ui/.env.example /opt/placewell-ui/.env
nano /opt/placewell-ui/.env
```

Fill in the values:

```
USERNAME_PREFIX=hussain
QR_SERVICE_URL=http://127.0.0.1:8000
QR_ALLOCATE_SECRET=<same value as PLACEWELL_ALLOCATE_SECRET in /opt/placewell-service/.env>
PDF_GENERATOR_PATH=/opt/placewell-ui
PDF_OUTPUT_DIR=/opt/placewell-ui/output
PLACEWELL_ENV=production
SKU_COMPILER_ALLOWED_ORIGINS=https://placewell.app
SHOPIFY_PREVIEW_ALLOWED_ORIGINS=https://gptyry-um.myshopify.com,https://shopplacewell.com,https://www.placewell.app
SKU_COMPILER_WORKSPACE_ROOT=/opt/placewell-ui/runtime/sku-compiler
SKU_COMPILER_MAX_UPLOAD_BYTES=10485760
SKU_COMPILER_MAX_REQUEST_BYTES=10747904
SKU_COMPILER_MAX_ACTIVE_WORKSPACES=12
SKU_COMPILER_IDLE_TTL_SECONDS=1800
SKU_COMPILER_MAX_LIFETIME_SECONDS=7200
SKU_COMPILER_CLEANUP_INTERVAL_SECONDS=60
SKU_COMPILER_CONCURRENT_OPERATIONS=2
SKU_COMPILER_OPERATION_TIMEOUT_SECONDS=120
SKU_COMPILER_ALLOW_MISSING_ORIGIN=false
```

To get the QR allocate secret:

```bash
grep PLACEWELL_ALLOCATE_SECRET /opt/placewell-service/.env
```

Copy that value into the UI's `.env` as `QR_ALLOCATE_SECRET`.

Press `Ctrl + X`, then `Y`, then `Enter` to save.

### Step 6 — Set file permissions

```bash
chmod 600 /opt/placewell-ui/.env
chmod 755 /opt/placewell-ui
chmod 755 /opt/placewell-ui/app
chmod 700 /opt/placewell-ui/runtime/sku-compiler
```

---

## Part 4 — Test the Service Starts

### Step 7 — Manual test run

```bash
cd /opt/placewell-ui
source .venv/bin/activate
uvicorn app.main:app --host 127.0.0.1 --port 8080
```

You should see:

```
INFO:     Application startup complete.
INFO:     Uvicorn running on http://127.0.0.1:8080
```

Test it responds:

```bash
curl http://127.0.0.1:8080/health
```

You should see: `{"status":"ok","service":"placewell-ui"}`

Press `Ctrl + C` to stop, then:

```bash
deactivate
```

---

## Part 5 — Create the systemd Service

### Step 8 — Create the service file

```bash
nano /etc/systemd/system/placewell-ui.service
```

Paste the following exactly:

```ini
[Unit]
Description=PlaceWell UI
After=network.target placewell.service

[Service]
Type=simple
User=root
WorkingDirectory=/opt/placewell-ui
EnvironmentFile=/opt/placewell-ui/.env
ExecStart=/opt/placewell-ui/.venv/bin/uvicorn app.main:app --host 127.0.0.1 --port 8080 --workers 1
Restart=always
RestartSec=5
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
```

Press `Ctrl + X`, then `Y`, then `Enter` to save.

> The single worker is mandatory for SKU Compiler Version 1 because workspace
> metadata is intentionally ephemeral and process-local. The workspace root
> also holds an exclusive process lease, so a multi-worker configuration
> fails fast rather than routing an operator to the wrong workspace.

### Step 9 — Enable and start the service

```bash
systemctl daemon-reload
systemctl enable placewell-ui --now
```

Verify it is running:

```bash
systemctl status placewell-ui | head -8
```

You should see `Active: active (running)`.

Confirm it responds:

```bash
curl http://127.0.0.1:8080/health
```

---

## Part 6 — Set Up Apache Password Protection

### Step 10 — Install Apache utilities (if not already installed)

```bash
dnf install -y httpd-tools
```

### Step 11 — Create the password file

```bash
htpasswd -c /etc/httpd/.htpasswd_placewell_ui hussain
```

You will be prompted to enter and confirm a password. Choose a strong password and save it in your password manager.

> To add more users later:
> ```bash
> htpasswd /etc/httpd/.htpasswd_placewell_ui another_username
> ```
> (Note: no `-c` flag — that would overwrite the file)

### Step 12 — Set permissions on the password file

```bash
chmod 640 /etc/httpd/.htpasswd_placewell_ui
chown root:apache /etc/httpd/.htpasswd_placewell_ui
```

---

## Part 7 — Configure Apache Reverse Proxy

### Step 13 — Edit the Apache HTTPS config

```bash
nano /etc/httpd/conf.d/placewell-le-ssl.conf
```

Find the existing proxy lines for the QR Service (they look like this):

```apache
    ProxyPreserveHost On
    ProxyPass / http://127.0.0.1:8000/
    ProxyPassReverse / http://127.0.0.1:8000/
```

**Replace** those three lines with the following block:

```apache
    ProxyPreserveHost On

    # Exact Shopify label preview endpoint — public, no operator auth
    ProxyPass "/api/shopify/label-preview" "http://127.0.0.1:8080/api/shopify/label-preview"
    ProxyPassReverse "/api/shopify/label-preview" "http://127.0.0.1:8080/api/shopify/label-preview"

    # PlaceWell UI — password-protected operator interface on port 8080
    <Location /ui>
        AuthType Basic
        AuthName "PlaceWell Operator"
        AuthUserFile /etc/httpd/.htpasswd_placewell_ui
        Require valid-user
        LimitRequestBody 11534336

        ProxyPass http://127.0.0.1:8080/
        ProxyPassReverse http://127.0.0.1:8080/
    </Location>

    # Static files for the UI (CSS, JS) — also password-protected
    <Location /static>
        AuthType Basic
        AuthName "PlaceWell Operator"
        AuthUserFile /etc/httpd/.htpasswd_placewell_ui
        Require valid-user

        ProxyPass http://127.0.0.1:8080/static
        ProxyPassReverse http://127.0.0.1:8080/static
    </Location>

    # PDF downloads — also password-protected
    <Location /download>
        AuthType Basic
        AuthName "PlaceWell Operator"
        AuthUserFile /etc/httpd/.htpasswd_placewell_ui
        Require valid-user

        ProxyPass http://127.0.0.1:8080/download
        ProxyPassReverse http://127.0.0.1:8080/download
    </Location>

    # QR Service — public endpoints (no auth)
    ProxyPass /api/qr http://127.0.0.1:8000/api/qr
    ProxyPassReverse /api/qr http://127.0.0.1:8000/api/qr

    ProxyPass /s/ http://127.0.0.1:8000/s/
    ProxyPassReverse /s/ http://127.0.0.1:8000/s/

    ProxyPass /health http://127.0.0.1:8000/health
    ProxyPassReverse /health http://127.0.0.1:8000/health

    ProxyPass /docs http://127.0.0.1:8000/docs
    ProxyPassReverse /docs http://127.0.0.1:8000/docs

    ProxyPass /openapi.json http://127.0.0.1:8000/openapi.json
    ProxyPassReverse /openapi.json http://127.0.0.1:8000/openapi.json
```

Press `Ctrl + X`, then `Y`, then `Enter` to save.

`LimitRequestBody` is the outer 11 MiB request cap. PlaceWellUI also enforces
its configured request cap at the ASGI receive layer for both declared-length
and chunked uploads before the multipart parser runs.

The Shopify preview proxy is intentionally limited to one exact public path.
Do not proxy `/api/shopify/*` or `/api/*` to port 8080. The `/ui`, `/static`,
`/download`, artwork, and compiler surfaces remain protected by Apache Basic
Auth. Before restarting Apache, run `httpd -t`.

### Step 14 — Test and restart Apache

```bash
httpd -t
```

You must see `Syntax OK`. Then:

```bash
systemctl restart httpd
```

---

## Part 8 — Verify the Full Deployment

### Step 15 — Test the UI loads

Open your browser and go to:

```
https://placewell.app/ui
```

You should be prompted for a username and password. Enter the credentials you set in Step 11. The order form should load.

### Step 16 — Test the QR Service still works

```
https://placewell.app/health
```

Should return `{"status":"ok"}` — no password required.

### Step 17 — Test the API docs still work

```
https://placewell.app/docs
```

Should show the FastAPI interactive docs — no password required.

---

## Deploying Code Updates

### Deploy UI, PdfGenerator, and QR Service code

Use the version-controlled deployment script from Windows:

```powershell
C:\PlaceWell\Docs\scripts\deploy.ps1
```

The script packages and uploads all three projects, detects each service's
actual virtualenv, installs both UI/PdfGenerator and QR Service requirements,
runs `pip check`, creates the restricted compiler runtime directory, restarts
both services, and waits for both health checks. On failure it prints the
focused systemd status and recent journals; do not replace this flow with an
app-only `scp` and restart because new imports may require new dependencies.

### Update CSV data (e.g., add/remove spice names)

```
scp C:\PlaceWellUI\data\spice.csv root@45.56.71.137:/opt/placewell-ui/data/
```

No restart needed — CSV is read on each form submission.

---

## Useful Commands

```bash
# View UI service logs
journalctl -u placewell-ui -f

# View QR service logs (for comparison)
journalctl -u placewell -f

# Restart both services
systemctl restart placewell placewell-ui

# Check both services
systemctl status placewell placewell-ui

# Change UI password
htpasswd /etc/httpd/.htpasswd_placewell_ui hussain

# Add another user
htpasswd /etc/httpd/.htpasswd_placewell_ui newuser
```

---

## Server File Locations

| File / Directory | Purpose |
|---|---|
| `/opt/placewell-ui/` | UI project root |
| `/opt/placewell-ui/app/` | FastAPI application code |
| `/opt/placewell-ui/data/spice.csv` | Spice item names |
| `/opt/placewell-ui/output/` | Generated PDFs |
| `/opt/placewell-ui/.env` | Environment variables |
| `/etc/systemd/system/placewell-ui.service` | systemd service |
| `/etc/httpd/.htpasswd_placewell_ui` | Apache password file |
| `/etc/httpd/conf.d/placewell-le-ssl.conf` | Apache HTTPS config (shared with QR Service) |
