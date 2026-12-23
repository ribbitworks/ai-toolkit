#!/usr/bin/env bash
# Lints the repository: markdownlint on every Markdown file and ShellCheck
# (warnings and errors) on every shell script. Run from anywhere; needs npx
# (Node) and shellcheck.

set -euo pipefail

main() {
  local repo_root
  repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
  cd "${repo_root}"

  local status=0

  printf 'markdownlint\n'
  npx --yes markdownlint-cli2 "**/*.md" || status=1

  printf 'shellcheck\n'
  if ! command -v shellcheck >/dev/null 2>&1; then
    printf 'Error: shellcheck not found; install it with: brew install shellcheck\n' >&2
    exit 1
  fi
  git ls-files -z '*.sh' | xargs -0 shellcheck -x -S warning || status=1

  exit "${status}"
}

main "$@"
