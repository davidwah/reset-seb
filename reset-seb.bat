
@echo off
setlocal
title Safe Exam Browser - SKOMDA LAB 2026

echo ==========================================
echo     SAFE EXAM BROWSER SKOMDA - 2026
echo ==========================================
echo.

set "SCRIPT=%TEMP%\reset-seb.ps1"

echo Downloading maintenance script...

curl.exe -fL --retry 2 ^
"https://raw.githubusercontent.com/davidwah/reset-seb/main/reset-seb.ps1" ^
-o "%SCRIPT%"

if errorlevel 1 (
    echo.
    echo ERROR: Download gagal.
    echo Periksa koneksi internet.
    pause
    exit /b 1
)

echo.
echo Starting maintenance utility...

powershell.exe -NoProfile -ExecutionPolicy Bypass ^
-File "%SCRIPT%"

del "%SCRIPT%" >nul 2>&1

echo.
pause
