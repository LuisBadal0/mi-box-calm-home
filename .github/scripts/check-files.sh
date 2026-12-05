#!/usr/bin/env bash
# Checks that the files people download are the reviewed ones:
# - every file listed in SHA256SUMS.txt matches its checksum;
# - calm-home.apk's checksum is the same in SHA256SUMS.txt, BUILD-INFO.json,
#   the installer and the setup guides;
# - the PowerShell scripts parse (when pwsh is installed).
# Usage, from the repository root: bash .github/scripts/check-files.sh
set -euo pipefail
cd "$(dirname "$0")/../.."
failures=0
fail() { echo "::error::$*" >&2; failures=$((failures + 1)); }

# SHA256SUMS.txt uses upper-case hashes; sha256sum -c wants lower case.
if ! tr -d '\r' < SHA256SUMS.txt | awk '{ $1 = tolower($1); print $1 "  " $2 }' \
    | sha256sum -c --quiet --strict; then
  fail "A file doesn't match SHA256SUMS.txt. Update the list after reviewing the change."
fi

apk=$(sha256sum calm-home.apk | awk '{ print toupper($1) }')
listed=$(tr -d '\r' < SHA256SUMS.txt | awk '$2 == "calm-home.apk" { print toupper($1) }')
[ "$listed" = "$apk" ] || fail "SHA256SUMS.txt doesn't list calm-home.apk with its checksum"
grep -q "\"SHA256\": \"$apk\"" BUILD-INFO.json || fail "BUILD-INFO.json has a different APK checksum"
grep -q "^\$expectedHash = '$apk'" Install-CalmHome-Unattended.ps1 \
  || fail "Install-CalmHome-Unattended.ps1 expects a different APK checksum"
for doc in README.md FRESH-BOX-SETUP.md REPLICATE-PROMPT.md REPLICATE-NO-PROMPTS.md; do
  # A guide that quotes a 64-character checksum must quote the current one.
  if grep -Eoi '\b[0-9a-f]{64}\b' "$doc" | grep -viq "^$apk$"; then
    fail "$doc quotes an old APK checksum"
  fi
done

if command -v pwsh > /dev/null; then
  for script in Install-CalmHome-Unattended.ps1 launcher/Build-Windows.ps1; do
    SCRIPT="$script" pwsh -NoProfile -Command '
      $tokens = $null; $errors = $null
      $path = (Resolve-Path -LiteralPath $env:SCRIPT).Path
      [void][System.Management.Automation.Language.Parser]::ParseFile($path, [ref]$tokens, [ref]$errors)
      if ($errors) { $errors | ForEach-Object { Write-Output $_.ToString() }; exit 1 }'       || fail "$script doesn't parse"
  done
else
  echo "pwsh not found; skipped the PowerShell parse check" >&2
fi

[ "$failures" -eq 0 ] || exit 1
echo "Files match their checksums."
