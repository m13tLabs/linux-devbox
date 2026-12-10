#!/usr/bin/env bash
# Upload files to a (draft) GitHub Release. Usage: upload-asset.sh <tag> <file>...
# `gh release upload <tag>` can't find draft releases (they have no tag yet), so go via the API.
set -euo pipefail
tag=$1; shift
id=$(gh api "repos/$GITHUB_REPOSITORY/releases" --paginate -q ".[] | select(.tag_name == \"$tag\") | .id" | head -n1)
[ -n "$id" ] || { echo "No release found for $tag" >&2; exit 1; }
for f in "$@"; do
  name=$(basename "$f")
  # replace an existing asset of the same name
  old=$(gh api "repos/$GITHUB_REPOSITORY/releases/$id/assets" -q ".[] | select(.name == \"$name\") | .id")
  [ -z "$old" ] || gh api -X DELETE "repos/$GITHUB_REPOSITORY/releases/assets/$old"
  curl -fsS -X POST -H "Authorization: Bearer $GH_TOKEN" -H "Content-Type: application/octet-stream" \
    --data-binary "@$f" "https://uploads.github.com/repos/$GITHUB_REPOSITORY/releases/$id/assets?name=$name" >/dev/null
  echo "Uploaded $name to release $tag"
done
