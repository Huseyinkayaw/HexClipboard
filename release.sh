#!/bin/bash
# Dağıtım sürümü: derler, "Hex Dev" imzasını doğrular, release/HexClipboard.dmg üretir, README'deki SHA-256'yı günceller.
# Dağıtılan uygulama bu Mac'teki kalıcı "Hex Dev" sertifikasıyla imzalanır: güncellemelerde imza kimliği aynı kalır,
# böylece kullanıcıların verdiği izinler (Erişilebilirlik, Ekran Kaydı, Kamera…) her sürümde sıfırlanmaz.
set -euo pipefail
cd "$(dirname "$0")"
NAME=HexClipboard
APP="build/HexClipboard.app"
HEXDEV_LEAF="c97f808594e8c4aa3b70a6aa2496d193e0a9a743"

./build.sh --no-install

# İmza doğrulaması: geçici (ad-hoc) imzalı bir sürüm asla dağıtılmasın.
codesign --verify --strict --deep "$APP"
if ! codesign -d -r- "$APP" 2>&1 | grep -q "certificate leaf = H\"$HEXDEV_LEAF\""; then
  echo "HATA: $APP \"Hex Dev\" ile imzalı değil — dağıtım durduruldu." >&2
  exit 1
fi

STAGE="$(mktemp -d)"
cp -R "$APP" "$STAGE/"
ln -s /Applications "$STAGE/Applications"
mkdir -p release
OLD=""
[[ -f "release/$NAME.dmg" ]] && OLD="$(shasum -a 256 "release/$NAME.dmg" | cut -d' ' -f1)"
rm -f "release/$NAME.dmg"
hdiutil create -volname "$NAME" -srcfolder "$STAGE" -ov -format UDZO -quiet "release/$NAME.dmg"
rm -rf "$STAGE"
hdiutil verify -quiet "release/$NAME.dmg"
NEW="$(shasum -a 256 "release/$NAME.dmg" | cut -d' ' -f1)"
if [[ -n "$OLD" && "$OLD" != "$NEW" ]] && grep -q "$OLD" README.md; then
  sed -i '' "s/$OLD/$NEW/g" README.md
fi
echo "Hazır: $(pwd)/release/$NAME.dmg  SHA-256 $NEW"
