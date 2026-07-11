# ============================================
#   Pozac CS2 Settings - Installer (PowerShell)
# ============================================

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Pozac CS2 Settings - Installer" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Detect Steam CS2 cfg path
$steamPaths = @(
    "C:\Program Files (x86)\Steam\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg"
)

# Check other drives
foreach ($drive in (Get-PSDrive -PSProvider FileSystem | Where-Object { $_.Used })) {
    $path = "$($drive.Root)Steam\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg"
    if (Test-Path $path) { $steamPaths += $path }
}

$cfgDir = $null
foreach ($p in $steamPaths) {
    if (Test-Path $p) { $cfgDir = $p; break }
}

if (-not $cfgDir) {
    Write-Host "[ERROR] CS2 cfg directory not found!" -ForegroundColor Red
    Write-Host "Please manually copy autoexec.cfg + yoshino/ to your CS2 cfg folder."
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[OK] Found: $cfgDir" -ForegroundColor Green
Write-Host ""

# Backup
$backupDir = Join-Path $cfgDir "backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"
New-Item -ItemType Directory -Force -Path $backupDir | Out-Null

if (Test-Path (Join-Path $cfgDir "autoexec.cfg")) {
    Copy-Item (Join-Path $cfgDir "autoexec.cfg") $backupDir -Force
    Write-Host "[BACKUP] autoexec.cfg"
}
$yoshinoDir = Join-Path $cfgDir "yoshino"
if (Test-Path $yoshinoDir) {
    Copy-Item $yoshinoDir (Join-Path $backupDir "yoshino") -Recurse -Force
    Write-Host "[BACKUP] yoshino/ folder"
}

# Install
$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Copy-Item (Join-Path $scriptRoot "autoexec.cfg") $cfgDir -Force
Write-Host "[INSTALL] autoexec.cfg" -ForegroundColor Green

$targetYoshino = Join-Path $cfgDir "yoshino"
if (-not (Test-Path $targetYoshino)) { New-Item -ItemType Directory -Path $targetYoshino | Out-Null }
Copy-Item (Join-Path $scriptRoot "yoshino\*") $targetYoshino -Force
Write-Host "[INSTALL] yoshino/ (all modules)" -ForegroundColor Green

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Install Complete!" -ForegroundColor Green
Write-Host "  Backup saved to: $backupDir" -ForegroundColor Yellow
Write-Host ""
Write-Host "  Launch CS2, open console, type:" -ForegroundColor White
Write-Host "    exec autoexec" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
