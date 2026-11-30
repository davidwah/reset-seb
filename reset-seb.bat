@echo off
setlocal
title Safe Exam Browser - Reset Konfigurasi (Windows)

echo ==========================================
echo   RESET KONFIGURASI SAFE EXAM BROWSER
echo ==========================================
echo.

echo Menghentikan Safe Exam Browser jika sedang berjalan...
taskkill /F /IM SafeExamBrowser.exe >nul 2>&1
taskkill /F /IM SafeExamBrowser.Client.exe >nul 2>&1

set "USER_CFG=%APPDATA%\SafeExamBrowser\SebClientSettings.seb"
set "SYS_CFG=%PROGRAMDATA%\SafeExamBrowser\SebClientSettings.seb"

if exist "%USER_CFG%" (
    del /F /Q "%USER_CFG%" >nul 2>&1
    if exist "%USER_CFG%" (
        echo [GAGAL] Tidak bisa menghapus %USER_CFG%
    ) else (
        echo [TERHAPUS] %USER_CFG%
    )
) else (
    echo [TIDAK DITEMUKAN] %USER_CFG%
)

if exist "%SYS_CFG%" (
    del /F /Q "%SYS_CFG%" >nul 2>&1
    if exist "%SYS_CFG%" (
        echo [GAGAL] Buka CMD sebagai Administrator untuk menghapus %SYS_CFG%
    ) else (
        echo [TERHAPUS] %SYS_CFG%
    )
) else (
    echo [TIDAK DITEMUKAN] %SYS_CFG%
)

echo.
echo Selesai.
endlocal
