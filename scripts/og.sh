#!/bin/sh
# Renderuje og.png i apple-touch-icon.png z plików HTML w scripts/ (potrzebny Google Chrome).
cd "$(dirname "$0")/.."
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 --virtual-time-budget=8000 \
  --window-size=1200,630 --screenshot="$PWD/og.png" "file://$PWD/scripts/og.html"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 --virtual-time-budget=2000 \
  --window-size=180,180 --screenshot="$PWD/apple-touch-icon.png" "file://$PWD/scripts/icon.html"
