#!/usr/bin/env sh
set -eu

REPO_RAW_URL="https://raw.githubusercontent.com/HelenZalizniuk/gitleaks-pre-commit/main/pre-commit"
HOOK_DIR="$(git rev-parse --git-path hooks)"
HOOK_PATH="${HOOK_DIR}/pre-commit"

mkdir -p "$HOOK_DIR"
curl -sSL "$REPO_RAW_URL" -o "$HOOK_PATH"
chmod +x "$HOOK_PATH"
git config hooks.gitleaks true

echo "✅ gitleaks pre-commit hook installed to ${HOOK_PATH} and enabled (hooks.gitleaks=true)."
