#!/usr/bin/env bash
# Bumps every formula/cask in this tap to its repo's latest version.
# Usage: ./bump.sh   (needs gh, curl, shasum; run from the tap root)
# Add a package: one line in PKGS below.
#   formula  <file> <repo>  -> source tarball of the newest v* tag
#   cask     <file> <repo>  -> zip asset of the latest GitHub Release
set -euo pipefail

PKGS=(
  "formula Formula/create-swiftjs-app.rb atpugvaraa/create-swiftjs-app"
  "formula Formula/swiftjs.rb            atpugvaraa/swift.js"
  "cask    Casks/armd.rb                 atpugvaraa/ARMd"
)

sha() { curl -fsSL "$1" | shasum -a 256 | cut -d' ' -f1; }

for p in "${PKGS[@]}"; do
  read -r kind file repo <<<"$p"
  if [[ $kind == formula ]]; then
    # ponytail: newest tag by version sort, not by date; fine while tags are plain vX.Y.Z
    tag=$(gh api "repos/$repo/tags" -q '.[].name' | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -1)
    url="https://github.com/$repo/archive/refs/tags/$tag.tar.gz"
    grep -qF "$url" "$file" && { echo "$file already at $tag"; continue; }
    s=$(sha "$url")
    sed -i.bak -E "s|^  url \".*\"|  url \"$url\"|; s|^  sha256 \".*\"|  sha256 \"$s\"|" "$file"
  else
    tag=$(gh release view -R "$repo" --json tagName -q .tagName)
    v=${tag#v}
    grep -qF "version \"$v\"" "$file" && { echo "$file already at $v"; continue; }
    sed -i.bak -E "s|^  version \".*\"|  version \"$v\"|" "$file"
    # resolve the cask's url template with the new version to hash the real asset
    url=$(grep -E '^  url "' "$file" | sed -E 's/^  url "(.*)"/\1/; s/#\{version\}/'"$v"'/g')
    s=$(sha "$url")
    sed -i.bak -E "s|^  sha256 \".*\"|  sha256 \"$s\"|" "$file"
  fi
  rm -f "$file.bak"
  echo "$file -> $tag"
done
