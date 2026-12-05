#!/usr/bin/env bash
# Keeps every skill self-contained: copies shared/ files into each skill and the
# overview template to the demo page.
#   scripts/build.sh          sync the copies
#   scripts/build.sh --check  fail if any copy is out of date (CI)
#   scripts/build.sh --zip    sync, then build one ZIP per skill in dist/ (release)
set -euo pipefail
cd "$(dirname "$0")/.."

needs() { case "$1" in year-overview) echo "plan-shape.md" ;; *) echo "science.md plan-shape.md" ;; esac; }
pairs() {
  for dir in skills/*/; do
    name=$(basename "$dir")
    for f in $(needs "$name"); do echo "shared/$f skills/$name/references/$f"; done
  done
  echo "skills/year-overview/assets/year-overview.html docs/demo.html"
}

mode=${1:-sync}
stale=0
while read -r src dst; do
  if [ "$mode" = "--check" ]; then
    cmp -s "$src" "$dst" || { echo "Out of date: $dst (run scripts/build.sh)"; stale=1; }
  else
    mkdir -p "$(dirname "$dst")"; cp "$src" "$dst"
  fi
done < <(pairs)
[ "$mode" = "--check" ] && exit "$stale"

if [ "$mode" = "--zip" ]; then
  rm -rf dist && mkdir dist
  for dir in skills/*/; do
    name=$(basename "$dir")
    (cd skills && zip -qr "../dist/$name.zip" "$name" -x '*.DS_Store')
  done
  ls dist
fi
