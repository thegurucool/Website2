#!/bin/sh
# Prints the public URLs of pages that changed between two commits.
#
#   scripts/indexnow-changed-urls.sh BASE_SHA HEAD_SHA
#
# Each changed .html file is mapped to the URL in its own
# <link rel="canonical"> tag, and only URLs listed in sitemap.xml are kept,
# so drafts, duplicates and the login page are never submitted.
set -e
cd "$(dirname "$0")/.."
BASE=$1
HEAD=$2

SITEMAP=$(grep -o '<loc>[^<]*' sitemap.xml | sed 's/<loc>//')

git diff --name-only --diff-filter=AMR "$BASE" "$HEAD" -- '*.html' | while read -r f; do
  [ -f "$f" ] || continue
  url=$(grep -o 'rel="canonical" href="[^"]*"' "$f" | head -1 | sed 's/.*href="//; s/"$//')
  [ -n "$url" ] || continue
  if printf '%s\n' "$SITEMAP" | grep -qxF "$url"; then
    echo "$url"
  fi
done | sort -u
