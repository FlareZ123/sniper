#!/usr/bin/env python3
"""Exact finite three-equal-radial-block counterexamples (Agent60).
No floating point is used in any assertion. The integral derivation is in
../im-results/rank-three-weighted-obstruction-agent60.md.
"""
from fractions import Fraction
from math import factorial


def means(p):
    N = p + 2
    L = factorial(p + N + 1) // factorial(p)
    c = [factorial(p + N + 1) // factorial(p + i + 1)
         for i in range(N + 1)]
    conv = [sum(c[i] * c[l - i] for i in range(l + 1))
            for l in range(N + 1)]
    out = {}
    for k in (p, p + 1, p + 2):
        fac = 7**k
        ni = nj = 0
        for l in range(k + 1):
            ni += fac * conv[l]
            nj += fac * c[l]
            if l < k:
                a = fac * (k - l) * 6
                assert a % 7 == 0
                fac = a // 7
        out[k] = (Fraction(ni, 7**k * L**2),
                  Fraction(nj, 7**k * L))
    i0, i1, i2 = [out[k][0] for k in (p, p + 1, p + 2)]
    j1, j2 = [out[k][1] for k in (p + 1, p + 2)]
    V, Vf = i1 / (p + 1), i2 / (p + 2)
    P = Fraction(11, 7) * i0 + 2 * j1 / (p + 1)
    Pf = Fraction(11, 7) * i1 + 2 * j2 / (p + 2)
    return Vf / V, Pf / P


def main():
    intervals = {
        236: (Fraction(-5, 10**8), Fraction(-4, 10**8)),
        256: (Fraction(-11, 10**6), Fraction(-10, 10**6)),
    }
    for p, (lo, hi) in intervals.items():
        vm, pm = means(p)
        gap = pm - vm
        assert lo < gap < hi < 0
        print(f"PASS p={p}, ambient d={3*(p+1)}: {lo} < surface-volume gap < {hi}")


if __name__ == "__main__":
    main()
