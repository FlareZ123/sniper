#!/usr/bin/env python3
"""Independent edge-case regression for the universal four-run quartic criterion.

Covers both K=0 and K!=0 branches, repeated/negative roots, non-split inputs,
and all six threshold-matrix coefficient families.
"""
from itertools import combinations_with_replacement, product

from four_run_quartic_agent149 import KINDS, coeffs, direct_split, integer_roots


def symmetric_coefficients(roots):
    t = sum(roots)
    u = sum(roots[i] * roots[j] for i in range(4) for j in range(i + 1, 4))
    v = sum(
        roots[i] * roots[j] * roots[k]
        for i in range(4)
        for j in range(i + 1, 4)
        for k in range(j + 1, 4)
    )
    w = roots[0] * roots[1] * roots[2] * roots[3]
    return t, u, v, w


def main():
    cases = [
        ((1, 2, 3, 4), (10, 35, 50, 24), 0),
        ((-3, -1, 2, 5), (3, -15, -19, 30), 55),
        ((0, 0, 2, 2), (4, 4, 0, 0), 0),
    ]
    for roots, coefficients, expected_k in cases:
        assert symmetric_coefficients(roots) == coefficients
        t, u, v, w = coefficients
        assert t**3 - 4*t*u + 8*v == expected_k
        assert integer_roots(*coefficients) == roots

    assert integer_roots(0, 0, 0, 1) is None
    assert integer_roots(0, 0, -1, 1) is None

    split_count = 0
    for roots in combinations_with_replacement(range(-8, 9), 4):
        coefficients = symmetric_coefficients(roots)
        assert integer_roots(*coefficients) == roots, (roots, coefficients)
        split_count += 1

    box_count = 0
    for t, u, v, w in product(range(-3, 4), repeat=4):
        got = integer_roots(t, u, v, w)
        bound = 1 + max(map(abs, (t, u, v, w)))
        want = direct_split([1, -t, u, -v, w], bound)
        assert got == want, ((t, u, v, w), got, want)
        box_count += 1

    graph_count = 0
    for a, b, c, d in product(range(1, 7), repeat=4):
        for kind in KINDS:
            t, u, v, w = coeffs(a, b, c, d, kind)
            roots = integer_roots(t, u, v, w)
            if roots is not None:
                e3 = sum(
                    roots[i] * roots[j] * roots[k]
                    for i in range(4)
                    for j in range(i + 1, 4)
                    for k in range(j + 1, 4)
                )
                assert e3 == v
                assert -v == -e3
                graph_count += 1

    print(
        "PASS: quartic edge cases; split tuples =", split_count,
        "| coefficient box =", box_count,
        "| integral graph quotients =", graph_count,
    )


if __name__ == "__main__":
    main()
