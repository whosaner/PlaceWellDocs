# PlaceWell Deploy Script
# Location: C:\PlaceWell\Docs\scripts\deploy.ps1 (version-controlled in PlaceWellDocs)
# Usage:    C:\PlaceWell\Docs\scripts\deploy.ps1
#           C:\PlaceWell\Docs\scripts\deploy.ps1 -DeployStockImages
#           (resolves the workspace relative to this script on Windows/macOS/Linux)
# Deploys UI + PDF Generator + QR Service to the Linode server and restarts services.
# Pass -DeployStockImages to run the paired Firebase/Linode stock-artwork deployment
# after the normal server deployment. The default behavior is unchanged.
# Note: does NOT deploy the mobile app (that goes through EAS build/submit).

[CmdletBinding()]
param(
    [switch]$DeployStockImages,
    [string]$WorkspaceRoot = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent)
)

$ErrorActionPreference = "Stop"
if ($IsMacOS) {
    $env:COPYFILE_DISABLE = "1"
}
$SERVER = "root@45.56.71.137"
$uiRoot = Join-Path $WorkspaceRoot "PlaceWellUI"
$pdfRoot = Join-Path $WorkspaceRoot "PlaceWellPdfGenerator"
$qrRoot = Join-Path $WorkspaceRoot "PlaceWellQRService"
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("placewell-deploy-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tempRoot | Out-Null

function Invoke-Native {
    param(
        [Parameter(Mandatory)]
        [string]$Description,
        [Parameter(Mandatory)]
        [scriptblock]$Command
    )

    & $Command
    if ($LASTEXITCODE -ne 0) {
        throw "$Description failed with exit code $LASTEXITCODE."
    }
}

Write-Host "=== PlaceWell Deploy ===" -ForegroundColor Cyan

# ── Stage UI + PDF Generator ──────────────────────────────────────────────────
$uiStaging = Join-Path $tempRoot "ui"
$uiTar = Join-Path $tempRoot "placewell-ui.tar.gz"
New-Item -ItemType Directory -Path $uiStaging | Out-Null

Copy-Item -Recurse (Join-Path $uiRoot "app") (Join-Path $uiStaging "app")
Copy-Item -Recurse (Join-Path $uiRoot "data") (Join-Path $uiStaging "data")
Copy-Item (Join-Path $uiRoot "requirements.txt") (Join-Path $uiStaging "requirements.txt")
Copy-Item (Join-Path $uiRoot ".env.example") (Join-Path $uiStaging ".env.example")
Copy-Item (Join-Path $uiRoot "README.md") (Join-Path $uiStaging "README.md")
Copy-Item -Recurse (Join-Path $pdfRoot "placewell_generator") (Join-Path $uiStaging "placewell_generator")
Copy-Item (Join-Path $pdfRoot "requirements.txt") (Join-Path $uiStaging "pdf_requirements.txt")
Get-ChildItem -Path $uiStaging -Directory -Recurse -Filter "__pycache__" | Remove-Item -Recurse -Force
Get-ChildItem -Path $uiStaging -Recurse -Force -Filter ".DS_Store" | Remove-Item -Force

Invoke-Native "UI archive creation" { tar -czf $uiTar -C $uiStaging . }
Write-Host "UI packed $(((Get-Item $uiTar).Length / 1KB).ToString('0'))KB" -ForegroundColor Yellow

# ── Stage QR Service ──────────────────────────────────────────────────────────
$qrStaging = Join-Path $tempRoot "qr"
$qrTar = Join-Path $tempRoot "placewell-qr.tar.gz"
New-Item -ItemType Directory -Path $qrStaging | Out-Null

Copy-Item -Recurse (Join-Path $qrRoot "app") (Join-Path $qrStaging "app")
Copy-Item (Join-Path $qrRoot "requirements.txt") (Join-Path $qrStaging "requirements.txt")
Get-ChildItem -Path $qrStaging -Directory -Recurse -Filter "__pycache__" | Remove-Item -Recurse -Force
Get-ChildItem -Path $qrStaging -Recurse -Force -Filter ".DS_Store" | Remove-Item -Force

Invoke-Native "QR archive creation" { tar -czf $qrTar -C $qrStaging . }
Write-Host "QR packed $(((Get-Item $qrTar).Length / 1KB).ToString('0'))KB" -ForegroundColor Yellow

# ── Upload both ───────────────────────────────────────────────────────────────
Write-Host "Uploading..." -ForegroundColor Yellow
Invoke-Native "UI upload" {
    scp $uiTar "${SERVER}:/tmp/placewell-ui.tar.gz"
}
Invoke-Native "QR Service upload" {
    scp $qrTar "${SERVER}:/tmp/placewell-qr.tar.gz"
}

# ── Extract and restart ──────────────────────────────────────────────────────
Write-Host "Extracting and restarting services..." -ForegroundColor Yellow
$remoteDeploy = @'
set -euo pipefail

find_python() {
    for candidate in "$@"; do
        if [ -x "$candidate" ]; then
            printf '%s\n' "$candidate"
            return 0
        fi
    done
    return 1
}

UI_PYTHON="$(find_python \
    /opt/placewell-ui/venv/bin/python \
    /opt/placewell-ui/.venv/bin/python)" || {
    echo "PlaceWellUI virtualenv Python was not found." >&2
    exit 1
}
QR_PYTHON="$(find_python \
    /opt/placewell-service/.venv/bin/python \
    /opt/placewell-service/venv/bin/python)" || {
    echo "PlaceWell QR Service virtualenv Python was not found." >&2
    exit 1
}

echo "[1/5] Verifying and extracting release archives"
tar -tzf /tmp/placewell-ui.tar.gz >/dev/null
tar -tzf /tmp/placewell-qr.tar.gz >/dev/null
UI_REQUIREMENTS_CHANGED=0
QR_REQUIREMENTS_CHANGED=0
if ! cmp -s /opt/placewell-ui/requirements.txt \
    <(tar -xzOf /tmp/placewell-ui.tar.gz ./requirements.txt) \
    || ! cmp -s /opt/placewell-ui/pdf_requirements.txt \
        <(tar -xzOf /tmp/placewell-ui.tar.gz ./pdf_requirements.txt); then
    UI_REQUIREMENTS_CHANGED=1
fi
if ! cmp -s /opt/placewell-service/requirements.txt \
    <(tar -xzOf /tmp/placewell-qr.tar.gz ./requirements.txt); then
    QR_REQUIREMENTS_CHANGED=1
fi
if ! grep -q '^PLACEWELL_ENV=production$' /opt/placewell-ui/.env \
    || ! grep -q '^SKU_COMPILER_ALLOWED_ORIGINS=https://placewell.app$' \
        /opt/placewell-ui/.env \
    || ! grep -q '^SHOPIFY_PREVIEW_ALLOWED_ORIGINS=https://gptyry-um.myshopify.com,https://shopplacewell.com,https://www.placewell.app$' \
        /opt/placewell-ui/.env; then
    echo "PlaceWellUI production Origin environment is incomplete." >&2
    exit 1
fi
BACKUP_DIR="/opt/placewell-ui/backups/deploy-$(date -u +%Y%m%dT%H%M%SZ)-$$"
install -d -m 700 "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/ui-pdf.tar.gz" -C /opt/placewell-ui \
    app data placewell_generator requirements.txt pdf_requirements.txt README.md
tar -czf "$BACKUP_DIR/qr.tar.gz" -C /opt/placewell-service app requirements.txt
echo "Previous code backed up to $BACKUP_DIR"
if [ -d /opt/placewell-ui/placewell_generator/skus ]; then
    find /opt/placewell-ui/placewell_generator/skus \
        -maxdepth 1 -type f -name '*.json' -delete
fi
tar -xzf /tmp/placewell-ui.tar.gz -C /opt/placewell-ui
tar -xzf /tmp/placewell-qr.tar.gz -C /opt/placewell-service

echo "[2/5] Installing and checking UI/PdfGenerator dependencies"
if [ "$UI_REQUIREMENTS_CHANGED" -eq 1 ] || ! "$UI_PYTHON" -m pip check; then
    "$UI_PYTHON" -m pip install \
        --disable-pip-version-check \
        --no-input \
        --quiet \
        -r /opt/placewell-ui/requirements.txt \
        -r /opt/placewell-ui/pdf_requirements.txt
else
    echo "UI/PdfGenerator requirements unchanged; keeping installed dependencies."
fi
"$UI_PYTHON" -m pip check
install -d -m 700 /opt/placewell-ui/runtime/sku-compiler

echo "[3/5] Installing and checking QR Service dependencies"
if [ "$QR_REQUIREMENTS_CHANGED" -eq 1 ] || ! "$QR_PYTHON" -m pip check; then
    "$QR_PYTHON" -m pip install \
        --disable-pip-version-check \
        --no-input \
        --quiet \
        -r /opt/placewell-service/requirements.txt
else
    echo "QR Service requirements unchanged; keeping installed dependencies."
fi
"$QR_PYTHON" -m pip check

echo "[4/5] Restarting services"
rm -f /tmp/placewell-ui.tar.gz /tmp/placewell-qr.tar.gz
systemctl reset-failed placewell-ui placewell.service || true
systemctl restart placewell-ui placewell.service

echo "[5/5] Waiting for health checks"
for attempt in $(seq 1 30); do
    if systemctl is-active --quiet placewell-ui placewell.service \
        && curl -fs http://127.0.0.1:8080/health \
            >/tmp/placewell-ui-health.json \
        && curl -fs http://127.0.0.1:8000/health \
            >/tmp/placewell-qr-health.json; then
        cat /tmp/placewell-ui-health.json
        echo
        cat /tmp/placewell-qr-health.json
        echo
        rm -f \
            /tmp/placewell-ui-health.json \
            /tmp/placewell-qr-health.json
        exit 0
    fi
    sleep 1
done

echo "Service health checks failed." >&2
systemctl status placewell-ui placewell.service --no-pager -l || true
echo "=== placewell-ui journal ===" >&2
journalctl -u placewell-ui -n 100 --no-pager -o cat || true
echo "=== placewell QR Service journal ===" >&2
journalctl -u placewell.service -n 100 --no-pager -o cat || true
exit 1
'@
$remoteDeploy = $remoteDeploy.Replace("`r`n", "`n")
Invoke-Native "Server extraction and restart" {
    $remoteDeploy | ssh $SERVER "bash -se"
}

# ── Cleanup ───────────────────────────────────────────────────────────────────
Remove-Item $tempRoot -Recurse -Force

if ($DeployStockImages) {
    Write-Host "Deploying stock artwork..." -ForegroundColor Yellow
    & (Join-Path $PSScriptRoot "deploy_stock_images.ps1") -Server $SERVER
    if (-not $?) {
        throw "Stock artwork deployment failed."
    }
}

Write-Host "=== Deploy Complete ===" -ForegroundColor Green
