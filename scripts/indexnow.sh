#!/bin/sh
# Pings IndexNow (Bing, Yandex, Seznam, Naver) with every URL in sitemap.xml.
# Run after a deploy, once the key file is live at https://thegurucool.ai/d2d3f730469c221839dba9b2fa37e522.txt
set -e
cd "$(dirname "$0")/.."
KEY=d2d3f730469c221839dba9b2fa37e522
URLS=$(grep -o '<loc>[^<]*' sitemap.xml | sed 's/<loc>//' | sed 's/.*/"&"/' | paste -sd, -)
curl -sS -o /dev/null -w "IndexNow HTTP %{http_code}\n" -X POST https://api.indexnow.org/indexnow \
  -H 'Content-Type: application/json; charset=utf-8' \
  -d "{\"host\":\"thegurucool.ai\",\"key\":\"$KEY\",\"keyLocation\":\"https://thegurucool.ai/$KEY.txt\",\"urlList\":[$URLS]}"
