# PlaceWell Documentation Catalog

Use this catalog when you know the task but not which PlaceWell document to open. Paths are relative to `C:\PlaceWell`. Start with the quick-reference table, then jump to the category that matches your work.

## Quick reference — common task to document

| If you want to... | Read first |
|---|---|
| Check out every repo from scratch | `Docs\setup\Project_Checkout_Guide.md` |
| Clone all ten repositories on a MacBook and identify local-only files | `Docs\setup\MacBook_Setup.md` and `Docs\scripts\setup-placewell-mac.sh` |
| Set up one local project | `Docs\setup\App_Setup.md`, `QRService_Setup.md`, `PdfGenerator_Setup.md`, or `UI_Setup.md` |
| Deploy QR service/UI/PDF code to Linode | `Docs\scripts\deploy.ps1` (one-shot), or `Docs\deployment\Server_Reference.md` + `Linode_Deployment.md`/`UI_Deployment.md` |
| Copy a compiled SKU JSON from a bundle | `Docs\scripts\Copy-SkuBundle.ps1` |
| Deploy stock artwork to Firebase + Linode | `Docs\deployment\Stock_Image_Deployment.md` and `Docs\scripts\deploy_stock_images.ps1` |
| Back up or recover Firestore (labels + orders) | `Docs\deployment\Firestore_Backup_And_DR_Runbook.md` |
| Build or submit the mobile app | `Docs\release\iOS_Android_Build_Guide.md` and `PlaceWellApp\PRE_BUILD_COMMANDS.txt` |
| Manually validate a release | `Docs\release\Release_Validation_Checklist.md` and `PlaceWellApp\VERIFICATION_CHECKLIST.txt` |
| Understand system architecture and deep links | `Docs\architecture\Architecture_Diagrams.html` for ordinary images; `System_Overview.md` and `Visual_Call_Flows.md` for details |
| Brief ChatGPT or another external AI safely | `Docs\AI\PLACEWELL_CHATGPT_CONTEXT.md` plus `Docs\AI\STARTER_PROMPT.txt`; read `Docs\AI\README.md` before uploading |
| Understand scan landing page states | `Docs\specs\PlaceWell_Scan_Landing_Spec.md` |
| Run Maestro E2E tests (one command) | `Docs\maestro\Maestro_Setup_Guide.md`; `PlaceWellApp\scripts\maestro\README.md` (`npm run maestro`); `Docs\scripts\run-maestro.ps1` |
| Regenerate test QR codes/fixtures, or make correctly-signed demo QR PNGs | `Docs\scripts\seed-test-fixtures.ps1` (one-shot wrapper, pass your prod HMAC secret); `PlaceWellQRService\scripts\README.md` (`seed_test_fixtures.py`) |
| Run unit tests (app Jest + QR service pytest) | `Docs\scripts\run-tests.ps1` |
| Add a new label category | `Docs\setup\Adding_A_Category.md` |
| Evaluate larger SheetLabels SKUs for boxes/totes | `Docs\research\SheetLabels_Box_Tote_SKU_Research.md` |
| Compare label sizes against common US boxes, totes, and competitors | `Docs\research\US_Moving_Box_Tote_Label_Market_Comparison.md` |
| Print/review the official-template typography and QR POC for SL573/SL522 | `Docs\research\poc\box-tote-labels\README.md` |
| Plan a new physical label SKU across PlaceWell | `Docs\research\PlaceWell_New_Label_SKU_Change_Impact.md` |
| Evaluate labels without individual QR codes | `Docs\research\PlaceWell_QR_Less_Labels_Feasibility.md` |
| Build the SheetLabels SKU Template Compiler dashboard/framework | `Docs\specs\PlaceWell_SKU_Template_Compiler_V1_Spec.md` |
| Generate PDFs or export label PNGs | `PlaceWellPdfGenerator\README.md` and `PlaceWellPdfGenerator\LABEL_EXPORT_WIKI.md` |
| Find the Android SHA-256 fingerprint process | `Docs\release\Release_Validation_Checklist.md` and `PlaceWellApp\PRE_BUILD_COMMANDS.txt` |

## Getting started and local setup

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\setup\Project_Checkout_Guide.md` | Full from-scratch setup for the multi-repo PlaceWell workspace. Covers prerequisites, clone commands, local setup, untracked secrets, and deployment quick references. | Build a new machine; clone every repo; learn which files are not in git. | Prerequisites; verified remotes/branches; per-project install/run/test; secret files; EAS build/submit; normal and opt-in stock deployment. |
| `Docs\setup\App_Setup.md` | Mobile app setup for the Expo/React Native project. | Install app dependencies, run Expo locally, run Jest, or configure app secrets. | Node/EAS prerequisites; `npm install --legacy-peer-deps`; app secrets; `npx expo start`; tests; Maestro workspace; Firebase Analytics activation. |
| `Docs\setup\QRService_Setup.md` | Local setup for the FastAPI QR service. | Run the allocation/lookup/scan service locally or configure its `.env`. | Python venv; `pip install`; `.env` values; `uvicorn app.main:app --reload`; links to deployment and architecture docs. |
| `Docs\setup\PdfGenerator_Setup.md` | Local setup for the PDF generator library. | Recreate the PDF generator venv or run a standalone generator smoke test. | Python prerequisites; install commands; standalone generator command; integration with PlaceWellUI. |
| `Docs\setup\UI_Setup.md` | Local setup for the FastAPI operator web UI. | Run the internal label-order UI locally or configure QR/PDF paths. | Python venv; dependencies; `.env`; `uvicorn` on port 8080; links to UI deployment. |
| `Docs\setup\Admin_Setup.md` | Setup notes for PlaceWellAdmin tooling. | Work with the admin project/folder assumption or understand what admin manages. | Prerequisites; install/run; expected folder location; managed data areas; related docs. |
| `PlaceWellApp\README.md` | Short app quick start and links into central docs. | Quickly remember the app install/start commands. | `npm install --legacy-peer-deps`; `npx expo start`; links to setup, overview, design, release, and roadmap docs. |
| `PlaceWellQRService\README.md` | Short QR service quick start and documentation hub. | Recreate the service venv and launch the API quickly. | Venv creation; requirements install; `.env` copy; `uvicorn`; links to QR setup, architecture, deployment. |
| `PlaceWellPdfGenerator\README.md` | Short PDF generator quick start and docs hub. | Install and run the generator module. | Venv creation; requirements; `python -m placewell_generator.generator`; links to PDF setup and UI docs. |
| `PlaceWellUI\README.md` | Short UI quick start and documentation hub. | Start the operator UI locally. | Venv creation; requirements; `.env`; `uvicorn app.main:app --host 127.0.0.1 --port 8080 --reload`; links to setup/deployment. |

## Architecture and project context

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\architecture\System_Overview.md` | End-to-end architecture across app, QR service, UI, PDF generator, Firestore, and hosted routes. | Understand how orders, QR codes, scan links, deep links, and analytics connect. | Ecosystem overview; production flow; scan/recall flow; project relationships; QR URL format; Firestore `qr_codes`/`orders`; analytics. |
| `Docs\architecture\Visual_Call_Flows.md` | Visual component map and Mermaid call-flow diagrams for the implemented PlaceWell system. | See exactly which systems participate in label production, in-app scanning, native-camera deep links, local save/recall, Order QR imports, and deployment. | Hosting boundaries; six sequence/flow diagrams; local-vs-Firestore data ownership; trust distinctions; runtime ownership and failure consequences. |
| `Docs\architecture\Firebase_Linode_SQL_Decision.md` | Current hosting inventory and database decision record. | Understand what runs on Linode versus Firebase, whether label metadata can move to SQL Server, and why Firestore remains the recommended current store. | Current/future service inventory; actual Firestore benefits used; Firestore vs SQL Server; managed PostgreSQL alternative; migration architecture and decision triggers. |
| `Docs\architecture\Architecture_Diagrams.html` | Browser-viewable static architecture gallery backed by PNG exports. | View all architecture diagrams without Mermaid support or a Markdown extension. | Ten high-resolution diagrams covering system boundaries, scan flows, local storage, order production, infrastructure ownership and database abstraction. |
| `Docs\context\PLACEWELL_CONTEXT.md` | Canonical product, business, architecture, release, and roadmap orientation for PlaceWell. | Give a team member or AI assistant one current overview before product or technical work. | Current product and release stage; ecosystem; mobile data ownership; QR trust; stock artwork; infrastructure; testing; closed decisions; priorities; canonical document map. |
| `Docs\AI\PLACEWELL_CHATGPT_CONTEXT.md` | Sanitized, upload-ready PlaceWell briefing for external AI tools. | Give ChatGPT broad product, business, architecture, physical-label, release, Shopify/domain, privacy, and roadmap context without operational secrets. | Snapshot status; shipped vs experimental behavior; system and data flow; QR/label geometry; storefront constraints; closed decisions; uncertainties; source map. |
| `Docs\AI\README.md` | Safety and maintenance guide for external-AI context. | Decide what to upload, which specialist document to add, and which sensitive files must never be shared. | Recommended upload set; task-specific additions; prohibited secret/private files; refresh procedure. |
| `PlaceWellApp\docs\overview\App_Overview.md` | App-specific architecture, MVP requirements, QR/deep-link strategy, and setup. | Understand mobile screens, label data, app flow, and app project structure. | Project summary; architecture; label data model; QR format; validation/deep links; MVP screens; setup; tests; key source areas. |
| `PlaceWellApp\AGENTS.md` | Instructions for coding agents working in the app repo. | Delegate or perform app work while following repo-specific rules. | Quick facts; user collaboration rules; topical guides; hard rules. |
| `PlaceWellApp\agents\conventions.md` | App coding conventions. | Match existing file layout, theme token, component, comment, test, import, and git conventions. | File layout; theme tokens; component style; comments; tests; imports; git; non-conventions. |
| `PlaceWellApp\agents\workflow.md` | Collaboration workflow for user-facing app changes. | Plan, discuss, execute, document, and hand off app work safely. | Feedback-plan-approval-execute flow; question strategy; issue presentation; commits; docs updates; self-review checklist. |
| `PlaceWellApp\agents\gesture-stack.md` | React Native gesture responder guidance. | Fix bottom sheets, dropdowns, touchables, or scroll gesture conflicts. | Responder conflict model; symptom/cause cheat sheet; canonical bottom-sheet recipe; platform notes; anti-patterns. |
| `PlaceWellApp\agents\ux-patterns.md` | Reusable PlaceWell app UX implementation patterns. | Implement pickers, grouped lists, photo steps, inline add-new inputs, or apply-all defaults consistently. | Bottom-sheet picker; grouped BulkImport lists; photo step; add-new above keyboard; navigation state sync; apply-all/global defaults. |

## Deployment and server operations

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\deployment\Server_Reference.md` | Day-to-day Linode server reference. | Check routes, service names, file locations, env vars, update commands, logs, or troubleshooting. | Server summary; public routes/internal services; systemd services; file paths; service management; update quick refs; env vars; Firestore; DNS; troubleshooting. |
| `Docs\deployment\Firestore_Backup_And_DR_Runbook.md` | Firestore backup and disaster-recovery runbook for the QR service data. | Enable backups, or restore/recover labels & orders after data loss. | Why real label IDs are unrecoverable; PITR; scheduled daily/weekly backups; delete-protection; GCS exports; retain-allocations second copy; restore-by-scenario table; restore drill; `placewell-prod-60ef3` / `(default)` / `us-central1`. |
| `Docs\deployment\Linode_Deployment.md` | Full first-time Linode deployment guide for the QR service and Apache/SSL stack. | Build a new server or understand the original provisioning flow. | Linode provisioning; DNS; Apache/firewall; FastAPI files; Firebase key; `.env`; venv; systemd; reverse proxy; Let's Encrypt; verification; update commands. |
| `Docs\deployment\UI_Deployment.md` | Full deployment guide for the operator UI on Linode. | Deploy or repair the web UI, Apache password protection, reverse proxy, and UI service. | Copy files; Python env; UI `.env`; manual run; systemd; Apache Basic Auth; reverse proxy; verification; code/CSV updates; commands; server paths. |
| `Docs\deployment\Stock_Image_Deployment.md` | Paired Firebase Hosting + Linode stock-artwork runbook. | Deploy, verify, roll back, or provision permissions for immutable stock releases. | Dedicated/opt-in commands; release-ID layout; remote lock; staged verification; paired-target invariant; atomic `current`; SELinux/systemd permissions; failure and no-pruning policy. |
| `Docs\scripts\deploy.ps1` | Cross-platform PowerShell deploy script. Packages QR Service + PDF Generator + UI, backs up code, uploads via scp, extracts on Linode, and checks restarted services. | Push local server-side code changes to Linode in a single command (does NOT deploy the mobile app); explicitly add stock deployment when needed. | Workspace-relative paths with `-WorkspaceRoot` override; unique staging; conditional dependency restoration; `-DeployStockImages` invokes the dedicated paired deployment afterward and propagates failures. |
| `Docs\scripts\deploy_stock_images.ps1` | Dedicated deterministic stock-artwork deployer. | Prepare and validate locally, deploy the identical release to Linode and Firebase, or run a safe local-only validation. | Calls the masters `prepare_release.ps1`; `-ValidateOnly`; verifies every WebP; stages and locks Linode; deploys Firebase from the masters package; verifies both; atomically switches `current`. |
| `Docs\scripts\Copy-SkuBundle.ps1` | Simple SKU bundle copy helper. | Copy complete generated SKU JSON files from a bundle ZIP or extracted folder into PdfGenerator's `skus` directory. | Defaults to `C:\PlaceWell\PlaceWellPdfGenerator\placewell_generator\skus`; accepts a custom destination; does not validate, test, deploy, or restart services. |

## Build, release, and validation

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\release\iOS_Android_Build_Guide.md` | Production EAS build and submit process for iOS and Android. | Install EAS, configure Firebase files, build both platforms, submit builds, or answer EAS prompts. | EAS one-time setup; Firebase iOS/Android setup; App Store Connect; pre-build checklist; iOS build/submit; Android build/submit; build both; routine updates; key files. |
| `Docs\release\Release_Validation_Checklist.md` | App Store / Play Store readiness checklist. | Validate release assets, accounts, analytics, security, tooling, builds, and Android App Links. | Assets; account/config; Firebase Analytics; security; build tooling; pre-build validation; iOS/Android phases; SHA-256 fingerprint retrieval; assetlinks/AASA locations; current status. |
| `PlaceWellApp\VERIFICATION_CHECKLIST.txt` | Manual app and server verification checklist for a build. | Test scanner/deep-link flows, label setup, bulk import, home, server landing page, and regressions before release. | Camera scan without/with app; in-app scanner; label setup/detail/recall; BulkImport; home; scan landing page; regressions; known issues. |
| `PlaceWellApp\PRE_BUILD_COMMANDS.txt` | Operational pre-build command reference. Contains sensitive secret values. | Prepare EAS secrets, sync server/app secrets, deploy scan landing changes, rebuild, submit, or fix App Links. | EAS secret commands; Linode `.env`; server restart/deploy; build/submit; reference secret values; lookup-secret mismatch fix; App Links SHA-256 instructions. |
| `PlaceWellApp\NEXT_STEPS.txt` | Current short action plan for the app build/release flow. | See the immediate build, submit, Android manual upload, install, and verification sequence. | Build both platforms; submit iOS; manually upload Android AAB; install internal test; use verification checklist; summary of recent scanner/deep-link fixes. |
| `PlaceWellApp\docs\release\Release_Validation_Checklist.md` | App-repo copy of the release validation checklist. | Validate release readiness while working inside PlaceWellApp. | Same release phases as central checklist: assets, accounts, analytics, security, tooling, pre-build, iOS/Android, SHA-256/App Links. |

## Testing and E2E automation

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\maestro\Maestro_Setup_Guide.md` | Practical Maestro E2E setup and usage guide. | Install Maestro, run smoke/regression flows, create scenarios, configure test data, or troubleshoot. | Java 17; Maestro CLI; Android emulator/APK; smoke/single/regression/watch commands; scenario generator; folder structure; test data; `MAESTRO_TEST_MODE`; iOS; CI/CD; troubleshooting. |
| `Docs\maestro\Maestro_Implementation_Plan.md` | Detailed plan for comprehensive Maestro test coverage. | Design or expand the E2E suite, add testIDs, define scenarios, or plan CI. | Codebase observations; scenario table; workspace layout; CLI install; test data strategy; env vars; testID additions; full scenario catalog; scenario generation; CI rollout; risks. |
| `PlaceWellApp\scripts\maestro\README.md` | The Node runner/generator tooling behind `npm run maestro`. | Run tests end to end with one command, or understand the `.maestro` (flows) vs `scripts/maestro` (tooling) split. | `run-maestro.mjs` orchestrator (CLI/device/app-install/seed/run steps); `run-smoke.mjs`; `seed-fixtures.mjs`; `derive-env.mjs`; scenario generator; npm scripts; `builds/` drop folder; bundletool `.aab` install; auto-start emulator. |
| `PlaceWellQRService\scripts\README.md` | The repeatable test-fixture QR seeder (`seed_test_fixtures.py`). | Regenerate the deterministic test labels + order in Firestore after deletion, or get the `PW_*` deep-link URLs for Maestro. | Fixed-ID fixtures; `--dry-run`/`--env-out`/`--qr-images`; idempotent Firestore upsert; signatures via the server HMAC secret; runs as a host init step before `maestro test`. |
| `Docs\scripts\run-maestro.ps1` | PowerShell entry that wraps `npm run maestro`. | Run Maestro tests without typing npm commands (interactive menu or direct passthrough). | `cd`s into the sibling PlaceWellApp repo; menu (smoke/screenshots/regression/seed-only/custom); forwards args; execution-policy note. |
| `Docs\scripts\run-tests.ps1` | PowerShell runner for the projects' unit tests. | Run all unit suites (or one project) and get a per-project pass/fail summary. | PlaceWellApp Jest + PlaceWellQRService pytest; skips PdfGenerator/UI (empty test dirs); per-project venv detection; `.\run-tests.ps1 [app\|qrservice\|pdf\|ui]`; execution-policy note. |
| `Docs\scripts\seed-test-fixtures.ps1` | PowerShell wrapper for the QR fixture seeder that passes your production HMAC secret so signatures are valid. | Generate correctly-signed demo QR codes/URLs for App Store & Play review, or seed/regenerate the deterministic test labels in Firestore. | Passes `-HmacSecret` to `seed_test_fixtures.py` as `PLACEWELL_HMAC_SECRET` (child process only, restored afterwards); `-DryRun` (no Firestore writes), `-QrImages -Out <dir>`, `-EnvOut`; forwards extra args after `--`; resolves sibling `PlaceWellQRService`; fixed/deterministic fixture IDs; execution-policy note. |

## Features and specifications

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\features\ScanToRecall.md` | Scan-to-Recall product spec and developer guide. | Build or modify freshness tracking, recall screens, shelf-life logic, or scan flows. | Intent; locked/open decisions; data model; shelf-life table; freshness/burn-rate logic; flows; auto-save; cross-platform notes; acceptance criteria; source files; backend requirements; tests; phases. |
| `Docs\specs\PlaceWell_Scan_Landing_Spec.md` | Requirements for the public scan landing page. | Understand landing-page states, platform detection, App Links/AASA requirements, or server-side QR resolution. | Purpose/non-goals; route; deep-link mechanism; hosting files; server resolution; state matrix; platform detection; configurable surfaces; Firestore additions; state copy; design; acceptance criteria; open items. |
| `Docs\setup\Adding_A_Category.md` | Cross-project guide for adding a new content category. | Add a new label category across UI, QR service, PDF generator, and app. | Architecture; UI category config and CSV; dimensions; QR allocation/lookup; PDF rendering; app label config; placeholder illustrations; QR client; checklist; file reference. |
| `PlaceWellApp\docs\features\ScanToRecall.md` | App-repo copy of the Scan-to-Recall spec/developer guide. | Work on Scan-to-Recall from inside the app repo. | Same spec/developer sections as central feature doc: data model, shelf life, flows, source files, backend requirements, tests. |
| `PlaceWellApp\docs\setup\Adding_A_Category.md` | App-repo copy of the cross-project category guide. | Add new categories while working in the app repo. | Same cross-project category flow: UI config/CSV, QR service, PDF generator, app config/placeholders/client, checklist. |

## Design and UX

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\design\Design_System.md` | PlaceWell visual system and UI rules. | Apply colors, typography, spacing, glass styling, navigation, home layout, or cross-platform design constraints. | Porcelain Sky palette; background; frosted glass without `expo-blur`; typography/wordmark; spacing/radius; navigation; home screen; scan tab button; installed packages; phase status; cross-platform rules; do-not-change list. |
| `PlaceWellApp\docs\design\Design_System.md` | App-repo copy of the design system. | Reference design rules while editing app screens/components. | Same design topics as central design doc: palette, typography, glass, spacing, navigation, home, scan button, platform rules. |

## Roadmap and planning

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\roadmap\ROADMAP.md` | Unified product/project roadmap and backlog (single source of truth — the former separate todo list is folded in). | See launch status, shipped work, the full prioritized backlog in one table, and detailed feature notes. | Version 1.0 live on both stores; version 1.1 under review; condensed shipped summary; single **Master Priority List** table; post-launch privacy reminder; Next Up batch; feature details; related-docs index. |
| `Docs\roadmap\SDK57_Upgrade_And_Analytics_Plan.md` | Execution runbook to upgrade Expo SDK 54→57 and turn on Firebase Analytics (roadmap #9). | Plan the SDK upgrade + analytics activation, or follow the phased steps/risks. | Verified current state (app on SDK 54, RN 0.81; 55/56/57 shipped, 57 = latest; Firebase not installed, `GoogleService-Info.plist` present / `google-services.json` missing, wrapper wired); Phase 1 SDK 54→57 upgrade (`expo install --fix`, doctor, jest/Maestro/regression, step-through fallback); Phase 2 `@react-native-firebase` + iOS static frameworks + config files; Phase 3 privacy-declaration updates + build/submit; risks; definition of done. |
| `Docs\roadmap\Stock_Image_Implementation_Plan.md` | **Authoritative** implementation spec for per-label stock images (roadmap #42). Rev 7. Category-agnostic. Supersedes the research doc where they conflict. | Implement stock images; resolve the `image_key` contract; decide hosting/caching/fallback/retry/versioning behaviour; compute and contain the label-name overlay; deliver consistent artwork across every app surface; write the app-side tests. | **35 decisions** including paired exact-byte Firebase/Linode publication, immutable SHA-256 asset identity, verified atomic last-known-good writes, exact retry classes, global in-flight dedupe, four-transfer priority, retained active objects with native backup exclusion, usable-photo fallback, repurposed-label opt-out, `image_key`/`labelSku`, immutable printed name, shared `LabelArtwork`, content-cropped WebP q95, deterministic bundled-font fitting, and five bundled PNG fallbacks; **69 behaviour contracts**; all Phase-2 review findings resolved; Phase 0-3 and mapped tests. |
| `Docs\roadmap\Jar_Image_Strategy_Research.md` | Original research + design for scaling placeholder jar art into a per-spice (and future per-quantity-level) catalog (roadmap #42, extends #10/#12). **Partially superseded** — see the implementation plan above. | Understand the bundle-vs-remote tradeoff analysis, perf/memory reasoning, and sourced citations. | Scale math (now stale: 84→336); bundled-vs-remote recommendation (remote WebP + `expo-image` + small bundled fallback); deterministic URL + JSON manifest schema; stable `spice_key`/`quantityLevel` keys; app resolver + QR-service field changes; perf/memory (WebP, 480/720px variants, caching, lazy render); fallback chain; relationship to #10/#11/#12; phased plan (0–3); sourced citations. |

## Etsy and business

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\etsy\Etsy_Launch_Plan.md` | Etsy listing and launch strategy for PlaceWell by BeNiralu. | Create the Etsy listing, pricing, photos, variations, shipping policy, or launch checklist. | Competitor analysis; differentiation; titles; listing description; tags; pricing; required photos; variations; shipping/policies; listing checklist; final recommendation. |
| `Docs\etsy\Etsy_App_Quick_Start.txt` | Short customer-facing instructions for using PlaceWell smart labels. | Publish simple setup directions on Etsy or include them with an order. | Downloading the app with the included Order QR; bulk-loading the label set; basic setup; scanning individual labels later. |
| `Docs\etsy\PlaceWell_App_Quick_Start.pdf` | Branded one-page customer quick-start with separate iPhone and Android download QR codes. | Upload a polished app-usage guide to Etsy or include it digitally with orders. | Download QRs; Order QR bulk loading; four-step setup; reminder to retain the Order QR until import succeeds. |
| `Docs\shopify\Shopify_Image_Replacement_Catalog.html` | Searchable live-store image inventory for the QR-free individual-label transition. | Find every current Shopify photo by page, room, spice, format, or asset filename and plan its replacement. | Live product media; shared theme scenes; responsive variants; visible label/QR details; reuse mapping; AI-versus-retouch guidance; two recommended Order QR storytelling images. |

## PDF and label production references

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `PlaceWellPdfGenerator\LABEL_EXPORT_WIKI.md` | Step-by-step wiki for splitting label PDFs into individual 300 DPI PNGs for Cricut. | Export label PNGs, configure crop dimensions for shapes, remove round-label backgrounds, or troubleshoot exporter dependencies. | Overview; prerequisites; generate source PDF; configure `extract_labels_from_pdf.py`; round/rectangle/square settings; run script; transparent background; output folders; Cricut tips; troubleshooting; script reference. |

## Catalog and documentation maintenance

| Document | What it covers | Look here if you want to... | Key contents |
|---|---|---|---|
| `Docs\DOC_CATALOG.md` | This index of central docs, project README files, app agent guides, and notable reference files. | Find the right document for a task or audit docs coverage. | Quick reference; setup; architecture; deployment; build/release; testing; features/specs; design; roadmap; Etsy/business; PDF references; maintenance. |
