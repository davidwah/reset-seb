#!/usr/bin/env python3
import os
import platform
import subprocess
from pathlib import Path


def remove_file(path: Path) -> None:
    if not path.exists():
        print(f"[TIDAK DITEMUKAN] {path}")
        return
    try:
        path.unlink()
        print(f"[TERHAPUS] {path}")
    except PermissionError:
        print(f"[AKSES DITOLAK] Jalankan sebagai Administrator/sudo untuk menghapus: {path}")
    except OSError as exc:
        print(f"[GAGAL] {path}: {exc}")


def reset_windows() -> None:
    for exe in ("SafeExamBrowser.exe", "SafeExamBrowser.Client.exe"):
        subprocess.run(
            ["taskkill", "/F", "/IM", exe],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )

    targets = []
    if appdata := os.environ.get("APPDATA"):
        targets.append(Path(appdata) / "SafeExamBrowser" / "SebClientSettings.seb")
    if programdata := os.environ.get("PROGRAMDATA"):
        targets.append(Path(programdata) / "SafeExamBrowser" / "SebClientSettings.seb")

    for target in targets:
        remove_file(target)


def reset_macos() -> None:
    subprocess.run(
        ["killall", "Safe Exam Browser"],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    domains = (
        "org.safeexambrowser.SafeExamBrowser",
        "org.safeexambrowser.Safe-Exam-Browser",
    )
    for domain in domains:
        check = subprocess.run(
            ["defaults", "read", domain],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        if check.returncode == 0:
            res = subprocess.run(["defaults", "delete", domain], capture_output=True, text=True)
            if res.returncode == 0:
                print(f"[TERHAPUS] defaults: {domain}")
            else:
                print(f"[GAGAL] defaults {domain}: {res.stderr.strip()}")

    home = Path.home()
    targets = [
        home / "Library" / "Preferences" / "org.safeexambrowser.SafeExamBrowser.plist",
        home / "Library" / "Preferences" / "org.safeexambrowser.Safe-Exam-Browser.plist",
        home / "Library" / "Preferences" / "SebClientSettings.seb",
        Path("/Library/Preferences/SebClientSettings.seb"),
    ]
    for target in targets:
        remove_file(target)


def main() -> None:
    system = platform.system()
    if system == "Windows":
        reset_windows()
    elif system == "Darwin":
        reset_macos()
    else:
        print(f"OS tidak didukung: {system}. Script ini hanya untuk Windows dan macOS.")


if __name__ == "__main__":
    main()
