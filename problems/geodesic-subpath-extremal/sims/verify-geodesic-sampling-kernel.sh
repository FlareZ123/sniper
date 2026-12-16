#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cp "$here/GeodesicSampling18.lean" "$tmp/"
cp "$here/GeodesicSampling18Kernel.lean" "$tmp/"
cd "$tmp"
lean -o GeodesicSampling18.olean GeodesicSampling18.lean
LEAN_PATH="$tmp" lean GeodesicSampling18Kernel.lean
