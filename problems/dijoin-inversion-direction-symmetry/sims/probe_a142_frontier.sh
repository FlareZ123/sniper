#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
SIMS="$ROOT/problems/dijoin-inversion-direction-symmetry/sims"
N="${1:-48}"
G="${2:-2}"
case "$N" in 47|48) ;; *) echo "supported frontier probes: n=47,48" >&2; exit 2;; esac
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

cat "$SIMS"/a38-polar-certificate.tar.gz.part* > "$WORK/a38.tar.gz"
tar -xzf "$WORK/a38.tar.gz" -C "$WORK"
tar -xzf "$SIMS/a61-primary-certificate.tar.gz" -C "$WORK"
tar -xzf "$SIMS/a142-radical-certificate.tar.gz" -C "$WORK"
cp "$SIMS/update143.py" "$WORK/update143.py"

find "$WORK" -type f \( -name replay38.py -o -name runfast142.py -o -name refined.py \) -print
cd "$WORK"
python3 replay38.py "$N" --g "$G" --first 2 --last 79 --detail
python3 runfast142.py "$N" --g "$G" --first 80 --last "$((2*N))" --start 80 --maxcap 6 --band 4 --no-kernel --detail
