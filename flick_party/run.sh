#!/bin/sh
set -e

OPTIONS=/data/options.json
get() { jq -r --arg k "$1" '.[$k] // ""' "$OPTIONS" 2>/dev/null; }

export HOST="0.0.0.0"
export PORT="8787"
export TMDB_API_KEY="$(get tmdb_api_key)"
export WYZIE_API_KEY="$(get wyzie_api_key)"
export WYZIE_BASE_URL="$(get wyzie_base_url)"
export APP_VERSION="$(get app_version)"

if [ -n "$TMDB_API_KEY" ]; then KEY_STATE="set"; else KEY_STATE="empty"; fi
echo "[flick-party] starting on ${HOST}:${PORT} (tmdb_api_key: ${KEY_STATE})"

exec node /app/server.mjs
