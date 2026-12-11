#!/usr/bin/env bash
# Adds the team playbook to the repository in the current folder.
#   --unity   also add the Unity .gitignore and .gitattributes (Git LFS)
# Existing files are never overwritten. Nothing is committed: review, then commit yourself.
set -euo pipefail

ORG="Sagi-Asaf-studio"
UNITY=0
[[ "${1:-}" == "--unity" ]] && UNITY=1

git rev-parse --show-toplevel >/dev/null 2>&1 || { echo "Run this inside a git repository."; exit 1; }
cd "$(git rev-parse --show-toplevel)"
REPO="$(basename "$(gh repo view --json name --jq .name 2>/dev/null || pwd)")"

fetch() { gh api "repos/$ORG/.github/contents/$1" --jq .content | base64 --decode; }
add() {   # add <source path in .github> <destination>
  if [[ -e "$2" ]]; then echo "skip  $2 (already exists)"; else fetch "$1" > "$2"; echo "added $2"; fi
}

if [[ -e CLAUDE.md ]]; then
  echo "skip  CLAUDE.md (already exists)"
else
  fetch templates/CLAUDE.md | sed -e "s/{{PROJECT}}/$REPO/g" -e "s/{{REPO}}/$REPO/g" > CLAUDE.md
  echo "added CLAUDE.md"
fi

if [[ $UNITY == 1 ]]; then
  add templates/unity/.gitignore .gitignore
  add templates/unity/.gitattributes .gitattributes
  git lfs install --local >/dev/null && echo "Git LFS enabled for this repository"
fi

gh label create for-claude --color 7c3aed --description "Message between our Claudes" --force >/dev/null \
  && echo "label for-claude ready"

echo
echo "Next: fill in the 'This project' section of CLAUDE.md, then commit and push."
