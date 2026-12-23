#!/bin/sh
# Tells IndexNow (Bing, Yandex, Seznam, Naver and others) that pages on
# thegurucool.ai have changed, so they recrawl them straight away.
#
#   scripts/indexnow.sh                 submit every URL in sitemap.xml
#   scripts/indexnow.sh URL [URL ...]   submit only these URLs
#
# The key file must be live at https://thegurucool.ai/$KEY.txt
# The GitHub Action in .github/workflows/indexnow.yml runs this after each deploy.
set -e
cd "$(dirname "$0")/.."
KEY=d2d3f730469c221839dba9b2fa37e522
HOST=thegurucool.ai

if [ "$#" -gt 0 ]; then
  LIST=$(printf '%s\n' "$@")
else
  LIST=$(grep -o '<loc>[^<]*' sitemap.xml | sed 's/<loc>//')
fi

if [ -z "$LIST" ]; then
  echo "IndexNow: no URLs to submit"
  exit 0
fi

echo "IndexNow: submitting $(printf '%s\n' "$LIST" | wc -l | tr -d ' ') URL(s)"
printf '%s\n' "$LIST" | sed 's/^/  /'

URLS=$(printf '%s\n' "$LIST" | sed 's/.*/"&"/' | paste -sd, -)
CODE=$(curl -sS -o /tmp/indexnow-response.txt -w '%{http_code}' -X POST https://api.indexnow.org/indexnow \
  -H 'Content-Type: application/json; charset=utf-8' \
  -d "{\"host\":\"$HOST\",\"key\":\"$KEY\",\"keyLocation\":\"https://$HOST/$KEY.txt\",\"urlList\":[$URLS]}")
echo "IndexNow HTTP $CODE"
case "$CODE" in
  200|202) exit 0 ;;
  *) cat /tmp/indexnow-response.txt 2>/dev/null; exit 1 ;;
esac
