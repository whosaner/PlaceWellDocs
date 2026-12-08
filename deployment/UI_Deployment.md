# PlaceWell UI · Linode Deployment Guide

**Server:** `45.56.71.137` (AlmaLinux 9) — same server as the QR Service
**URL:** `https://placewell.app/ui`
**Auth:** HTTP Basic Auth (username + password via Apache)
**Internal port:** 8080 (localhost only — Apache proxies to it)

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
