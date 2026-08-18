#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
demo_file="$repo_root/demo_leaked_credentials.py"
pre_commit="$repo_root/.venv/bin/pre-commit"

if [[ ! -x "$pre_commit" ]]; then
  echo "pre-commit is not installed. Run 'make install' first." >&2
  exit 2
fi

if [[ -e "$demo_file" ]]; then
  echo "$demo_file already exists; refusing to overwrite it." >&2
  exit 2
fi

cleanup() {
  git -C "$repo_root" restore --staged --quiet -- "$demo_file" 2>/dev/null || true
  rm -f "$demo_file"
}
trap cleanup EXIT

printf 'AWS_ACCESS_KEY_ID = "AKIA%s"\n' 'QWERTYUIOPASDFGH' > "$demo_file"
git -C "$repo_root" add "$demo_file"

echo "Staged a file containing a fake AWS access key."
echo "Running the Gitleaks pre-commit hook..."
echo

set +e
"$pre_commit" run gitleaks --hook-stage pre-commit
status=$?
set -e

echo
if [[ $status -eq 0 ]]; then
  echo "ERROR: Gitleaks did not block the fake credential." >&2
  exit 1
fi

echo "SUCCESS: Gitleaks rejected the staged secret, so git commit would be blocked."
