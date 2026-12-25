#!/usr/bin/env bash
# Check that a built site is complete. Usage: bin/check-site.sh [folder]
# It does not compare contents or order, which differ a little between builds.
set -euo pipefail

site=${1:-docs}

# The full build had 904 files on 2026-12-25. A floor of 850 leaves room to
# remove a few dozen on purpose but catches a lost book or section. If the site
# shrinks for a good reason, lower this number.
floor=850

failed=0
for page in \
  index.html \
  first-lines/index.html \
  book/tulips-and-chimneys/index.html \
  book/tulips-and-chimneys/poem/amores-viii/index.html \
  downloads/poems.csv \
  downloads/poems.json \
  sitemap.xml \
  robots.txt \
  CNAME; do
  if [ ! -s "$site/$page" ]; then
    echo "Missing or empty: $site/$page" >&2
    failed=1
  fi
done

count=$(find "$site" -type f | wc -l)
if [ "$count" -lt "$floor" ]; then
  echo "Only $count files in $site, expected at least $floor" >&2
  failed=1
fi

[ "$failed" -eq 0 ] && echo "Site looks complete: $count files."
exit "$failed"
