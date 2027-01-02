#!/bin/bash
# comment.sh <file>: one comment for the plan in the pull request $PR. It is found by its title, because other workflows write with the same name.
set -euo pipefail
id=$(gh api --paginate "repos/$GH_REPO/issues/$PR/comments" --jq '.[] | select(.user.login == "github-actions[bot]" and (.body | startswith("### Plan for production"))) | .id' | head -1)
if [ -n "$id" ]; then
  gh api --method PATCH "repos/$GH_REPO/issues/comments/$id" --field body=@"$1" --silent
else
  gh pr comment "$PR" --body-file "$1"
fi
