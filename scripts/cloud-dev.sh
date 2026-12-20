#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_dir"

export PNPM_HOME="${PNPM_HOME:-/workspace/.pnpm-home}"
export npm_config_cache="${npm_config_cache:-/tmp/trainers-audit-npm-cache}"
pnpm_store="/tmp/trainers-audit-pnpm-store"

mkdir -p "$PNPM_HOME" "$npm_config_cache" "$pnpm_store"

pnpm=(npx --yes pnpm@9.15.9)
CI=true "${pnpm[@]}" install --frozen-lockfile --store-dir "$pnpm_store"
exec ./node_modules/.bin/vite --host 0.0.0.0 --port 5173 --strictPort
