#!/usr/bin/env bash
# AvaStack pre-publish scan: fail if anything private-looking is in the repo.
# Generic patterns only. For personal names/handles, put them one per line in
# .private-denylist (gitignored) and they will be checked too, without ever
# being committed themselves.
set -u
cd "$(dirname "$0")/.." || exit 2
fail=0

patterns=(
  '[A-Za-z0-9._%+-]+@(gmail|yahoo|outlook|hotmail)\.com'   # personal emails
  '(ghp|gho|github_pat)_[A-Za-z0-9_]{20,}'                # GitHub tokens
  'sk-[A-Za-z0-9]{20,}'                                   # API keys
  'AKIA[0-9A-Z]{16}'                                      # AWS keys
  '-----BEGIN [A-Z ]*PRIVATE KEY-----'                    # private keys
  '(password|passwd|secret|token)[[:space:]]*[:=][[:space:]]*[^[:space:]<[]' # assigned secrets
)

for p in "${patterns[@]}"; do
  hits=$(grep -RInE "$p" . --exclude-dir=.git --exclude=check-private.sh 2>/dev/null)
  if [ -n "$hits" ]; then
    echo "FAIL pattern: $p"
    echo "$hits"
    fail=1
  fi
done

if [ -f .private-denylist ]; then
  while IFS= read -r term; do
    [ -z "$term" ] && continue
    hits=$(grep -RInF "$term" . --exclude-dir=.git --exclude=.private-denylist 2>/dev/null)
    if [ -n "$hits" ]; then
      echo "FAIL denylist term found (term not printed)"
      echo "$hits" | cut -d: -f1,2
      fail=1
    fi
  done < .private-denylist
fi

# Media should be published deliberately, never by accident.
media=$(find . -path ./.git -prune -o -type f \( -iname '*.mp4' -o -iname '*.mov' -o -iname '*.mp3' -o -iname '*.wav' \) -print)
if [ -n "$media" ]; then
  echo "FAIL media files present:"
  echo "$media"
  fail=1
fi

if [ "$fail" -eq 0 ]; then
  echo "PASS: no private-looking content found."
fi
exit "$fail"
