#!/bin/zsh
# Installs the latest AirPointer release into /Applications (or ~/Applications) and opens it.
set -euo pipefail
repo="rishikrrontala-bot/airpointer"

[[ "$(uname -m)" == arm64 ]] || { echo "AirPointer needs a Mac with Apple silicon (M1 or later)."; exit 1; }
if pgrep -xq AirPointer; then
    echo "AirPointer is running. Quit it from its menu bar icon first, then run this again."
    exit 1
fi

apps=/Applications
[[ -w "$apps" ]] || { apps="$HOME/Applications"; mkdir -p "$apps"; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
echo "Downloading AirPointer..."
curl -fL --progress-bar "https://github.com/$repo/releases/latest/download/AirPointer.zip" -o "$tmp/AirPointer.zip"
ditto -x -k "$tmp/AirPointer.zip" "$tmp"

rm -rf "$apps/AirPointer.app"
ditto "$tmp/AirPointer.app" "$apps/AirPointer.app"
xattr -dr com.apple.quarantine "$apps/AirPointer.app" 2>/dev/null || true

echo "Installed to $apps/AirPointer.app. Opening it..."
open "$apps/AirPointer.app"
