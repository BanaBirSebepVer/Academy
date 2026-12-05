#!/usr/bin/env bash
# ==============================================================================
# Academy Starter - Local Development & Build Runner
# Usage:
#   ./serve.sh           -> Start live-reload server at http://localhost:4000
#   ./serve.sh --build   -> Build static site into ./_site with local settings
# ==============================================================================
set -e

if [ -d "$HOME/.rbenv/shims" ]; then
  export PATH="$HOME/.rbenv/shims:$PATH"
fi

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$BASE_DIR"

LOCAL_THEME_DIR="${ACADEMY_THEME_PATH:-$(cd "$BASE_DIR/.." && pwd)/Academy}"
if [ -f "$LOCAL_THEME_DIR/scripts/bundle_js.py" ]; then
  echo "[INFO] Local academy-theme detected at: $LOCAL_THEME_DIR"
  python3 "$LOCAL_THEME_DIR/scripts/bundle_js.py" --root "$LOCAL_THEME_DIR"
fi

CONFIGS="_config.yml"
if [ -f "_config-local.yml" ]; then
  CONFIGS="${CONFIGS},_config-local.yml"
  echo "[INFO] Applying local config overrides: _config-local.yml"
fi

if [ "${1:-}" = "--build" ]; then
  shift
  echo "[INFO] Building Jekyll site locally (${CONFIGS})..."
  bundle exec jekyll build --config "${CONFIGS}" "$@"
else
  echo "[INFO] Starting Jekyll server at http://localhost:4000 (${CONFIGS})..."
  bundle exec jekyll serve --config "${CONFIGS}" --livereload "$@"
fi
