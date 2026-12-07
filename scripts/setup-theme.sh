#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

theme=themes/PaperMod
commit=118119693d8b5ac211b939775678310973bcb232
upstream=https://github.com/adityatelange/hugo-PaperMod.git

if [[ -e "$theme" || -L "$theme" ]]; then
  if [[ -e "$theme/.git" && -f "$theme/theme.toml" ]] &&
     [[ "$(git -C "$theme" rev-parse HEAD 2>/dev/null)" == "$commit" ]]; then
    exit 0
  fi
  printf 'Expected PaperMod commit %s in %s. Existing files were kept.\n' "$commit" "$theme" >&2
  exit 1
fi

mkdir -p themes
checkout="$(mktemp -d themes/.papermod.XXXXXX)"
trap 'rm -rf -- "$checkout"' EXIT
git -C "$checkout" init --quiet
git -C "$checkout" remote add origin "$upstream"
git -C "$checkout" fetch --depth 1 origin "$commit"
git -C "$checkout" -c advice.detachedHead=false checkout --detach FETCH_HEAD
[[ "$(git -C "$checkout" rev-parse HEAD)" == "$commit" ]]
mv -n "$checkout" "$theme"
