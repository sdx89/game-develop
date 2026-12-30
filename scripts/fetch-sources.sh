#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/activate.sh"
mkdir -p "$GAMEFORGE_CACHE/src"
fetch() {
  local repo="$1" rev="$2" folder="$GAMEFORGE_CACHE/src/${1//\//__}"
  if [[ -e "$folder" ]]; then
    [[ -d "$folder/.git" ]] || { echo "Not a Git checkout: $folder" >&2; return 1; }
    if [[ "$rev" != HEAD ]] && [[ "$(git -C "$folder" rev-parse HEAD)" != "$rev" ]]; then
      echo "Unexpected revision in $folder; refusing to overwrite" >&2; return 1
    fi
  else
    local tmp="$folder.partial.$$"
    git init -q "$tmp" || return 1
    git -C "$tmp" remote add origin "https://github.com/$repo.git" || return 1
    if ! git -C "$tmp" fetch -q --depth=1 origin "$rev" || ! git -C "$tmp" checkout -q --detach FETCH_HEAD; then
      echo "Fetch failed: $repo (partial checkout $tmp)" >&2; return 1
    fi
    mv "$tmp" "$folder" || return 1
  fi
  printf '%s %s\n' "$repo" "$(git -C "$folder" rev-parse HEAD)"
}
if (( $# )); then
 for requested in "$@"; do
  entry="$(awk -v r="$requested" '$1==r {print; exit}' "$GAMEFORGE_HOME/config/sources.lock")"
  if [[ -n "$entry" ]]; then read -r repo rev <<< "$entry"; fetch "$repo" "$rev"
  elif grep -Fxq "$requested" "$GAMEFORGE_HOME/config/legacy-sources.txt"; then fetch "$requested" HEAD
  else echo "Unknown source: $requested" >&2; exit 2; fi
 done
 exit
fi
failed=0
while read -r repo rev; do [[ -z "$repo" ]] || fetch "$repo" "$rev" || failed=1; done < "$GAMEFORGE_HOME/config/sources.lock"
# Older collections are tracked by upstream HEAD until pinned; don't silently update an existing checkout.
while read -r repo; do [[ -z "$repo" ]] || fetch "$repo" HEAD; done < "$GAMEFORGE_HOME/config/legacy-sources.txt"

exit "$failed"
