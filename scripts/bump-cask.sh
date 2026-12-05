#!/usr/bin/env bash
# Update Casks/aria.rb to the latest Aria release (version + sha256).
set -euo pipefail

repo="5060-Solutions/aria"
root="$(cd "$(dirname "$0")/.." && pwd)"
cask="$root/Casks/aria.rb"

tag="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
version="${tag#v}"
current="$(sed -n 's/^  version "\(.*\)"/\1/p' "$cask")"

if [ "$version" = "$current" ]; then
  echo "Already at $version"
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fsSL -o "$tmp/aria.dmg" \
  "https://github.com/$repo/releases/download/$tag/Aria_${version}_universal.dmg"
sha="$(shasum -a 256 "$tmp/aria.dmg" | cut -d' ' -f1)"

sed -i.bak -e "s/^  version \".*\"/  version \"$version\"/" \
  -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
rm -f "$cask.bak"
echo "Bumped aria $current -> $version ($sha)"
