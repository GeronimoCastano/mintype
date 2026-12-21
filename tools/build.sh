#!/bin/bash
# Build Mintype for this Mac: build/mintype and the resource files beside it.
# Usage: tools/build.sh [output]
#
# KESTREL names the compiler and KESTREL_UI a built Kestrel UI checkout. Both default to
# checkouts next to this one.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
ui="$(cd "${KESTREL_UI:-$here/../kestrel-ui}" && pwd)"
kestrel="${KESTREL:-$here/../kestrel/target/release/kestrel}"
out="${1:-$here/build/mintype}"
mkdir -p "$(dirname "$out")"
export KESTREL_LIBRARY_PATH="$ui"
export LIBRARY_PATH="$ui/build/engine:$ui/build/yoga:$ui/build/third_party/quickjs:$(brew --prefix)/lib"
cd "$here"
"$kestrel" build mintype/main.kes -o "$out" --manifest "$out.resources"
# A built program finds its resources beside itself: copy the ones the manifest lists.
python3 -I -c '
import json, os, shutil, sys
here, out = sys.argv[1], os.path.dirname(sys.argv[2])
for path in json.load(open(sys.argv[2] + ".resources"))["resources"]:
    os.makedirs(os.path.join(out, os.path.dirname(path)), exist_ok=True)
    shutil.copyfile(os.path.join(here, path), os.path.join(out, path))
' "$here" "$out"
