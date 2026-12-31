#!/usr/bin/env bash
set -euo pipefail

BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

exec podman run --rm --userns=keep-id --security-opt label=disable \
  -w /los24 \
  -e USE_CCACHE=1 \
  -e CCACHE_EXEC=/usr/bin/ccache \
  -v "$BASE/los24:/los24" \
  -v "$BASE/device/lenovo/p70:/los24/device/lenovo/p70" \
  -v "$BASE/vendor/lenovo/p70:/los24/vendor/lenovo/p70" \
  -v "$BASE/hardware/lenovo/p70:/los24/hardware/lenovo/p70" \
  -v "$BASE/kernel:/los24/kernel/lenovo/p70" \
  -v "$BASE/ccache:/ccache" \
  los24-builder bash -lc "$*"
