#!/usr/bin/env bash
# Ermittelt die neueste CrossInk-Version und die eigene Versionsnummer.
# 2.1.0 wird zu 2.1.0.<REVISION>; eine vierstellige 2.1.0.3 zu 2.1.0.<300 + REVISION>.
set -euo pipefail
revision=$(tr -d '[:space:]' < REVISION)
[[ "$revision" =~ ^[1-9][0-9]?$ ]] || { echo "REVISION muss 1 bis 99 sein"; exit 1; }
upstream=$(gh release view --repo uxjulia/CrossInk --json tagName --jq .tagName)
[[ "$upstream" =~ ^v([0-9]+\.[0-9]+\.[0-9]+)(\.([0-9]+))?$ ]] || { echo "Unerwartete Version: $upstream"; exit 1; }
version="${BASH_REMATCH[1]}.$(( ${BASH_REMATCH[3]:-0} * 100 + revision ))"
neu=ja
if gh release view "v$version" --repo "$GITHUB_REPOSITORY" >/dev/null 2>&1; then neu=nein; fi
echo "CrossInk $upstream -> eigene Version $version (neu: $neu)"
printf 'upstream=%s\nversion=%s\nneu=%s\n' "$upstream" "$version" "$neu" >> "$GITHUB_OUTPUT"
