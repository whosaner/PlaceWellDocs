# Release Validation Checklist - App Store & Play Store

Last updated: 2026-12-09 (UTC)

## Current source and rollout evidence

The original source refresh reconciled recorded rollout notes without querying
live stores. The latest authorized stock-artwork deployment and its live
verification are recorded below; no app build, store submission, or customer
order allocation was performed as part of that artwork deployment. Subsequent
mobile testing builds are recorded separately below.

| Area | Current evidence | Remaining verification |
|---|---|---|
| Mobile | December 8: owner reports testing changes on Android/iOS, releasing on Play Store, and completing the App Store submission walkthrough. Earlier tracked build IDs below are historical | Latest binary IDs, Apple review/publication status, and public listings not independently rechecked |
| QR-free product | `plain` labels have no individual QR; manifest Order QR imports named labels and blanks; Home/Search retrieves records | Physical label alignment and complete installed-app Order QR acceptance |
| Connected server pipeline | December 9 UI rollout: all 113 runtime/requirements files matched; UI and QR services healthy with zero automatic restarts | Real customer-order acceptance remains separate |
| Shopify spice theme | December 9 Shopify CLI confirms live theme `168568127574`; all eight targeted files matched repository HEAD before the follow-up | Customer-centric changes remain in unpublished review |
| Shopify storage | December 9 public page and mobile review controls verified; November draft-status notes are historical | Real checkout and physical fulfillment acceptance |
| Customer-centric storefront | Unpublished theme `168880767062`; all 76 storefront tests, zero Theme Check errors, four homepage viewport checks, and desktop Round/mobile Storage preview/cart-payload checks passed | Owner review/publication; staged Admin descriptions, policy/material/included-item confirmation, released-app demo, real checkout |
| Fulfillment | One confirmed configured line item; preserved positions; sheet/pack quantity validation; 498 physical labels maximum | Full physical fulfillment; multi-line production and automatic retry/reprint not enabled |
| Editable Shopify production review | Deployed December 9 at 01:30 UTC; pre-populated editable form, all 82 UI tests, and live mobile Storage review checks passed | Check-in and live operator acceptance pending; multi-line generation remains separate |
| Shopify order-reference correction | Local single-prefix normalization, separate visible reference/internal ID, preserved historical IDs and alias duplicate checks; all 84 UI tests and local Chromium checks passed | Not deployed or checked in; preserve persistent historical job records |
| Round Plain blanks | November 25 source renders writable blanks completely unprinted | Scoped rollout/physical approval per current deployment notes |
| Shared PDF font fitting | December 8 approved rollout verified 110 runtime files, 40 public previews, and all 120 v2 sampler label areas against live production | Physical print acceptance |
| QR-free stock artwork | Revision 3 deployed and byte-verified on Firebase Hosting and Linode: 90 images, 180 current/retained WebPs; all 90 deployed UI preview combinations and running portal passed; both services healthy | Installed-phone manifest refresh/download; five updated bundled defaults still require an app release |

Current stock release:
`edd7d115512679e40bde0a6eeb28f9e32b5cd193eedb1c1fb14777d40d850c6c`.
The 90 revision-2 immutable objects remain available for older cached manifests.
Tote/Storage Box and three fallback-jar PNGs are included in the production
build source. Matching 1.2.1 builds and uploads have finished for both platforms;
iOS is available in TestFlight and Android was submitted to Play internal.

## December 9 customer-centric preview and portal ID correction

The approved storefront work is available only in unpublished theme
`168880767062`: https://shopplacewell.com/?preview_theme_id=168880767062.
It preserves the live theme's current assets/settings and changes only eight
targeted files. The live theme remains `168568127574`. Shopify Admin product
copy was not edited; proposed titles/descriptions are in
`Shopify/catalog/customer-centric-copy.review.json` and still require approval.

Preview evidence includes all 76 storefront tests, Theme Check (394 files,
zero errors / 49 existing warnings), 320/390/768/1440 pixel home layouts,
long-caption growth, real Round/Storage label previews, and intercepted native
cart submissions preserving v7 physical sheets and v6 packs. No cart mutation,
checkout, QR allocation, app release, or publication occurred. Screenshot-only
proofs hide unrelated Shopify preview/consent overlays locally.

The portal follow-up normalizes supported Shopify reference prefixes once,
distinguishes the order number from the read-only internal ID, and retains
historical repeated-prefix job IDs while blocking duplicate generation through
equivalent references. Original references remain in job provenance; no
Firestore documents, PDFs, or issued QR links are renamed. All 84 UI tests and
local mobile Storage/desktop Spice/manual Storage/historical-ID browser checks
passed. This correction is local only, not deployed or pushed.

## December 8 editable Shopify production review - deployed December 9 UTC

The importer now leads to **Review & Edit Label Details**, not immediate
generation. The shared Storage/Spice form preserves imported names/casing,
blank positions, quantities, SKU, mode, font, and color on initial load while
allowing intentional edits. Location/Zone/Placeholder controls and Apply to
All are available; selected metadata survives registration for named labels
and writable blanks. The original Shopify configuration and purchased
quantity remain in the job snapshot beside the reviewed rows.

The table already includes all purchased copies; its additional copies field
defaults to 1. Final confirmation, supported-SKU validation, the 498-physical-
label cap, unique label identities, one manifest Order QR, and duplicate-job
protection remain. This does not enable multi-line fulfillment or update the
paid Shopify order.

Local validation passed all 82 UI tests, including non-mutating preparation,
unchanged Plain/QR printing, editable metadata/blank positions, quantity
limits, actual PDFs, and duplicate rejection. Real Chromium checks cover
mobile Storage and desktop Spice review, dependent dropdowns, Apply to All,
editable names/style/color/SKU, final posted metadata, and the unchanged manual
Storage form.

The four coordinated UI runtime/template files were deployed on December 9
at 01:30 UTC after a baseline audit. Post-deployment verification matched all
113 runtime/requirements files. Live mobile Storage review through an
authenticated SSH tunnel verified 24 prefilled rows, editable fields,
dependent Location/Zone controls, and serialized per-row metadata without
JavaScript errors. Final generation was not submitted; the inventory and
hashes of all 162 existing output/job files were unchanged.

Public Basic Auth remains enabled. Both services are active with zero automatic
restarts; the QR service PID is unchanged. No dependencies, native app binaries,
Firestore records, or customer PDFs were changed. Source check-in and owner
acceptance remain pending. Backup and rollout details are recorded in
`../deployment/UI_Deployment.md`.

## December 7 shared PDF font fitting - deployed December 8

- [x] Apply shared visible-ink fitting, whole-word wrapping, and centering to
  all five styles across Round, Rectangle, Square, canonical Storage, and
  product previews, including signed tracking.
- [x] Preserve font files, weights, colors, calibrated target sizes, frames,
  vertical centering, and QR geometry. Square Editorial Serif now wraps to
  two lines at its original 19.08172 pt size instead of crossing the frame.
- [x] Pass 101 generator tests (100 passed, one optional-fixture skip), all
  79 UI tests, and 40 shared-preview combinations covering four SKUs, five
  fonts, and Plain/QR modes on Python 3.9.
- [x] Verify all 120 revised sampler label areas against updated local
  production entry points at 144 DPI; preserve all four original PDFs.
- [x] Obtain separate approval for coordinated renderer deployment, then
  verify deployed sources, health, previews, and temporary production renders.
- [ ] Confirm physical alignment and typography at 100% / Actual Size.

Revised local-review PDFs are saved directly under `Generated Labels`:

| File | Pages |
|---|---|
| `Round_1.5in_Font_and_Color_Sampler_v2.pdf` | 1 |
| `Rectangle_1.25x2.125in_Font_and_Color_Sampler_v2.pdf` | 2 |
| `Square_1.75in_Font_and_Color_Sampler_v2.pdf` | 2 |
| `Storage_4x5in_Font_and_Color_Sampler_v2.pdf` | 8 |

These revised PDFs now match live production label rendering at 144 DPI.
The December 8 deployment verified 110 runtime file hashes, 40 public previews,
and 120 live-rendered sampler label areas. Only the UI service was restarted;
no customer order allocation, physical printing, or mobile build was performed.
Existing order PDFs are not retroactively changed. See
`../deployment/UI_Deployment.md` for the backup and rollout evidence.

## December 8 source check-in

The pending source and required artwork assets were committed and pushed to
`origin/main` in the following repositories. This includes the previously
unpushed app zone-picker cleanup. Git LFS uploaded all 90 current stock masters.
Finder metadata, Firebase CLI caches, credentials, build outputs, and local
sampler PDFs were excluded; sampler PDFs remain under `Generated Labels`.

| Repository | Commit |
|---|---|
| `PlaceWellApp` | `cd2f581` |
| `PlaceWellPdfGenerator` | `6e356b9` |
| `PlaceWellUI` | `09c0a7e` |
| `PlaceWell-SpiceJarRenderer` | `63142ab` |
| `PlaceWell-StockImageMasters` | `24c90c8` |
| `PlaceWell-Shopify` | `c2c3009` |

`PlaceWellQRService` and `PlaceWellAdmin` have no pending source changes.
The accompanying Docs check-in preserves the rollout and release evidence.
Shopify source check-in does not upload/publish the review theme or activate
the draft Storage product.

Final local validation: app 32 suites / 482 tests, storefront 74 tests,
generator 101 tests (100 passed / one optional-fixture skip), UI 79 tests,
stock exporter 16 tests, and jar renderer nine tests. Stock input validation
covered all 90 PNGs and sidecars; export and bundled app-artwork checks were
byte-identical. Staged-file and archive checks found no credential material
or accidentally included local cache files.

## Current mobile testing release

The original assistant-managed scope was production builds uploaded to
TestFlight and Play internal testing only. On December 8 the owner reported
testing the subsequent changes on both platforms and releasing Android on
Play Store, then completed the App Store release/submission walkthrough.
The exact latest binary IDs and Apple submission/approval/publication state
were not independently queried. The tables below retain the earlier verified
testing builds, not a claim that those are the latest store binaries.

- [x] Align `app.json`, `package.json`, and lockfile version metadata at `1.2.1`
  with user approval for both platforms. Evaluated Expo config confirms both
  app identifiers remain `com.placewell.app`; dependency versions are unchanged.
  Remote build numbers auto-increment; marketing versions do **not**.
- [x] Confirm the Android production submission profile targets `internal`;
  iOS submission uploads to App Store Connect/TestFlight.
- [x] Run all existing app tests: **32 suites, 473 tests passed**.
- [x] Correct `.easignore` to retain local environment, signing, credential,
  dependency, and generated-artifact exclusions; retain the existing required
  Firebase client configuration exceptions. Check exclusion rules locally.
- [x] User authenticated this Mac to Expo/EAS. Existing build/signing and
  submission credentials were reused.
- [x] Verify directly with App Store Connect: the live release is `1.2.0 (29)`;
  increment the marketing version rather than retrying the closed train.
- [x] Queue both production `1.2.1` builds using the `production` auto-submission
  profile. Exact submission-to-build associations are monitored.
- [x] Verify both `1.2.1` production builds finish.
- [x] Verify both corresponding testing-channel submissions finish, with
  exact build IDs and Android's `internal` track confirmed.
- [x] Verify Apple processes `1.2.1 (33)` successfully: the direct App Store
  Connect API confirms `VALID`, `IN_BETA_TESTING`, and not expired. An EAS
  `FINISHED` submission alone is not sufficient.
- [ ] Verify the updated app on phones: QR-free bundled containers/jars, new
  Storage labels defaulting to Tote, the shop cart link, and Storage-only Order
  QR imports hiding spice freshness controls.

| Platform | Version | Build number | EAS build URL | Latest verified status |
|---|---|---|---|---|
| iOS | 1.2.1 | 33 | https://expo.dev/accounts/beniralu/projects/placewell/builds/1fee81e4-a323-42e9-8507-266adf2044c1 | FINISHED |
| Android | 1.2.1 | 24 | https://expo.dev/accounts/beniralu/projects/placewell/builds/a1d5616f-7d3f-4213-a718-f460726f05a3 | FINISHED |

| Platform | Automatic submission ID | Latest verified status | Target |
|---|---|---|---|
| iOS | `5b6d7969-a13f-45e3-b19e-936046482549` | FINISHED; Apple VALID / IN_BETA_TESTING | App Store Connect/TestFlight |
| Android | `6bfd750b-78c8-48bf-9153-08cfcb7a2a54` | FINISHED | Google Play internal |

All existing tests passed again after the version-only change: 32 suites,
473 tests. No dependency versions, commits, or public store releases changed.
Upload exclusions were checked locally; a full local archive inspection was
not performed before the initial user-launched builds.

After lengthy Expo queues, iOS upload and Apple processing were verified by
2026-12-04 16:56 UTC; Android's build finished by 17:07 UTC and its internal
submission finished by 18:44 UTC. Two bounded local observation windows ended
while waiting, but the release jobs themselves succeeded without duplicate
builds or uploads. A final direct Apple API check confirms `1.2.1 (33)` remains
`VALID` / `IN_BETA_TESTING` and the public release is still `1.2.0 (29)`.
No public review, publication, or production promotion was requested.
Physical phone acceptance and Google Play tester availability are not yet
verified; EAS does not expose direct Google Play app status.

### December 6 phone feedback and combined local UI updates

- User reports installing Android 1.2.1 (25). A fresh Order QR successfully
  downloads Cardamom rectangular artwork; an older imported record had shown
  the fallback. Missing old metadata remains a hypothesis, not a verified
  inspection of that saved record.
- User approved including the tote text-fitting fix with location highlighting
  so both changes ship in one build. The shared overlay now scales the minimum
  font with the reference artwork, preserving a readable preview floor.
  Full-size Keepsakes and Tools & Hardware render completely; tiny thumbnails
  keep their existing unreadable-text suppression. Native tracking/layout
  reserves, whole words, ampersands, centering, and angles are retained.
- The approved location change is implemented locally in shared
  `LocationBadge`: filled amber pin, warm background/border, and stronger dark
  Room/Zone text. Font sizes are unchanged, with no "Stored at"
  heading, animation, data change, or new navigation action.
- The subsequently approved ordering change aligns spice Recall with Storage:
  Name, Location, Updated, then artwork; freshness stays below the jar.
  Recall displays its saved timestamp with Storage's date/time formatting and
  omits unavailable/invalid timestamps. Inline edits and refills use the
  persisted label returned by `saveLabel`, keeping Updated current without
  extra writes. Storage's layout, existing fonts, artwork sizing, edit/delete
  controls, and freshness workflows are preserved.
- Latest combined local checks passed: 32 suites / 482 tests; iOS and Android
  production JavaScript bundle exports; location text contrast 10.64:1.
- These source updates are not in the December 4 testing binaries. No new EAS
  build, submission, commit, or public release was started for these changes.
  Next-build phone visual approval is required, including Keepsakes,
  Tools & Hardware, long locations,
  unassigned labels, matching detail ordering, and Updated after an inline
  edit/refill.

### Previous 1.2.0 testing attempt

| Platform | Version | Build number | EAS build URL | Status |
|---|---|---|---|---|
| iOS | 1.2.0 | 32 | https://expo.dev/accounts/beniralu/projects/placewell/builds/c692b3eb-0425-4453-99b7-3f67444d746b | FINISHED |
| Android | 1.2.0 | 23 | https://expo.dev/accounts/beniralu/projects/placewell/builds/d378a9f3-614a-45ec-960b-c643d87ddc09 | FINISHED |

Both build statuses and the following submission statuses were read directly
from EAS on 2026-12-04:

| Platform | EAS submission ID | EAS status | Store outcome |
|---|---|---|---|
| iOS | `27f53bea-3458-469a-8fbd-1d54a92b2894` | FINISHED | User received Apple's email rejecting the closed 1.2.0 train; not available for testing |
| Android | `328eb086-aa9e-4ab3-8419-65e35aa2a44f` | FINISHED | Uploaded using the configured internal track; installed-phone availability not verified |

The user approved matching 1.2.1 recovery builds for both platforms. The
previous Android 23 upload remains valid; rebuilding Android is for version
consistency, not to fix the Apple-only closed-train error.

The checked boxes and store tables below are retained **historical 1.1.0
release evidence**, not the current release target or live store status.
Use the version-specific `release/store-listing/v1.2.0/` packet for that release.

## Historical 1.1.0 release target

| Item | Value |
|---|---|
| Marketing version | `1.1.0` |
| iOS bundle identifier | `com.placewell.app` |
| Android package | `com.placewell.app` |
| EAS build profile | `production` |
| Version source | EAS remote |
| Build numbers | Automatically incremented by EAS |

## 1. Local release preparation

- [x] Version updated to `1.1.0` in `app.json` and `package.json`
- [x] iOS and Android identifiers remain `com.placewell.app`
- [x] Production builds use EAS remote versioning and `autoIncrement`
- [x] Required icon, splash, and adaptive-icon files exist
- [x] Confirm the production EAS environment contains `HMAC_SECRET` and `LOOKUP_SECRET`
- [x] Confirm Expo/EAS authentication with `npx eas-cli whoami`
- [x] Confirm Android submission credentials are available to EAS
- [x] Run `npx expo config --type public`
- [x] Run `npx jest --no-coverage --maxWorkers=2` - 31 suites, 423 tests passed
- [x] Commit and push the release-preparation changes
- [x] Merge the approved feature branch into `main`

## 2. Production builds

- [x] Build iOS and Android with:
  ```
  npx eas-cli build --platform all --profile production
  ```
- [x] Record the EAS build URLs and assigned build numbers below

| Platform | Version | Build number | EAS build URL | Status |
|---|---:|---:|---|---|
| iOS | 1.1.0 | 27 | [EAS build](https://expo.dev/accounts/beniralu/projects/placewell/builds/7622fb31-541b-40dd-916f-d5b6d5824f5b) | Finished |
| Android | 1.1.0 | 18 | [EAS build](https://expo.dev/accounts/beniralu/projects/placewell/builds/408594e3-924a-4318-a233-fe71ec2e4d0e) | Finished |

## 3. Store-track validation

- [x] Submit the iOS build to App Store Connect/TestFlight
- [x] Install the TestFlight build on a physical iPhone
- [x] Submit the Android build to the Google Play internal track
- [x] Install the Play-distributed build on a physical Android device
- [x] Seed deterministic `mixed_stock_test_kit` with 15 importable labels plus one Order QR
- [x] Generate reusable QR pack at `C:\PlaceWell\StockImageMixedTestPack-v2`
- [x] Upload eight owner-provided Android phone screenshots accepted by Play Console
- [x] Upload eight iPhone 6.9-inch screenshots at Apple's accepted `1290x2796` size
- [x] Attach the shared deterministic reviewer QR sheet and version 1.1.0 review notes
- [x] Verify launch, storage initialization, fonts, and navigation
- [ ] Verify camera permission denial, Open Settings recovery, and QR scanning
- [ ] Verify photo-library selection, custom-photo removal, and stock-artwork restoration
- [x] Verify rapid bulk import and stock-artwork preparation
- [ ] Verify offline launch with previously cached stock artwork
- [ ] Verify deep links: `placewell://scan` and `https://placewell.app/s/...`
- [x] Confirm no release-blocking crash or persistent loading state

## 4. Production rollout

- [x] Submit version 1.1.0 for App Store review
- [ ] Promote version 1.1.0 through Google Play review/production rollout
- [ ] Record submission and approval status below

| Store | Submission status | Review status | Live status |
|---|---|---|---|
| Apple App Store | Version 1.1.0 build 27 submitted | In review | Version 1.0.0 currently live; 1.1.0 will release automatically after approval |
| Google Play | Version code 18 production rollout and screenshots submitted | In review | Version 1.0.0 currently live; 1.1.0 not yet publicly released |

## Recorded production configuration (not reverified)

- App Store Connect app ID: `6788545365`
- Apple team ID: `CM5N45M892`
- Universal links: `https://placewell.app/.well-known/apple-app-site-association`
- Android App Links: `https://placewell.app/.well-known/assetlinks.json`
- Android signing SHA-256:
  `71:60:05:01:D2:63:A4:E1:65:90:AB:4A:10:49:00:6C:D1:2A:68:35:E6:15:0C:15:D9:B4:EE:89:9A:52:37:C7`
- Stock-image manifest:
  `https://placewell-prod-60ef3.web.app/stock-images/manifest.v1.json`
- Shopify exact-preview endpoint:
  `https://placewell.app/api/shopify/label-preview`
- Recorded live spice theme: `167591018582` (published 2026-11-12)
- Separate unpublished storage review theme: `167737229398`

## 5. Historical November 10 Shopify exact-preview rollout

- [x] Deploy matching PlaceWellUI and PdfGenerator preview code to Linode
- [x] Configure the MyShopify, `shopplacewell.com`, and future PlaceWell preview Origins in PlaceWellUI
- [x] Add and validate the narrow Apache preview proxy
- [x] Verify public CORS preflight from `gptyry-um.myshopify.com`
- [x] Generate and decode live Smart and Standard PNG/PDF responses
- [x] Push the exact-preview theme to unpublished QA theme `167591018582`
- [x] Confirm uploaded configurator and product-section hashes match local files
- [ ] Complete browser/mobile product-page QA in the unpublished theme
- [ ] Print the fit-guide PDF at 100% and physically verify the one-inch square
- [ ] Publish the Shopify theme only after explicit approval

## Release notes

- Expo Go functional testing of the stock-artwork update is complete.
- TestFlight build 27 and Google Play internal build 18 passed physical-device acceptance testing on iPhone and Android.
- Google Play production rollout and updated phone screenshots were submitted for review on 2026-08-31; managed publishing is off, so approval will publish automatically.
- App Store version 1.1.0 build 27 was submitted for review on 2026-08-31 with automatic release enabled.
- Production-native validation remains mandatory because Expo Go does not exercise the exact store binary, signing, or distribution environment.
- Firebase Analytics native configuration remains deferred; it is not a version 1.1.0 release dependency.
- The Shopify preview backend was deployed on 2026-11-10. Smart and Standard
  preview artifacts passed production endpoint smoke tests; the live Shopify
  theme was not changed.
- Update this file after every build, store submission, review decision, or rollout status change.
