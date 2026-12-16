#!/usr/bin/env python3
"""Check the finite-lift endpoint bound for lower defects.

For each two-mixed ideal, find the first defect E* with a persistent ray.
Every finite envelope of defect E<E* is relevant to v-stability.  The
candidate bound is K+M<=R-1, where M is the maximum total pure lift not
blocked by any lower-defect product.
"""
import argparse
from two_mixed_envelope_census_agent60 import (
    canonical_pairs, mixed_data, reduction_number, envelope_witnesses,
    classify_envelope,
)


def check_case(n, d, symmetry=True):
    pairs = canonical_pairs(n, d, use_symmetry=symmetry)
    finite_cases = 0
    failures = []
    max_excess = -10**9
    for u, v in pairs:
        H, UH = mixed_data(n, d, u, v)
        R = reduction_number(n, d, H, UH)
        finite_by_E = {}
        E_star = None
        for E in range((n - 1) * (d - 1) + 1):
            finite = []
            has_ray = False
            for A in envelope_witnesses(n, d, E, H, UH):
                numerator = sum(A) + 1 - E
                if numerator < 0 or numerator % d:
                    continue
                K = numerator // d
                if K < 1:
                    continue
                kind, M = classify_envelope(n, d, E, H, UH, A)
                if kind == "ray":
                    has_ray = True
                elif kind == "finite":
                    finite.append((K, M, A))
            finite_by_E[E] = finite
            if has_ray:
                E_star = E
                break
        if E_star is None:
            continue
        for E, finite in finite_by_E.items():
            if E >= E_star:
                continue
            for K, M, A in finite:
                finite_cases += 1
                excess = K + M - (R - 1)
                max_excess = max(max_excess, excess)
                if excess > 0 and len(failures) < 10:
                    failures.append((u, v, R, E_star, E, K, M, A, excess))
    return {
        "n": n, "d": d, "pairs": len(pairs),
        "lower_defect_finite_envelopes": finite_cases,
        "K_plus_M_le_R_minus_1_failures": len(failures),
        "max_excess": max_excess,
        "examples": failures,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", nargs="+", help="n,d pairs, e.g. 3,5 5,4")
    parser.add_argument("--all-labelled", action="store_true")
    args = parser.parse_args()
    for item in args.cases:
        n, d = map(int, item.split(","))
        print(check_case(n, d, symmetry=not args.all_labelled))


if __name__ == "__main__":
    main()
