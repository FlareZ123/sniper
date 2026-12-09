#!/usr/bin/env python3
"""Check first-occurrence rectangle and envelope witness inequalities.

Import the exact finite envelope/blocker implementation from the companion
Agent 60 census script.  For each defect E, inspect the first valid envelope
power K_E and the witness S+T.  Also inspect every valid minimal envelope for
K <= S+T-1.  This is exhaustive for the finite search range, not a proof.
"""
import argparse
from itertools import combinations

from two_mixed_envelope_census_agent60 import (
    canonical_pairs, mixed_data, reduction_number, envelope_witnesses,
    classify_envelope,
)


def check_case(n, d, symmetry=True):
    pairs = canonical_pairs(n, d, use_symmetry=symmetry)
    rectangle_failures = []
    envelope_failures = []
    defect_count = 0
    for u, v in pairs:
        H, UH = mixed_data(n, d, u, v)
        R = reduction_number(n, d, H, UH)
        for E in range((n - 1) * (d - 1) + 1):
            valid = []
            for A, (S, T, hs) in envelope_witnesses(n, d, E, H, UH).items():
                numerator = sum(A) + 1 - E
                if numerator < 0 or numerator % d:
                    continue
                K = numerator // d
                if K < 1:
                    continue
                kind, _ = classify_envelope(n, d, E, H, UH, A)
                if kind == "invalid":
                    continue
                valid.append((K, S + T, A, hs))
                if K > S + T - 1:
                    envelope_failures.append((u, v, E, K, S + T, A, hs))
            if valid:
                defect_count += 1
                K0 = min(x[0] for x in valid)
                ST0 = min(x[1] for x in valid if x[0] == K0)
                if ST0 > R + 1:
                    rectangle_failures.append((u, v, R, E, K0, ST0))
    return {
        "n": n, "d": d, "pairs": len(pairs),
        "first_occurrence_defect_cases": defect_count,
        "rectangle_bound_failures": len(rectangle_failures),
        "envelope_bound_failures": len(envelope_failures),
        "rectangle_examples": rectangle_failures[:5],
        "envelope_examples": envelope_failures[:5],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", nargs="+", help="n,d pairs, e.g. 3,5 4,5")
    parser.add_argument("--all-labelled", action="store_true")
    args = parser.parse_args()
    for item in args.cases:
        n, d = map(int, item.split(","))
        print(check_case(n, d, symmetry=not args.all_labelled))


if __name__ == "__main__":
    main()
