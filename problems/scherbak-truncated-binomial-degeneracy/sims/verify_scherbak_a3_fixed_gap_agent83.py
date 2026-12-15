#!/usr/bin/env python3
"""Regenerate exact resultants, compare their hashes, and emit Lean certificates."""
import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
GENERATOR = ROOT / "scherbak_a3_fixed_gap_resultants_agent83.py"
SUMMARY = ROOT / "scherbak_a3_fixed_gap_summary_agent83.json"
LEAN_BASE = ROOT / "ScherbakA3PositiveEvalAgent83.lean"
SHARDS = [(2, 4), (5, 5), (6, 6)]

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--bundle-dir", type=Path, required=True)
    parser.add_argument("--lean-output", type=Path, required=True)
    parser.add_argument("--precomputed-dir", type=Path)
    args = parser.parse_args()
    args.bundle_dir.mkdir(parents=True, exist_ok=True)
    args.lean_output.parent.mkdir(parents=True, exist_ok=True)
    parts = []
    with tempfile.TemporaryDirectory(prefix="scherbak-a3-") as temp:
        for lo, hi in SHARDS:
            name = f"scherbak_a3_fixed_gap_certificates_L{lo}_{hi}.json"
            if args.precomputed_dir:
                source = args.precomputed_dir / name
            else:
                source = Path(temp) / name
                subprocess.run([sys.executable, str(GENERATOR), "--l-start", str(lo), "--l-end", str(hi), "--output", str(source)], check=True)
            part = json.loads(source.read_text())
            (args.bundle_dir / name).write_text(json.dumps(part, indent=2, sort_keys=True) + "\n")
            parts.append(part)
    rows = [row for part in parts for row in part["pairs"]]
    expected = json.loads(SUMMARY.read_text())
    actual = {
        "statement": expected["statement"],
        "method": parts[0]["method"],
        "sympy_version": parts[0]["sympy_version"],
        "pairs": [{key: value for key, value in row.items() if key != "shifted_coefficients"} for row in rows],
    }
    if actual != expected:
        raise SystemExit("exact resultant metadata/hash summary differs from checked-in certificate")
    if len(rows) != 25 or len({(r["L"], r["M"]) for r in rows}) != 25:
        raise SystemExit("expected 25 distinct fixed-gap certificates")
    lean = LEAN_BASE.read_text() + "\n"
    for row in rows:
        name = f"coeffs_L{row['L']}_M{row['M']}"
        coefficients = [abs(int(x)) for x in row["shifted_coefficients"]]
        if not coefficients or any(x <= 0 for x in coefficients):
            raise SystemExit(f"nonpositive coefficient vector for {name}")
        lean += f"def {name} : List Nat := [{', '.join(map(str, coefficients))}]\n"
        lean += f"theorem {name}_positive (y : Nat) : 0 < evalNatCoeffs {name} y := by\n  exact evalNatCoeffs_pos_of_positive {name} (by decide) (by decide) y\n\n"
    args.lean_output.write_text(lean)
    (args.bundle_dir / "all_exact_coefficients.json").write_text(json.dumps({"statement": expected["statement"], "pairs": rows}, indent=2, sort_keys=True) + "\n")
    (args.bundle_dir / "ScherbakA3PositiveEvalAgent83.generated.lean").write_text(lean)
    print("PASS: 25 exact resultants match the checked-in SHA-256 summary")
    print("PASS: emitted 25 positive coefficient vectors for Lean kernel checking")

if __name__ == "__main__":
    main()
