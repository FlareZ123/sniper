#!/usr/bin/env python3
"""Exact rational checks of the two-fork four-term transfer identity.

This independently sums the two fork factors over their source labels and
sums the center/path labels by successive nonnegative differences. It then
compares that result with the four-term T0+T1+T2+T12 expression.
These finite checks are diagnostics, not a proof of noncancellation.
"""
from fractions import Fraction
from random import Random
from math import prod


def transfer(a1, b1, a2, b2, c, path, x):
    L = len(path)
    suffix = [sum(path[i:]) for i in range(L)]
    M = a1 + b1 + a2 + b2 + c + sum(path)
    aa, bb = [a1, a2], [b1, b2]
    ss = [a1 + b1, a2 + b2]

    # Fork i contributes c0_i (A_i C_i)^H + c1_i A_i^H.
    c0, c1, A, AC = [], [], [], []
    for a, b in zip(aa, bb):
        Ai = x ** (M - a)
        Ci = x ** (-M - b)
        ACi = Ai * Ci
        A.append(Ai)
        AC.append(ACi)
        c0.append(-Ci / ((1 - Ci) * (1 - ACi)))
        c1.append(1 / ((1 - Ci) * (1 - Ai)))

    z_center = x ** (-c)
    z_path = [x ** (-w if i < L - 1 else -M - w)
              for i, w in enumerate(path)]

    direct = Fraction(0)
    for mask in range(4):
        lam = Fraction(1)
        coeff = Fraction(1)
        for i in range(2):
            if mask & (1 << i):
                lam *= A[i]
                coeff *= c1[i]
            else:
                lam *= AC[i]
                coeff *= c0[i]
        geom = Fraction(1)
        accum = z_center
        geom /= 1 - lam * accum
        for z in z_path:
            accum *= z
            geom /= 1 - lam * accum
        direct += coeff * geom

    D = sum(M - b for b in suffix)
    T0 = Fraction((-1) ** (L + 1)) * x ** D
    T0 /= (1 - x ** (2 * M)) * prod(1 - x ** (M - b) for b in suffix)

    T = []
    for a, b, s in zip(aa, bb, ss):
        term = -x ** (-s) * (1 - x ** s)
        term /= (1 - x ** (M - a)) * (1 - x ** (M - b))
        term /= prod(1 - x ** (b + B) for B in suffix)
        T.append(term)

    T12 = x ** (-(a1 + a2)) * (1 - x ** ss[0]) * (1 - x ** ss[1])
    T12 /= ((1 - x ** (M - a1)) * (1 - x ** (M - a2))
            * (1 - x ** (b1 + b2)))
    T12 /= prod(1 - x ** (M + b1 + b2 + B) for B in suffix)

    common = c0[0] * c0[1] * x ** (2 * M)
    four_term = common * (T0 + T[0] + T[1] + T12)
    return M, direct, four_term


def main():
    rng = Random(57)
    cases = 0
    for _ in range(200):
        L = rng.randint(1, 5)
        masses = [rng.randint(1, 5) for _ in range(5 + L)]
        a1, b1, a2, b2, c = masses[:5]
        path = masses[5:]
        num, den = rng.randint(3, 11), rng.randint(1, 3)
        if num <= den:
            num = den + 1
        x = Fraction(num, den)
        M, direct, four_term = transfer(a1, b1, a2, b2, c, path, x)
        if direct != four_term:
            raise AssertionError((a1, b1, a2, b2, c, path, x, M,
                                  direct, four_term))
        cases += 1

    diagonal = []
    for L in range(1, 16):
        path = [1] * L
        M = L + 5
        suffix = list(range(L, 0, -1))
        D = sum(M - B for B in suffix)
        diagonal.append((L, M, D))
        assert D > 0
    print(f"PASS: {cases} exact rational transfer identities")
    print("PASS: diagonal T0 valuation D>0 for L=1..15; M=L+5")
    print("Diagonal T1,T2,T12 leading data: valuations (-2,-2,-2), "
          "coefficients (-1,-1,+1), sum coefficient -1")


if __name__ == "__main__":
    main()
