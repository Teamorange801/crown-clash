#!/usr/bin/env bash
# Crown Clash — one-command local stack for going live from your PC:
#   ./start-live.sh
# starts the game page server (port 8000) and the tiklive TikTok connector
# (port 8080), then prints the URLs. Stop with Ctrl+C / kill the processes.
set -u
cd "$(dirname "$0")"

echo "👑 Crown Clash local stack"
echo "   Game page : http://localhost:8000/index.html"
echo "   Tiklive   : http://127.0.0.1:8080/  (enter your TikTok @username there)"

# game page server
if curl -s -o /dev/null http://127.0.0.1:8000/index.html; then
  echo "✓ game server already on :8000"
else
  nohup python3 -m http.server 8000 >/tmp/crown-clash-server.log 2>&1 &
  echo "✓ game server started (:8000, log /tmp/crown-clash-server.log)"
fi

# tiklive connector (try, in order: npx, a local manual install)
if curl -s -o /dev/null http://127.0.0.1:8080/api/health; then
  echo "✓ tiklive already on :8080"
elif command -v npx >/dev/null 2>&1; then
  nohup npx -y tiklive --allow-origin http://localhost:8000 >/tmp/tiklive.log 2>&1 &
  echo "✓ tiklive starting via npx (:8080, log /tmp/tiklive.log)"
elif [ -f /tmp/opencode/tiklive-pkg/package/dist/bin.mjs ]; then
  (cd /tmp/opencode/tiklive-pkg/package && nohup node dist/bin.mjs --allow-origin http://localhost:8000 >/tmp/tiklive.log 2>&1 &)
  echo "✓ tiklive starting from local install (:8080, log /tmp/tiklive.log)"
else
  echo "⚠ tiklive not found — install Node 22+ (https://nodejs.org) then run:"
  echo "    npx tiklive --allow-origin http://localhost:8000"
fi

echo
echo "Next: OBS/LIVE Studio → Browser Source http://localhost:8000/index.html?clean=1 (1080x1920),"
echo "then in the game panel press 🎮 → tiklive server preset → 🔌 Connect. See README §3."
