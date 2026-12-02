#!/usr/bin/env bash
# Print an HTML file to PDF with headless Chrome and print its page count.
# Usage: count-pages.sh <file.html> [output.pdf]
# The PDF goes to a temp file unless an output path is given.
set -euo pipefail

html="${1:?usage: count-pages.sh <file.html> [output.pdf]}"
pdf="${2:-$(mktemp -t cheatsheet).pdf}"
[ -f "$html" ] || { echo "no such file: $html" >&2; exit 2; }

chrome=""
for c in \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Chromium.app/Contents/MacOS/Chromium" \
  google-chrome google-chrome-stable chromium chromium-browser; do
  if [ -x "$c" ] || command -v "$c" >/dev/null 2>&1; then chrome="$c"; break; fi
done
[ -n "$chrome" ] || { echo "Chrome not found. Fall back to Playwright: page.pdf() and count pages." >&2; exit 3; }

abs="$(cd "$(dirname "$html")" && pwd)/$(basename "$html")"
"$chrome" --headless --disable-gpu --no-pdf-header-footer --print-to-pdf="$pdf" "file://$abs" >/dev/null 2>&1

# Count /Type /Page objects (not /Pages) in the PDF.
pages="$(LC_ALL=C grep -aoE '/Type ?/Page([^s]|$)' "$pdf" | wc -l | tr -d ' ')"
echo "$pages pages · $pdf"
