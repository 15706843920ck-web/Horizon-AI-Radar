#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
UV="$PROJECT_DIR/.tools/bin/uv"

if [[ ! -x "$UV" ]]; then
  echo "Missing project-local uv: $UV" >&2
  echo "Install uv first: https://docs.astral.sh/uv/getting-started/installation/" >&2
  exit 1
fi

cd "$PROJECT_DIR"
export UV_CACHE_DIR="$PROJECT_DIR/.uv/cache"

if ! grep -Eq '^DEEPSEEK_API_KEY=.+$' .env; then
  echo "DEEPSEEK_API_KEY is empty in $PROJECT_DIR/.env" >&2
  echo "Create a key at https://platform.deepseek.com/api_keys and paste it after DEEPSEEK_API_KEY=" >&2
  exit 1
fi

exec "$UV" run horizon --hours "${1:-24}"
