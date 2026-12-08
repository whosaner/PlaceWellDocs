# PlaceWell Unified Roadmap

Last updated: 2026-11-30

**Single source of truth** for the PlaceWell ecosystem (app, QR service, UI, PDF generator, admin, business). Everything — launch status, shipped work, the prioritized backlog (the former separate todo list is folded in here), and detailed feature notes — lives in **this one file**. Nothing scattered.

To re-prioritize: edit the **Priority** column in the Master Priority List. Allowed values are your call — suggested scale: `High` · `Medium` · `Low` · `Deferred` · `Future` · `Tabled`. The values below are pre-filled from the prior roadmap buckets; change them freely.

---

## Current source and recorded rollout status

The product is now **QR-free physical labels with optional app use through one
Order QR**, followed by Home/Search retrieval. Individual QR mode remains
internal/legacy support, not a customer purchase choice. This refresh checked
local code plus the November 30 Linode deployment; store consoles were not
rechecked.

- App source version is **1.2.0**. The canonical context's previous store check
  recorded iOS 1.2.0 released on 2026-09-18; exact current Android/store status
  requires console verification.
- Connected Plain/QR server rollout is recorded on 2026-11-11, with spice
  Shopify theme publication on 2026-11-12.
- Source imports writable blanks as editable `Blank1` through `BlankN` entries.
  This app work postdates the September release; store distribution is unverified.
- Single-line Shopify production is implemented with explicit confirmation,
  preserved positions/blanks, and a 498-physical-label cap. Spice uses physical
  sheet quantities; version-6 storage uses twelve-label packs.
- November 25 notes record matching storage-pack backend deployment. Storage
  product activation and review-theme publication remain pending; the separate
  storage review theme is unpublished.
- Round Plain writable blanks now render nothing. Physical alignment, Order QR
  setup, draft storage review, and photography remain relevant acceptance work.
- November 30: coordinated UI/PDF/QR deployment from macOS completed. Current
  typography, selected-color frames, and 30/20-name spice presets are deployed;
  health, source hashes, 20 font/mode previews, and all four SKU render paths
  passed. See `deployment/UI_Deployment.md` for checks and original backups.
- Configurable homepage card carousel is implemented/tested locally on November
  28. New product/collection cards can be configured without redesigning the
  homepage. Owner-approved autoplay and real QR-free thumbnail photos are also
  implemented locally. No upload or publication; photo/crop acceptance,
  unpublished-theme
  editor/destination checks, and owner acceptance remain required.

See `context/PLACEWELL_CONTEXT.md` and
`roadmap/QR_Less_Connected_Labels_Implementation_Plan.md`.

## Historical 1.0/1.1 launch snapshot 🚀

The following submission notes are retained as history, not current live status.

- **Google Play (Android)** — ✅ version **1.0.0** is live. Version **1.1.0**, version code **18**, passed internal-track physical-device testing and was submitted for production review on **2026-08-31** with updated screenshots and deterministic reviewer QR instructions.
- **App Store (iOS)** — ✅ version **1.0.0** is live. Version **1.1.0**, build **27**, passed TestFlight physical-device testing and was submitted for review on **2026-08-31** with eight 6.9-inch screenshots and a shared deterministic reviewer QR sheet.
- Auto-release on approval (Play managed publishing is off; App Store automatic release is enabled).
- Store-listing assets, App-Review demo QR codes, and screenshots live in `Docs/release/store-listing/`.

---

## Shipped ✅ (condensed)

Completed work, grouped. Kept brief on purpose — this roadmap is forward-looking.

- **Launch (App Store + Play)** — production submissions of both apps (v1.0.0); paste-ready store listings (App Store + Play); **App Privacy / Data Safety = "Data Not Collected"**; content ratings (4+/Everyone), target audience 18+, sign-in / app-access + export-compliance declarations; **App Review demo access** via production-signed deterministic QR fixtures + combined review sheet (`Docs/scripts/seed-test-fixtures.ps1`); App Store screenshots (1290×2796); privacy policy live (`placewell.app/privacy`); **Google Play service-account permission fixed** (automated `eas submit --platform android` works); root landing page + AASA/assetlinks deployed; **`support@placewell.app` inbound email forwarding live** (Namecheap free forwarding → niralu.53@gmail.com — makes the privacy-policy / store contact address deliverable).
- **App experience** — 4-step label wizard; QR scan → lookup → route (LabelSetup / LabelDetail / LabelRecall / BulkImport); bulk import from Order QR (global + per-label room/zone, add-new inline); inline editing on Recall (photo, Best By, In Use Since) and Detail (photo, contents, notes); spice freshness (Best By, In Use Since, refill history); room/zone filter drawer; search; home carousel with correct-label refresh + filter reset; custom branded modals; scan sound + haptics; Coming Soon panel; recently scanned. Plus the iOS photo-capture round: instant PHPicker, native ActionSheet chooser, deterministic retake, photo-card sizing.
- **Platform** — QR Service on Linode (allocate / lookup / order / scan) backed by Firestore + HMAC-signed URLs; per-label SKU-driven presets across UI → QR → PDF → app; Order QR bulk load + Firestore order record; split scan analytics (`camera_scan_count` / `app_scan_count`, both non-blocking); **scan landing page (7 server-rendered states, App Links / Universal Links)**; `assetlinks.json` (incl. Play signing cert) + `apple-app-site-association` deployed.
- **Build / ops** — iOS + Android production builds via EAS; **secrets split & moved to EAS** (ALLOCATE vs read-only LOOKUP; HMAC + LOOKUP as EAS secrets, `app.config.js` reads at build time); **production PW monogram icon set** (iOS, Android adaptive w/ gradient background, splash); **cold-start deep-link fix** (leading-slash App Link path routing); Maestro E2E scaffolding (Phase 0 testIDs + Phase 1 smoke suite + scenario generator).
- **Docs / tooling** — consolidated `Docs/` repo; `DOC_CATALOG.md`; `Project_Checkout_Guide.md`; `deploy.ps1` + `seed-test-fixtures.ps1` in version control (`Docs/scripts/`); Etsy launch plan.
- **Scalable label SKU onboarding** — authenticated SheetLabels SKU Template
  Compiler; deterministic geometry/recommendation/proof/bundle pipeline;
  generator-owned adjustment validation; one dual-profile SL522/SL573
  acceptance flow per physical SKU; production SKU discovery in PlaceWellUI; canonical Smart
  fill-all allocation and QR-free Standard production branches.

---

## 🎯 Historical agreed batch (re-prioritized 2026-08-09)

This preserves earlier priorities, not a current execution order. Stock artwork
has since shipped, the app source is 1.2.0, and QR-free/Shopify implementation has
advanced. Confirm remaining sequencing with the owner; do not treat the old
review freeze or image blocker below as a current gate.

The active batch, sequenced. Full rows are in the Master Priority List (Priority = `Next 1..4`); scope in Feature Details.

1. **#10 Real jar photos (default image)** — quick visual win; one-component swap in `CategoryPlaceholder`, keyed by existing category/SKU. Low–Med, SDK-agnostic. **Blocked on user-provided jar images.** Ship first.
2. **#12 Guided jar capture (quantity fill markers)** — fully specced (`Docs/specs/PlaceWell_GuidedCapture_Spec.md`); manual fill scale, **no AI**; square-normalizes photos app-wide. Re-adds `expo-image-manipulator`. Medium.
3. **#13 Household Sharing** — biggest lift (local-first → cloud accounts/sync, opt-in; keep local-first default). ⚠️ changes privacy declarations. High effort.
4. **#9 Firebase Analytics** — batch with the **Expo SDK 57 upgrade** (do the upgrade first); plan: `Docs/roadmap/SDK57_Upgrade_And_Analytics_Plan.md`. Medium.

**Deferred from this batch:** #11 Multi-photo (up to 3) — extends #12's capture; will ride along with / after #12 rather than as its own slot.

**Sequencing / timing notes:**
- ⚠️ **Version 1.1.0 is in review on both stores** — avoid starting release-bound app changes that could create pressure for a replacement binary before these reviews finish.
- **#10 needs your jar images** before coding can finish.
- **#9 requires the SDK 57 upgrade** (3-SDK jump) — do that first; #9 is placed last deliberately.
- ⚠️ **#9 and #13 both require updating App Store + Play privacy declarations** (from "Data Not Collected").

---

## Master Priority List

Everything open, in one table (todos + roadmap, de-duplicated). ⭐ = deeper write-up in **Feature Details** below.

| # | Item | Area | Priority | Notes |
|---|---|---|---|---|
| 1 | Print labels — real-world test (every style × template on real containers) | Business | High | Validate QR-free product alignment and separate Order QR import; individual scan testing applies only to retained QR-mode labels |
| 2 | Product photography for Etsy (10 shots) | Business | High | See `Docs/etsy/Etsy_Launch_Plan.md` |
| 3 | Etsy listing go-live (content ready) | Business | High | Blocked on #2 photos |
| 5 | Deferred Deep Linking ⭐ | App | High | scan→install→route straight to LabelSetup/BulkImport (today: re-scan needed) |
| 6 | Maestro E2E — Phase 2 | Testing | High | regression suite + `MAESTRO_TEST_MODE` fault injection + GitHub Actions CI |
| 7 | iOS WidgetKit one-tap scan widget | App | High | native Swift `placewell://scan` |
| 8 | Etsy/Shopify in-app storefront link | App/Business | High | in-app link into storefront |
| 9 | Firebase Analytics activation ⭐ | Ops | **Next 4** | Batch with Expo SDK 57 upgrade — **plan: `Docs/roadmap/SDK57_Upgrade_And_Analytics_Plan.md`**. + google-services.json (Android); **must update store privacy on activation** |
| 10 | Real jar photos as default image ⭐ | App | **Next 1** | Historical image-swap proposal; the implemented per-label remote artwork and SKU fallback architecture is #42. Confirm any remaining real-photo scope with the owner; the old 1.1 review freeze is no longer a current gate. |
| 11 | Multi-Photo Labels (up to 3) ⭐ | App | Medium | hero + swipeable carousel; `photoUris: string[]`; extends #12's capture — **deferred from the Next batch 2026-08-09** (will ride along with / after #12) |
| 12 | Guided jar capture — quantity fill markers ⭐ | App | **Next 2** | Manual fill scale (Full/¾/½/¼/Low) via guided camera + square-normalized image. **No AI/OCR.** Spec: `Docs/specs/PlaceWell_GuidedCapture_Spec.md` |
| 13 | Household Sharing | App | **Next 3** | cloud sync, invite codes, roles (opt-in — keep local-first default); **changes privacy declarations**; shown in Coming Soon panel |
| 14 | Expiry / Date Reminders | App | Medium | badges, filters, local notifications; shown in Coming Soon panel |
| 15 | Activity Log (per-label history) | App | Medium | needs shared households |
| 16 | Custom Fields (user-defined metadata) | App | Medium | |
| 17 | Export / Backup (CSV or PDF) | App | Medium | |
| 18 | Voice Search | App | Medium | |
| 19 | AI-Powered / Advanced Search (text + photo) | App | Medium | shown in Coming Soon panel |
| 20 | Dark Mode | App | Medium | app is light-only today (`userInterfaceStyle: light`) |
| 21 | In-app Label Templates (presets) | App | Medium | |
| 22 | Order tracking service (orderId, numLabels, sku, status) | QR service | Medium | |
| 23 | Settings — user profile display | App | Medium | |
| 24 | Placeholder images — StorageBox & Generic | App | Medium | waiting on assets |
| 25 | Admin — CSV table editor frontend | Admin | Medium | |
| 26 | Admin — edit category | Admin | Medium | |
| 27 | Admin v2 — file uploads (fonts, CSVs, placeholder images) | Admin | Medium | |
| 28 | Camera enhancements (multi-photo capture, flash, crop) | App | Low | |
| 29 | Batch operations (multi-select move/archive/delete) | App | Low | |
| 30 | Quantity tracking (+/- counter) | App | Low | |
| 31 | Room/Zone deletion + bulk reassignment | App | Low | when spaces still contain labels |
| 32 | Autosave | App | Tabled | no timeline |
| 33 | Drag-and-drop labels in BulkImport | App | Tabled | Approach A approved, execution deferred |
| 34 | NFC Labels (tap-to-open hardware) | Business | Future | premium |
| 35 | Auto Replenishment — AI inventory scanner | App | Future | V2; shown in Coming Soon panel |
| 36 | New label categories (garage, kids, laundry, office, bathroom) | App | Future | V1 post-launch |
| 37 | Shopify storefront for PlaceWell | Business | In progress | QR-free spice theme publication recorded 2026-11-12; storage remains draft/unpublished review work; single-line production implemented, multi-line fulfillment deferred |
| 38 | Sell physical labels directly (pre-printed packs) | Business | Future | |
| 39 | New Home-Owner Kit (boxed gifting sets) | Business | Future | move-in gifting / builder partnerships |
| 40 | Strip unused `SYSTEM_ALERT_WINDOW` permission (Android) | Ops | Low | React Native pulls "display over other apps" into the release manifest; PlaceWell doesn't use overlays. Remove via `android.blockedPermissions` (same mechanism as the foreground-service fix). Verify in the AAB after rebuild. |
| 41 | Firestore backups + disaster recovery | Ops | High | Real label IDs are random (`secrets.choice`) and live ONLY in Firestore — deleting `qr_codes` with no backup permanently orphans every not-yet-activated physical label (camera scans return "not a PlaceWell code"). Enable PITR + daily/weekly scheduled backups + `--delete-protection` on `placewell-prod-60ef3` `(default)`; retain allocation data/PDFs as an independent second copy. Runbook: `Docs/deployment/Firestore_Backup_And_DR_Runbook.md` |
| 42 | Per-label remote stock images ⭐ | App/Ops | Complete | Owner-approved QR-free revision 3 is deployed and verified on Firebase Hosting and Linode: 30 spices / 90 entries; 90 older immutable objects retained. The five updated bundled defaults still require an app release. App caching, fallbacks, unified rendering, photo precedence, and bulk warming remain in place. Authoritative plan: `Docs/roadmap/Stock_Image_Implementation_Plan.md` |
| 43 | Scalable SKU Template Compiler | UI/PDF/Ops | Complete | SheetLabels extraction, one deterministic dual-profile recommendation/bundle per physical SKU, internal Plain/QR operator controls (not a customer mode choice), generator-owned adjustments, production proofs, ephemeral authenticated UI workflow, and generator-discovered production registry. Internal JSON retains `standard`/`smart`. Spec: `Docs/specs/PlaceWell_SKU_Template_Compiler_V1_Spec.md` |
| 44 | Connected QR-free labels | UI/PDF/QR/App/Shopify | Implemented; remaining gates | Plain customer product, separate Order QR, registered named/blank IDs, app blank import, Home/Search retrieval, and confirmed single-line fulfillment. Internal Plain/QR compiler profiles remain. Installed-app alignment, full physical acceptance, multi-line fulfillment, and Order QR delivery/recovery decisions remain separate gates. See `QR_Less_Connected_Labels_Implementation_Plan.md` |

---

## Post-launch reminder ⚠️

When **#9 Firebase Analytics** is activated, update BOTH stores' privacy declarations from "Data Not Collected" to declare the analytics data (App activity, Diagnostics, Device IDs) **before** shipping that build. Flagged in `Docs/release/store-listing/AppStore_PasteReady.txt` and `Play_Data_Safety_AnswerSheet.txt`.

---

## Feature Details ⭐

### #5 — Deferred Deep Linking
When a user scans a label (`/s/`) or order QR (`/o/`) without the app, they see the download page; after install they must scan again. Deferred deep linking would route them directly on first launch.

- **Recommended: app.smler.io (Smler)** — purpose-built Firebase Dynamic Links replacement. Free tier 10k clicks + 25k installs/mo; RN SDK (TS) confirmed in docs; flat pricing ($0 / $129 mo). ⚠️ Verify npm package + Expo managed compatibility after signup (test in prebuild first).
- **Fallback: Branch.io** — mature RN SDK, community Expo plugin (Branch disclaims support); enterprise MMP, $199–499+/mo.
- **DIY (no vendor):** Android Install Referrer + iOS Universal Links + clipboard (~2–3 days). Firebase Dynamic Links is NOT an option (deprecated Aug 2025).
- **Steps:** sign up → verify SDK → embed Smler link in `/s/` + `/o/` fallback pages → handle `onDeepLink` on first launch → route to LabelSetup/BulkImport → test scan→install→correct screen on both platforms.

### #9 — Firebase Analytics activation
`@react-native-firebase` conflicts with Expo SDK 54 New Architecture + Swift AppDelegate. Wrapper already in place (`src/utils/analytics.js`); **zero app code changes** needed on activation.
- **Option 1:** upgrade to Expo SDK 57 (current stable) and re-add `@react-native-firebase/app` + `analytics` (conflict fixed from SDK 55+).
- **Option 2:** replace with `expo-firebase-analytics` (Expo ecosystem, no AppDelegate changes).
- **Steps:** npm install the package → update `app.json` plugins → add `google-services.json` (Android) + upload `GoogleService-Info.plist` to EAS again → **update store privacy declarations**.

### #10 — Real jar photos as default image
Replace the default SVG jar/container illustrations with **real jar photos**, keyed by the existing `category` / `labelSku` / `placeholder` logic (the same mechanism used today to pick an illustration by size). Central change in `src/components/CategoryPlaceholder.js` (used by Home, cards, LabelDetail, LabelRecall, LabelForm) — swap the SVG render for an `Image`, plus add the photo assets. **Low–Med effort; the selection plumbing already exists.** NOT a hosted brand catalog / picker UI (that heavier idea is dropped for now). Asset prep: consistent jar photos on a clean Porcelain-Sky-friendly background, one per SKU size.

### #11 — Multi-Photo Labels (up to 3)
Allow up to 3 photos per label (angles, contents, on-shelf). Hero shows first photo w/ swipeable carousel. Affects LabelFormScreen, LabelDetail, LabelRecall, and storage schema (`photoUris: string[]`).

### #12 — Guided jar capture (quantity fill markers)
**Full spec + mockup: `Docs/specs/PlaceWell_GuidedCapture_Spec.md` + `placewell-guided-capture-mockup.html`.** A guided camera screen that replaces the raw photo picker for jars: a shape-agnostic staging zone frames the jar, the user taps an ordinal **fill level** (Full / ¾ / ½ / ¼ / Low) styled as a measuring scale, and the capture is center-cropped to a fixed **1080×1080 square** (fixes tile mismatch app-wide). **No computer vision, OCR, or 3D — every value is user-set.** Tech: `expo-camera` (already used) + `expo-image-manipulator` (⚠️ removed earlier — re-add for the square crop); no new native deps. Data: `imageUri`, `fillLevel` (enum), `capturedAt`. **3 open design decisions** in spec §9 (default fill, fifth-bucket wording, when the level is set). The earlier "AI 3D quantity vision" moonshot (auto-detected levels, consumption-rate notifications) is deferred separately — this specced **manual** version is v1.

### #42 — Per-label remote stock images
Evolve #10's placeholder art into a **remote, per-label product catalog** (later
per-quantity-level), driven by the owner's constraint: **add a new catalog item without an
app-store release.**
- **Verified scale:** 30 catalog items × 3 SKUs = **90 rendered masters**. Quantity expansion remains a later phase.
- **Approved and deployed expansion:** Cardamom, Garam Masala, Fenugreek Seeds,
  and Saffron add twelve AI-assisted masters (30 spices / 90 assets total).
  Existing 78 masters and exports are unchanged. Explicit catalog completeness,
  four UI mappings, and macOS deployment validation are implemented. The paired
  Firebase/Linode release was verified before the UI mappings were deployed.
  Production checks passed all twelve new name/format preview combinations.
- **Approved and deployed QR-free stock artwork:** all three spice-jar templates and
  bundled Tote/Storage Box artwork now omit QR graphics and center names on
  the whole label. All 90 masters and manifest revision 3 are deployed to
  Firebase and Linode after separate production approval; all 180 current and
  retained WebPs were verified. All 90 deployed UI preview-handler combinations
  passed. The five updated bundled defaults still require an app release.
- **Architecture:** one static manifest + immutable content-hashed **WebP q95** package published byte-identically to Firebase Hosting and Linode. The app uses ordinary Firebase HTTPS; UI/QR consumers resolve `file` locally under `/opt/placewell-stock/current`; no Firebase SDK or per-image API.
- **Identity:** server-owned `image_key`, established `label_sku`, and `imageKey|labelSku|quantity` semantic lookup. The app never derives an art key from editable text.
- **Fallback:** five PNGs ship in the app — 3 SKU jars plus storage-box and generic-container — with generated geometry and offline label-name overlay.
- **App seam:** one `LabelArtwork` component owns user photo → cached/downloaded stock → bundled fallback across all surfaces.
- **Current status:** the initial implementation is complete and pushed. The
  latest local expansion is deployed but has not been committed or pushed.
  The masters workspace contains 90 Git LFS-managed source PNGs plus sidecars,
  the deterministic exporter, and the validated Firebase package.
  The QR service persists optional `image_key`; the app includes issued-metadata enrichment,
  verified persistent caching, durable user-photo ownership, native backup exclusion,
  unified `LabelArtwork` rendering across every surface, and bounded Bulk Import warming.
  Firebase Hosting/Linode revision 3 and the production UI / QR Service `image_key`
  contract are deployed and verified. The paired Firebase/Linode publication,
  immutable Linode release layout, dual-target verification, and atomic
  `current` activation are complete. Version 1.1.0 production binaries passed
  physical-device validation on iPhone and Android and are in store review.
- **Authoritative implementation spec: `Docs/roadmap/Stock_Image_Implementation_Plan.md`** (answers lookup/offline/caching/fallback/versioning/consistency; Phase 0 is a blocking server-side key reconciliation).
- **Original research (scale math, URL/manifest schema, perf/memory, citations):** `Docs/roadmap/Jar_Image_Strategy_Research.md`.

---

## Related docs

- **SDK 57 + analytics plan: `Docs/roadmap/SDK57_Upgrade_And_Analytics_Plan.md`** (#9)
- **Stock jar image implementation plan (authoritative): `Docs/roadmap/Stock_Image_Implementation_Plan.md`** (#42)
- Jar image strategy research (partially superseded): `Docs/roadmap/Jar_Image_Strategy_Research.md` (#42, extends #10/#12)
- Guided jar capture spec: `Docs/specs/PlaceWell_GuidedCapture_Spec.md` + mockup (#12)
- Build & submit: `Docs/release/iOS_Android_Build_Guide.md`, `Release_Validation_Checklist.md`, `PlaceWellApp/VERIFICATION_CHECKLIST.txt`
- Store listing + review assets: `Docs/release/store-listing/`
- E2E testing: `Docs/maestro/`, `PlaceWellApp/scripts/maestro/README.md`
- Business: `Docs/etsy/Etsy_Launch_Plan.md`
- Architecture: `Docs/architecture/System_Overview.md`
