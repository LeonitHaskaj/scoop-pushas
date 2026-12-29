#!/usr/bin/env bash
# Points bucket/pushas.json at a PushAs release: the latest, or the one given.
set -euo pipefail
cd "$(dirname "$0")"
repo=LeonitHaskaj/PushAs-releases
file=bucket/pushas.json
new=${1:-$(gh release view --repo "$repo" --json tagName --jq .tagName)}
new=${new#v}
[[ $new =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "\"$new\" isn't a version"; exit 1; }
old=$(sed -n 's/^    "version": "\(.*\)",.*/\1/p' "$file")
hash=$(gh release view "v$new" --repo "$repo" --json assets --jq ".assets[] | select(.name == \"PushAs_${new}_x64-setup.exe\") | .digest")
[[ $hash =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "v$new has no Windows installer with a checksum"; exit 1; }
sed -i "s/\"version\": \"$old\"/\"version\": \"$new\"/; s/\"hash\": \"[0-9a-f]*\"/\"hash\": \"${hash#sha256:}\"/; s#/v$old/PushAs_${old}_#/v$new/PushAs_${new}_#" "$file"
echo "$old -> $new"
