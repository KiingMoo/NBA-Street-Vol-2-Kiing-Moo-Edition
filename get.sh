#!/bin/bash
# Kiing's Court 2026 Remaster - one-line installer for Mac, Linux and Steam Deck.
# Downloads the right installer straight from this project's GitHub release and opens it.
# Files downloaded this way are not flagged by macOS, so there are no "unverified developer" warnings.
set -e
BASE="https://github.com/KiingMoo/NBA-Street-Vol-2-Kiing-Moo-Edition/releases/latest/download"
DEST="$HOME/KiingsCourt"
mkdir -p "$DEST"; cd "$DEST"
case "$(uname -s)" in
  Darwin)
    echo "Downloading Kiing's Court for Mac (about 50 MB)..."
    curl -fL --progress-bar -o KiingsCourt-Mac.zip "$BASE/KiingsCourt-Mac.zip"
    rm -rf KiingsCourt-Mac; unzip -oq KiingsCourt-Mac.zip; rm -f KiingsCourt-Mac.zip
    chmod +x KiingsCourt-Mac/KiingsCourt.app/Contents/MacOS/KiingsCourt
    xattr -dr com.apple.quarantine KiingsCourt-Mac 2>/dev/null || true
    echo "Opening the installer..."
    open KiingsCourt-Mac/KiingsCourt.app
    ;;
  Linux)
    echo "Downloading Kiing's Court for Linux / Steam Deck (about 25 MB)..."
    curl -fL --progress-bar -o KiingsCourt-Linux.tar.gz "$BASE/KiingsCourt-Linux.tar.gz"
    rm -rf KiingsCourt-Linux; tar -xzf KiingsCourt-Linux.tar.gz; rm -f KiingsCourt-Linux.tar.gz
    chmod +x KiingsCourt-Linux/KiingsCourt
    echo "Opening the installer..."
    nohup KiingsCourt-Linux/KiingsCourt >/dev/null 2>&1 &
    ;;
  *)
    echo "This line is for Mac and Linux. On Windows use the PowerShell line from the README."
    exit 1
    ;;
esac
