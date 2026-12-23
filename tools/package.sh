#!/bin/bash
# Package Mintype for macos, windows or linux. The files land in build/dist.
# Usage: tools/package.sh macos|windows|linux
#
# KESTREL names the compiler and KESTREL_UI a Kestrel UI checkout. Both default to checkouts next
# to this one. .github/workflows/release.yml installs the tools each system needs.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
target="${1:?usage: tools/package.sh macos|windows|linux}"
version="$(sed -n 's/.*{themes}     v\([0-9.]*\)".*/\1/p' "$here/mintype/chrome.kes")"
ui="$(cd "${KESTREL_UI:-$here/../kestrel-ui}" && pwd)"
kestrel="${KESTREL:-$here/../kestrel/target/release/kestrel}"
export KESTREL="$(cd "$(dirname "$kestrel")" && pwd)/$(basename "$kestrel")"
export APP_TITLE=Mintype APP_VERSION="$version"
export APP_SUMMARY="Native typing trainer that works offline"
export APP_CATEGORIES="Education;Utility;" APP_MAINTAINER="GeronimoCastano <noreply@github.com>"

licenses="$(mktemp -d)"
trap 'rm -rf "$licenses"' EXIT
cp "$here/LICENSE" "$licenses/mintype.txt"
cp "$here/WORDLISTS.md" "$here"/fonts/OFL*.txt "$licenses/"
export APP_LICENSES="$licenses"

case "$target" in
    macos) export APP_ICON="$here/icons/mintype.icns" ;;
    windows) export APP_ICON="$here/icons/mintype.ico" ;;
    linux) export APP_ICON="$here/icons/mintype.png" ;;
    *) echo "unknown target: $target" >&2; exit 2 ;;
esac
"$ui/tools/package/app.sh" "$target" "$here/mintype/main.kes" mintype com.geronimocastano.mintype "$here"

# File names carry no version, so a link to the latest release keeps working.
dist="$here/build/dist"
mkdir -p "$dist"
case "$target" in
    macos)
        cp "$ui/build/macos/dist/mintype-$version-macos.dmg" "$dist/mintype-macos.dmg"
        # The app updates itself from the zip.
        cp "$ui/build/macos/dist/mintype-$version-macos.zip" "$dist/mintype-macos.zip" ;;
    windows)
        cp "$ui/build/windows/dist/mintype-windows-x64.zip" "$dist/mintype-windows-x64-portable.zip"
        cp "$ui/build/windows/dist/mintype-windows-x64-setup.exe" "$dist/" ;;
    linux)
        arch="$(uname -m)"
        for kind in AppImage deb tar.gz; do
            cp "$ui/build/linux-$arch/dist/mintype-$version-linux-$arch.$kind" "$dist/mintype-linux-$arch.$kind"
        done ;;
esac
ls -lh "$dist"
