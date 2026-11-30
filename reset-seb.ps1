# Hentikan Safe Exam Browser jika sedang berjalan
$sebProcesses = Get-Process -Name "SafeExamBrowser*" -ErrorAction SilentlyContinue
if ($sebProcesses) {
    Write-Host "Menghentikan proses Safe Exam Browser..."
    $sebProcesses | Stop-Process -Force
}

$configPaths = @(
    (Join-Path $env:APPDATA "SafeExamBrowser\SebClientSettings.seb"),
    (Join-Path $env:ProgramData "SafeExamBrowser\SebClientSettings.seb")
)

foreach ($path in $configPaths) {
    if (Test-Path $path) {
        try {
            Remove-Item -Path $path -Force -ErrorAction Stop
            Write-Host "[TERHAPUS] $path" -ForegroundColor Green
        } catch {
            Write-Warning "Gagal menghapus $path. Jalankan PowerShell sebagai Administrator. Detail: $_"
        }
    } else {
        Write-Host "[TIDAK DITEMUKAN] $path" -ForegroundColor DarkGray
    }
}
