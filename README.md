# Reset Konfigurasi Safe Exam Browser (Windows & macOS)

Kumpulan script untuk menghentikan proses **Safe Exam Browser (SEB)** dan menghapus file konfigurasi lokalnya pada **Windows** dan **macOS**.

## Menjalankan via `curl`

### Windows (CMD)

Buka **Command Prompt (CMD)** (gunakan **Run as Administrator** jika ada konfigurasi di `C:\ProgramData\SafeExamBrowser\`) lalu jalankan:

```cmd
curl -fsSL https://raw.githubusercontent.com/davidwah/reset-seb/main/reset-seb.bat -o "%TEMP%\reset-seb.bat" && call "%TEMP%\reset-seb.bat" & del /Q "%TEMP%\reset-seb.bat" 2>nul
```

### macOS (Terminal)

Buka **Terminal** lalu jalankan:

```bash
curl -fsSL https://raw.githubusercontent.com/davidwah/reset-seb/main/reset-seb.sh | bash
```

Jika perlu menghapus konfigurasi level sistem (`/Library/Preferences/SebClientSettings.seb`), jalankan dengan `sudo`:

```bash
curl -fsSL https://raw.githubusercontent.com/davidwah/reset-seb/main/reset-seb.sh | sudo bash
```

## Daftar File

- `reset-seb.bat` — Script Windows Batch untuk CMD (`%APPDATA%\SafeExamBrowser\SebClientSettings.seb` dan `%PROGRAMDATA%\SafeExamBrowser\SebClientSettings.seb`).
- `reset-seb.ps1` — Script Windows PowerShell untuk menghapus `SebClientSettings.seb`.
- `reset-seb.sh` — Script Bash untuk macOS (`defaults delete` + file `.plist` dan `SebClientSettings.seb`).
- `reset_seb.py` — Script Python 3 lintas platform (Windows & macOS).

## Menjalankan Secara Lokal

- **Windows (PowerShell):**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\reset-seb.ps1
  ```
- **macOS (Bash):**
  ```bash
  chmod +x reset-seb.sh
  ./reset-seb.sh
  ```
- **Lintas Platform (Python 3):**
  ```bash
  python3 reset_seb.py
  ```
