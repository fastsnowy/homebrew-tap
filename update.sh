#!/usr/bin/env bash
# Points Casks/marin.rb at the latest fastsnowy/marin release.
set -euo pipefail
cd "$(dirname "${0}")"

tag=$(gh release view -R fastsnowy/marin --json tagName -q .tagName)
asset="marin-${tag}-macos-arm64.dmg"
sha=$(gh release download "${tag}" -R fastsnowy/marin -p SHA256SUMS.txt -O - | awk -v f="${asset}" '$2 == f { print $1 }')
if [[ ! ${sha} =~ ^[0-9a-f]{64}$ ]]; then
  echo "no checksum for ${asset} in ${tag}" >&2
  exit 1
fi

perl -pi -e "s/^  version \".*\"/  version \"${tag#v}\"/; s/^  sha256 \".*\"/  sha256 \"${sha}\"/" Casks/marin.rb
