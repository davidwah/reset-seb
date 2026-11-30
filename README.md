
# Safe Exam Browser SKOMDA - 2026

Utility untuk pemeriksaan dan pemeliharaan Safe Exam Browser
pada perangkat ujian SKOMDA.

## Requirements

- Windows 10/11
- PowerShell
- curl.exe
- Safe Exam Browser terpasang

## Run

Buka CMD dan jalankan:

```cmd
curl -fL https://raw.githubusercontent.com/davidwah/reset-seb/main/reset-seb.bat -o "%TEMP%\reset-seb.bat" && "%TEMP%\reset-seb.bat"
```

## Features

- Check SEB process
- Inspect SEB configuration locations
- Generate maintenance report
- Open configuration directories

## Safety

Utility tidak menghapus password, registry keamanan,
client settings, atau mekanisme proteksi Safe Exam Browser.

Gunakan SEB Reset Utility resmi untuk pemulihan
komputer setelah sesi SEB berakhir.

## License

MIT
