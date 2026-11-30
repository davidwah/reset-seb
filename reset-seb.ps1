
$ErrorActionPreference = "Stop"

Clear-Host

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " SAFE EXAM BROWSER SKOMDA - 2026 " -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$processes = Get-Process -ErrorAction SilentlyContinue |
    Where-Object {
        $_.ProcessName -match "SafeExamBrowser"
    }

if ($processes) {
    Write-Host "SEB sedang berjalan." -ForegroundColor Red
    Write-Host "Akhiri sesi ujian melalui prosedur resmi."
    exit 1
}

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$reportDir = Join-Path $env:USERPROFILE "Desktop\SEB-Maintenance"
$reportFile = Join-Path $reportDir "report_$timestamp.txt"

New-Item -ItemType Directory -Path $reportDir -Force |
    Out-Null

$locations = @(
    "$env:APPDATA\SafeExamBrowser",
    "$env:LOCALAPPDATA\SafeExamBrowser",
    "$env:PROGRAMDATA\SafeExamBrowser"
)

$report = @(
    "SAFE EXAM BROWSER MAINTENANCE REPORT"
    "Date: $(Get-Date)"
    "Computer: $env:COMPUTERNAME"
    "User: $env:USERNAME"
    ""
    "CONFIGURATION LOCATIONS"
)

foreach ($location in $locations) {

    $report += ""
    $report += "Path: $location"

    if (Test-Path $location) {
        $report += "Status: Found"

        Get-ChildItem -Path $location -Force |
            ForEach-Object {
                $report += " - $($_.Name)"
            }
    }
    else {
        $report += "Status: Not found"
    }
}

$report += ""
$report += "SEB PROCESS STATUS: Not running"
$report += "No configuration or security settings were modified."

$report | Out-File -FilePath $reportFile -Encoding UTF8

Write-Host "Pemeriksaan selesai." -ForegroundColor Green
Write-Host ""
Write-Host "Laporan tersimpan di:"
Write-Host $reportFile
Write-Host ""

Write-Host "PILIHAN PEMELIHARAAN:" -ForegroundColor Cyan
Write-Host "1. Buka folder konfigurasi pengguna"
Write-Host "2. Buka folder konfigurasi lokal"
Write-Host "3. Buka folder konfigurasi sistem"
Write-Host "4. Buka lokasi laporan"
Write-Host "5. Selesai"
Write-Host ""

$choice = Read-Host "Pilih menu"

switch ($choice) {

    "1" {
        Start-Process explorer.exe -ArgumentList $locations[0]
    }

    "2" {
        Start-Process explorer.exe -ArgumentList $locations[1]
    }

    "3" {
        Start-Process explorer.exe -ArgumentList $locations[2]
    }

    "4" {
        Start-Process explorer.exe -ArgumentList $reportDir
    }

    "5" {
        exit
    }

    default {
        Write-Host "Pilihan tidak valid." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "Maintenance selesai." -ForegroundColor Green
