#!/usr/bin/env bash
# Push every sitemap URL to IndexNow (Bing, Yandex, Seznam, Naver → also feeds Copilot/ChatGPT search).
# Run after each deploy:  ./scripts/indexnow.sh
set -euo pipefail
HOST="www.prayerseed.app"
KEY=$(ls [0-9a-f]*.txt | head -1 | sed 's/\.txt$//')
URLS=$(grep -o "<loc>[^<]*" sitemap.xml | sed 's/<loc>//' | python3 -c 'import sys,json; print(json.dumps([l.strip() for l in sys.stdin if l.strip()]))')
curl -s -o /dev/null -w "IndexNow → HTTP %{http_code}\n" -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json; charset=utf-8" \
  -d "{\"host\":\"$HOST\",\"key\":\"$KEY\",\"keyLocation\":\"https://$HOST/$KEY.txt\",\"urlList\":$URLS}"
