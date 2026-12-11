#!/usr/bin/env bash
DIR="$(cd "$(dirname "$0")" && pwd)"
URL="file://$DIR/index.html"
if command -v google-chrome >/dev/null 2>&1; then
  google-chrome --app="$URL" --start-maximized &
elif command -v chromium >/dev/null 2>&1; then
  chromium --app="$URL" --start-maximized &
elif [ -d "/Applications/Google Chrome.app" ]; then
  open -a "Google Chrome" --args --app="$URL"
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "$DIR/index.html" &
else
  open "$DIR/index.html"
fi
