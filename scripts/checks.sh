#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
log=$(mktemp "${TMPDIR:-/tmp}/checks.XXXXXX")
trap 'rm -f "$log"' EXIT

step() {
  local name=$1 began=$SECONDS rc=0
  shift
  "$@" >"$log" 2>&1 </dev/null || rc=$?
  if [ "$rc" -eq 0 ]; then
    grep '^Warning: ' "$log" || true
    echo "ok    $((SECONDS - began))s  $name"
    return 0
  fi
  cat "$log"
  echo "FAIL  $((SECONDS - began))s  $name: $*"
  [ "$rc" -ne 127 ] || exit 2
  exit 1
}

for tool in node lua5.1; do
  if ! command -v "$tool" >/dev/null; then
    echo "checks: $tool is missing" >&2
    exit 2
  fi
done

step workflow-governance node ci/verify-workflow-governance.mjs
step release-state node ci/verify-release-state.mjs
step version-mirrors node ci/sync-release-version.mjs --check
step dependency-archive node ci/verify-dependency-archive.mjs
step ci-tests node --test ci/test/*.test.mjs
step web-js-syntax node ci/check-web-js-syntax.mjs
step lua-tests lua5.1 ci/test/lua/run.lua
echo "passed in ${SECONDS}s"
