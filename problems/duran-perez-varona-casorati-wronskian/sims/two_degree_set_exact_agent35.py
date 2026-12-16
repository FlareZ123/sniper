#!/usr/bin/env python3
"""Exact symbolic sanity checks for the F={1,n} constructions (n=3,...,12).

The proof in im-results/two-degree-set-exact-agent35.md is analytic. This script
only verifies the explicit polynomial identities and distinct real-root counts
for a finite sample of n; it is not used as a proof of the theorem.
Requires SymPy.
"""
import sympy as sp

x = sp.symbols("x")


def wronskian(p):
    return sp.expand(x * sp.diff(p, x) - p)


def distinct_real_root_count(p):
    return len(sp.Poly(p, x).real_roots(multiple=False))


for n in range(3, 13):
    m = n // 2

    # n-2 roots: symmetric real-rooted p_n, with a zero root for odd n.
    symmetric = sp.prod(x * x - j * j for j in range(1, m + 1))
    if n % 2:
        symmetric *= x
    w_low = wronskian(symmetric)

    # n-1 roots: p_n=x*q, q roots -1,2,4,...,2^(n-2).
    q = sp.prod(x - r for r in [-1] + [2**j for j in range(1, n - 1)])
    w_mid = wronskian(x * q)

    # n roots: n-1 distinct negative roots close to -1 and one positive root 10.
    a = [sp.Rational(1) + sp.Rational(j, 10 * n) for j in range(1, n)]
    p_high = (x - 10) * sp.prod(x + ai for ai in a)
    w_high = wronskian(p_high)

    counts = (
        distinct_real_root_count(w_low),
        distinct_real_root_count(w_mid),
        distinct_real_root_count(w_high),
    )
    expected = (n - 2, n - 1, n)
    assert counts == expected, (n, counts, expected)
    print(f"n={n}: exact distinct real-root counts {counts}")
