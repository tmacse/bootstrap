#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
chrome=${CHROME_BIN:-google-chrome}
if [ -z "${CHROME_BIN:-}" ] && [ "$(uname)" = Darwin ]; then
  chrome='/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
page=$(node -p 'require("url").pathToFileURL("maintenance/smoke.html").href')
for width in 640 767 768 1024; do
  "$chrome" --headless --disable-background-networking --no-first-run \
    --user-data-dir="$tmp/profile-$width" --window-size="$width,800" \
    --virtual-time-budget=4000 --dump-dom "$page" > "$tmp/dom" 2>"$tmp/log" || {
      cat "$tmp/log" >&2
      exit 1
    }
  expected=full
  if [ "$width" -ge 768 ]; then expected=half; fi
  sed -n '/<pre id="result"/,/<\/pre>/p' "$tmp/dom" | sed 's/<[^>]*>//g'
  grep -q "data-status=\"passed\">PASS $expected width" "$tmp/dom" || exit 1
done
