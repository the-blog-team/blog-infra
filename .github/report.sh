#!/bin/bash
# report.sh <saved plan> <title>: the plan as text for people, without the number of the account. Run it from the folder of the environment.
set -euo pipefail
echo "### $2"
if [ ! -s "$1" ]; then
  echo "There is no plan: it failed. The reason is in [the log]($GITHUB_SERVER_URL/$GITHUB_REPOSITORY/actions/runs/$GITHUB_RUN_ID)."
  exit 0
fi
text=$(tofu show -no-color "$1" | sed "s/$ACCOUNT/***/g")
echo "**$(grep -E '^(Plan:|No changes)' <<< "$text")**"
echo
echo '```text'
head -c 60000 <<< "$text"
echo '```'
