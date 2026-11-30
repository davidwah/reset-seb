#!/usr/bin/env bash
set -u

# Hentikan Safe Exam Browser jika sedang berjalan
if pgrep -xq "Safe Exam Browser"; then
    echo "Menghentikan Safe Exam Browser..."
    killall "Safe Exam Browser" 2>/dev/null || true
    sleep 1
fi

# Hapus preferensi lewat defaults (SEB 2.3+ dan SEB versi lama)
for domain in \
    "org.safeexambrowser.SafeExamBrowser" \
    "org.safeexambrowser.Safe-Exam-Browser"; do
    if defaults read "$domain" >/dev/null 2>&1; then
        defaults delete "$domain" && echo "[TERHAPUS] defaults: $domain"
    fi
done

# Hapus file konfigurasi level user
user_files=(
    "$HOME/Library/Preferences/org.safeexambrowser.SafeExamBrowser.plist"
    "$HOME/Library/Preferences/org.safeexambrowser.Safe-Exam-Browser.plist"
    "$HOME/Library/Preferences/SebClientSettings.seb"
)

for file in "${user_files[@]}"; do
    if [ -e "$file" ]; then
        rm -f "$file" && echo "[TERHAPUS] $file"
    else
        echo "[TIDAK DITEMUKAN] $file"
    fi
done

# Hapus file konfigurasi level sistem (jika ada, perlu sudo)
system_file="/Library/Preferences/SebClientSettings.seb"
if [ -e "$system_file" ]; then
    if [ "$(id -u)" -eq 0 ]; then
        rm -f "$system_file" && echo "[TERHAPUS] $system_file"
    else
        echo "[PERLU SUDO] Jalankan ulang dengan sudo untuk menghapus $system_file"
    fi
else
    echo "[TIDAK DITEMUKAN] $system_file"
fi
