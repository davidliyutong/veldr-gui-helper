#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v zig >/dev/null 2>&1 || [[ "$(zig version)" != 0.17.* ]]; then
  zig_dir=$(./scripts/install-zig.sh | tail -n 1)
  export PATH="$zig_dir:$PATH"
fi

echo "==> zig build test"
zig build test
echo "==> zig build"
rm -rf zig-out dist/release
zig build
mkdir -p dist/release
for arch in amd64 arm64; do
  pkg=$(mktemp -d)
  cp "zig-out/bin/gui-helper-linux-$arch" "$pkg/gui-helper"
  chmod 755 "$pkg/gui-helper"
  cp LICENSE "$pkg/LICENSE"
  cp THIRD-PARTY-NOTICES "$pkg/THIRD-PARTY-NOTICES"
  tar -C "$pkg" -czf "dist/release/veldr-gui-helper-linux-$arch.tar.gz" gui-helper LICENSE THIRD-PARTY-NOTICES
  rm -rf "$pkg"
  echo "    dist/release/veldr-gui-helper-linux-$arch.tar.gz"
done
rm -rf zig-out .zig-cache
