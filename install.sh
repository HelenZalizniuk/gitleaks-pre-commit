#!/usr/bin/env sh
set -eu

REPO_RAW_BASE="https://raw.githubusercontent.com/HelenZalizniuk/gitleaks-pre-commit/main"
HOOK_DIR="$(git rev-parse --git-path hooks)"
HOOK_PATH="${HOOK_DIR}/pre-commit"

mkdir -p "$HOOK_DIR"
curl -sSL "${REPO_RAW_BASE}/pre-commit" -o "$HOOK_PATH"
curl -sSL "${REPO_RAW_BASE}/.gitleaks.toml" -o "${HOOK_DIR}/.gitleaks.toml"
chmod +x "$HOOK_PATH"
git config hooks.gitleaks true

echo "✅ gitleaks pre-commit hook and .gitleaks.toml installed to ${HOOK_DIR} and enabled (hooks.gitleaks=true)."
