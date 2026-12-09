#!/bin/bash
# HexClipboard.app'i derler, yerel (ad-hoc) olarak imzalar ve /Applications'a kurar.
#   ./build.sh               → derle + kur
#   ./build.sh --no-install  → yalnızca derle
#   ./build.sh --test        → test sürümü (build-test/, otomatik testler dahil; kurulmaz)
#   ./build.sh --dmg         → derle + dist/HexClipboard.dmg kurulum dosyasını hazırla (kurmaz)
set -euo pipefail
cd "$(dirname "$0")"
MODE="${1:-}"
FLAGS=()
OUT="build"
if [[ "$MODE" == "--test" ]]; then FLAGS=(-D HEXTEST); OUT="build-test"; fi
APP="$OUT/HexClipboard.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
xcrun swiftc -O ${FLAGS[@]+"${FLAGS[@]}"} -target arm64-apple-macos14.0 -o "$APP/Contents/MacOS/HexClipboard" Sources/*.swift
cp Info.plist "$APP/Contents/Info.plist"
[[ -f Resources/AppIcon.icns ]] && cp Resources/AppIcon.icns "$APP/Contents/Resources/AppIcon.icns"
# Kalıcı yerel imza: bu Mac'te "Hex Dev" anahtar zinciri varsa onunla imzala (izinler her derlemede sıfırlanmaz).
# Yoksa (ör. GitHub'dan indiren biri) ad-hoc imzayla devam eder.
HEXKC="$HOME/Library/Application Support/HexSigning/hex-signing.keychain-db"
if [[ -f "$HEXKC" ]]; then
  security unlock-keychain -p "$(cat "$(dirname "$HEXKC")/keychain-password")" "$HEXKC"
  SIGN=(--keychain "$HEXKC" --sign "Hex Dev")
else
  SIGN=(--sign - -r='designated => identifier "local.hexclipboard.app"')
fi
codesign --force "${SIGN[@]}" "$APP"
echo "Derlendi: $(pwd)/$APP"

if [[ "$MODE" == "--test" || "$MODE" == "--no-install" ]]; then exit 0; fi

if [[ "$MODE" == "--dmg" ]]; then
  STAGE="$(mktemp -d)"
  cp -R "$APP" "$STAGE/"
  # Dağıtılan kopya ad-hoc imzalı: yerel "Hex Dev" sertifikası başka Mac'lerde güvenilir değil.
  codesign --force --sign - -r='designated => identifier "local.hexclipboard.app"' "$STAGE/HexClipboard.app"
  ln -s /Applications "$STAGE/Applications"
  mkdir -p dist
  rm -f dist/HexClipboard.dmg
  hdiutil create -volname "HexClipboard" -srcfolder "$STAGE" -ov -format UDZO dist/HexClipboard.dmg >/dev/null
  rm -rf "$STAGE"
  echo "Kurulum dosyası: $(pwd)/dist/HexClipboard.dmg"
  exit 0
fi

pkill -x HexClipboard 2>/dev/null || true
rm -rf /Applications/HexClipboard.app
cp -R "$APP" /Applications/HexClipboard.app
echo "Kuruldu: /Applications/HexClipboard.app"
