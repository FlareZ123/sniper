#!/usr/bin/env python3
"""Exact finite certificate for the all-threshold equal-three-category theorem.

This verifies only the 190 explicitly remaining early-time determinants for
r=5,...,23.  The analytic argument reduces every other r,s to inequalities.
The event oracle evaluates the literal source top-two norm for each extra draw.
No floating-point arithmetic, simulation, or threshold shortcut is used.
"""

import argparse
import json
from functools import lru_cache
from math import factorial
from pathlib import Path


def top_two(values):
    return sum(sorted(values, reverse=True)[:2])


@lru_cache(maxsize=None)
def masses(r, s):
    """Integer numerators of A_s,B_s with common denominator 3**(s+1)."""
    fact = [factorial(i) for i in range(s + 1)]
    a_mass = 0
    b_mass = 0
    for x in range(s + 1):
        for y in range(s - x + 1):
            z = s - x - y
            counts = [x, y, z]
            multiplicity = fact[s] // (fact[x] * fact[y] * fact[z])
            baseline = top_two([r + 1] + counts)
            for label in range(3):
                changed = counts.copy()
                changed[label] += 1
                delta = top_two([r] + changed) - baseline
                assert delta in (-1, 0, 1)
                if delta == 1:
                    a_mass += multiplicity
                elif delta == -1:
                    b_mass += multiplicity
    assert 0 <= a_mass <= 3 ** (s + 1)
    assert 0 <= b_mass <= 3 ** (s + 1)
    return a_mass, b_mass


def compute_rows():
    rows = []
    for r in range(5, 24):
        for s in range(2 * r + 2, 3 * r - 2):
            a0, b0 = masses(r, s)
            a1, b1 = masses(r, s + 1)
            determinant = a1 * b0 - a0 * b1
            assert determinant > 0, (r, s, determinant)
            rows.append({
                "r": r, "s": s,
                "A_s": str(a0), "B_s": str(b0),
                "A_s_plus_1": str(a1), "B_s_plus_1": str(b1),
                "determinant": str(determinant),
            })
    assert len(rows) == 190
    return rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--write", type=Path)
    parser.add_argument("--check", type=Path)
    args = parser.parse_args()
    rows = compute_rows()
    certificate = {
        "schema": "tp2-uniform-three-all-thresholds-early-certificate-v1",
        "parameters": {"active_probabilities": ["1/3", "1/3", "1/3"],
                       "k": 2, "r_min": 5, "r_max": 23,
                       "s_min": "2*r+2", "s_max": "3*r-3"},
        "normalization": "A_s and B_s have common denominator 3^(s+1)",
        "oracle": "literal top_two(r,X+e_i)-top_two(r+1,X)",
        "rows": rows,
    }
    if args.check:
        expected = json.loads(args.check.read_text())
        assert expected == certificate, "certificate content mismatch"
    if args.write:
        args.write.write_text(json.dumps(certificate, indent=2) + "\n")
    print("PASS: all 190 remaining exact determinants are strictly positive.")
    print("Range: 5<=r<=23, 2*r+2<=s<=3*r-3; literal source norm oracle.")
    print("First determinant:", rows[0]["determinant"])
    print("Last determinant:", rows[-1]["determinant"])


if __name__ == "__main__":
    main()
