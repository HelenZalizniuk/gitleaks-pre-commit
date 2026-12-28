# gitleaks pre-commit hook

A lightweight Git pre-commit hook that scans staged changes for hardcoded secrets using gitleaks ([https://github.com/gitleaks/gitleaks](https://github.com/gitleaks/gitleaks)).

## Features
- Blocks commits containing leaked secrets (e.g., API keys, Telegram bot tokens).
- Automatically installs gitleaks on Linux and macOS if missing.
- Toggleable via git config.
- One-line installation via curl | sh.

## Installation

Run inside any Git repository:

    curl -sSL [https://raw.githubusercontent.com/HelenZalizniuk/gitleaks-pre-commit/main/install.sh](https://raw.githubusercontent.com/HelenZalizniuk/gitleaks-pre-commit/main/install.sh) | sh

## Configuration

Enable / disable the hook per repository:

    # Enable (default)
    git config hooks.gitleaks true

    # Disable
    git config hooks.gitleaks false

## Verification (Telegram Bot Token Example)

1. Stage a file with a fake Telegram bot token format:

       echo 'TELE_TOKEN="123456789:ABCdefGHIjklMNOpqrsTUVwxyz123456789"' > test_secret.txt
       git add test_secret.txt
       git commit -m "test secret detection"

2. The commit will be rejected by gitleaks with rule telegram-bot-api-token.
3. Clean up the test file:

       git reset HEAD test_secret.txt
       rm test_secret.txt
