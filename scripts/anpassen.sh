#!/usr/bin/env bash
# Aufruf: anpassen.sh <CrossInk-Ordner> <eigenes GitHub-Repo> <Version> <CrossInk-Version>
set -euo pipefail
source_dir=$1
repo=$2
version=$3
upstream=$4
root=$(cd "$(dirname "$0")/.." && pwd)
patches=$root/patches
cd "$source_dir"
git config user.name "Firmware-Bau"
git config user.email "firmware@users.noreply.github.com"
if ! git am -3 "$patches"/*.patch; then
  echo "::error::Die Anpassung passt nicht mehr zu dieser CrossInk-Version und muss ueberarbeitet werden."
  git diff --name-only --diff-filter=U || true
  exit 1
fi
# Das Geraet sucht Updates kuenftig in diesem Repo statt bei CrossInk.
file=src/network/OtaUpdater.cpp
sed -i "s#repos/uxjulia/CrossInk/releases/latest#repos/$repo/releases/latest#" "$file"
grep -q "repos/$repo/releases/latest" "$file"
python3 "$root/scripts/log.py" reader src/InkQuestLog.h "$version" "$upstream"
grep -q "== $version " src/InkQuestLog.h
git commit -qam "Updates aus $repo beziehen, Log fuer $version"
git log --oneline -3
