#!/usr/bin/env bash
# Reconstructed 2026-12-09 from the tracked A99/A24 programs and A24 replay
# specification. This is not a recovered copy of the missing original driver.
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 || ( $# -eq 2 && "$2" != "--smoke" ) ]]; then
    echo "Usage: bash $0 NEW_OR_EMPTY_OUTPUT_DIR [--smoke]" >&2
    exit 2
fi
mkdir -p "$1"
out=$(cd "$1" && pwd -P)
if [[ -n "$(find "$out" -mindepth 1 -maxdepth 1 -print -quit)" ]]; then
    echo "Refusing to reuse a nonempty output directory: $out" >&2
    exit 2
fi
cd "$(dirname "$0")"
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-4}"

# Retain the actual revision, compiler, Python, and source byte digests.
{
    git rev-parse HEAD
    g++ --version
    python3 --version
    printf 'OMP_NUM_THREADS=%s\n' "$OMP_NUM_THREADS"
} > "$out/environment.log"
sha256sum \
    run_w6_gluing_all_c17_agent24.sh w6_direct_replay.py \
    snark34-agent99.txt profile23-present17-agent99.py catalogue-cover-agent99.py \
    w6_c17_inputs.py w6_singleton_gluing_agent95.py \
    Profile23Complement99.cpp C17FourPole99.cpp W6AddInverseAgent24.cpp \
    W6DihedralOrbitAgent24.cpp W6All23Agent24.cpp > "$out/sources.sha256"

# Never compile with NDEBUG: the source assertions are part of the certificate.
for src in Profile23Complement99 C17FourPole99 W6AddInverseAgent24 W6DihedralOrbitAgent24; do
    g++ -O3 -std=c++17 "$src.cpp" -o "$out/$src"
done
g++ -O3 -std=c++17 -fopenmp W6All23Agent24.cpp -o "$out/W6All23Agent24"

# Use the original A99 producer, and independently compare its exact ordered
# rows and inverse closure with the shared baseline decoder.
python3 profile23-present17-agent99.py snark34-agent99.txt "$out/fixed17.txt"
"$out/W6AddInverseAgent24" "$out/fixed17.txt" "$out/irreducible-inverse17.txt" 2>&1 | tee "$out/inverse-core.log"
python3 w6_direct_replay.py "$out/fixed17.txt" "$out/irreducible-inverse17.txt" --inputs-only | tee "$out/input-check.log"

run_check() {
    local file=$1 expected_orders=$2 expected_cases=$3 log=$4
    "$out/W6All23Agent24" "$file" 2>&1 | tee "$log"
    grep -Fx "orders $expected_orders total $expected_cases fail 0 noPart 0" "$log" > /dev/null
}
run_check "$out/fixed17.txt" 24 97200 "$out/fixed17.log"
sha256sum "$out/fixed17.txt" "$out/irreducible-inverse17.txt" > "$out/catalogues.sha256"
if [[ $# -eq 2 ]]; then
    echo "PASS: smoke replay of 24 fixed presentations only (97,200 type checks)."
    exit 0
fi

"$out/Profile23Complement99" "$out" 2>&1 | tee "$out/smaller-catalogues.log"
"$out/C17FourPole99" "$out/bad9canon.txt" "$out/bad13canon.txt" "$out/fixed17.txt" "$out/canonical17.txt" 2>&1 | tee "$out/fourpole.log"
grep -Fx "TOTAL canonical 67424" "$out/fourpole.log" > /dev/null
"$out/W6AddInverseAgent24" "$out/canonical17.txt" "$out/canonical-inverse17.txt" 2>&1 | tee "$out/inverse-full.log"
run_check "$out/canonical-inverse17.txt" 67428 273083400 "$out/full-type.log"
"$out/W6DihedralOrbitAgent24" "$out/irreducible-inverse17.txt" "$out/orbit17.txt" 2>&1 | tee "$out/orbit.log"
python3 w6_direct_replay.py "$out/fixed17.txt" "$out/irreducible-inverse17.txt" --inputs-only --orbit "$out/orbit17.txt" | tee "$out/orbit-independent.log"
run_check "$out/orbit17.txt" 18496 74908800 "$out/orbit-type.log"

# Literal full-order verification, not just a successful type-table lookup.
python3 -u w6_direct_replay.py "$out/fixed17.txt" "$out/irreducible-inverse17.txt" | tee "$out/direct-witnesses.log"
grep -Fx "PASS direct fixed=97200 additional_inverse=16200" "$out/direct-witnesses.log" > /dev/null
sha256sum "$out/bad9canon.txt" "$out/bad13canon.txt" "$out/bad9rooted.txt" \
    "$out/bad13rooted.txt" "$out/canonical17.txt" "$out/canonical-inverse17.txt" \
    "$out/orbit17.txt" >> "$out/catalogues.sha256"
echo "PASS: full documented finite replay (not a proof of catalogue completeness)."
