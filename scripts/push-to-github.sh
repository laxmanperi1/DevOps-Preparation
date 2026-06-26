#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${REPO_NAME:-DevOps-Preparation}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> DevOps Preparation — publish to GitHub"
echo "    Repo name: ${REPO_NAME}"
echo ""

cd "${ROOT}"

if [[ ! -d .git ]]; then
  git init -b main
fi

git add .
if git diff --cached --quiet; then
  echo "Nothing new to commit."
else
  git commit -m "Initial commit: DevOps interview preparation hub"
fi

echo "==> Checking GitHub auth..."
gh auth status

echo "==> Creating GitHub repository..."
gh repo create "${REPO_NAME}" \
  --public \
  --description "DevOps interview preparation — Q&A, study plan, cheat sheets" \
  --source=. \
  --remote=origin \
  --push 2>/dev/null || git push -u origin main

echo ""
echo "Done!"
echo "  https://github.com/laxmanperi1/${REPO_NAME}"
