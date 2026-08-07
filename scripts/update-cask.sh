#!/usr/bin/env bash
# Usage: ./scripts/update-cask.sh <version>
# Downloads the DMG from GitHub Releases, computes SHA256, and patches the cask file.
set -euo pipefail

VERSION="${1:?usage: $0 <version>}"
DMG="DesktopFairy-${VERSION}-arm64.dmg"
URL="https://github.com/meimeitou/DesktopFairy/releases/download/v${VERSION}/${DMG}"
CASK="$(dirname "$0")/../Casks/desktopfairy.rb"

echo "Downloading ${URL} ..."
TMP=$(mktemp -d)
curl -L --progress-bar -o "${TMP}/${DMG}" "${URL}"

SHA256=$(shasum -a 256 "${TMP}/${DMG}" | awk '{print $1}')
rm -rf "${TMP}"

echo "SHA256: ${SHA256}"

# update version and sha256 in cask
sed -i '' \
  -e "s/^  version \".*\"/  version \"${VERSION}\"/" \
  -e "s/^  sha256 .*/  sha256 \"${SHA256}\"/" \
  "${CASK}"

echo "Updated ${CASK}"
