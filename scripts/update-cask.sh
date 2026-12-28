#!/usr/bin/env bash
# Usage: scripts/update-cask.sh 0.1.0
# Downloads the arm64 and x64 DMGs of a published Backstage release, then
# rewrites version and sha256 in Casks/backstage.rb. Also moves the cask off the
# Dark Matter asset and app names that releases up to 0.2.2 used.
# The release must be published (not a draft), or the downloads return 404.
set -euo pipefail

version="${1:?usage: $0 <version, e.g. 0.1.0>}"
version="${version#v}"
cask="$(cd "$(dirname "$0")/.." && pwd)/Casks/backstage.rb"
base="https://github.com/startfromco/backstage/releases/download/v${version}"

sha() { curl -fsSL "${base}/backstage-${version}-$1.dmg" | shasum -a 256 | cut -d' ' -f1; }

arm="$(sha arm64)"
intel="$(sha x64)"

# BSD sed (macOS) and GNU sed both accept -i.bak.
sed -i.bak -E \
  -e "s|^( *version )\".*\"|\1\"${version}\"|" \
  -e "s|^( *sha256 arm: +)\"[0-9a-f]+\"|\1\"${arm}\"|" \
  -e "s|^( +intel: +)\"[0-9a-f]+\"|\1\"${intel}\"|" \
  -e "s|startfromco/dark-matter|startfromco/backstage|" \
  -e "s|/dark-matter-#|/backstage-#|" \
  -e "s|Dark Matter\.app|Backstage.app|" \
  -e "/^  # Releases up to 0\.2\.2/,/^  # the asset and app names/d" \
  "$cask"
rm -f "${cask}.bak"

echo "Updated $cask to ${version}"
echo "  arm64: ${arm}"
echo "  x64:   ${intel}"
