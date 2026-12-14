#!/usr/bin/env bash
# Syntax-checks the inline <script> block in index.html. Run from the repo root.
set -euo pipefail
tmp="$(mktemp -d)"
sed -n '/^<script>$/,/^<\/script>$/p' index.html | sed '1d;$d' > "$tmp/app.js"
if [ ! -s "$tmp/app.js" ]; then
  echo "Could not find the inline <script> block in index.html" >&2
  exit 1
fi
node --check "$tmp/app.js"
echo "index.html script syntax OK ($(wc -l < "$tmp/app.js") lines)"
