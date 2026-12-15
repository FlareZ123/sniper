#!/usr/bin/env python3
"""Independent exact regressions for the corrected-cofactor proof.

These finite checks cover algebraic identities and scalar inequalities only.
They do not prove the prime-order hypotheses, the analytic asymptotics, or Ridout.
"""
from fractions import Fraction
from itertools import product


def main():
    checks = 0

    # Reconstruct all four sign pairs and the exact m,n formulas.
    for e, k, r in product(range(3, 32), range(1, 10), range(1, 32, 2)):
        p = 1 + 2 * e * k
        q = p + 2 * e
        for s, t in product((-1, 1), repeat=2):
            sigma = (t - s) // 2
            if sigma and e % 2 == 0:
                continue
            m = r * q + 2 * sigma * (k + 1)
            n = r * p + 2 * sigma * k
            assert m > 0 and n > 0
            assert m % 2 == n % 2 == 1
            assert m * p + s == n * q + t
            x = m * p + s
            R = Fraction(r * e + sigma, e)
            assert e * x == (r * e + sigma) * p * q - sigma * q + e * t
            assert R == Fraction(x, p * q) + Fraction(sigma, e * p) - Fraction(t, p * q)
            if sigma:
                assert R.denominator == e
            checks += 1

    # Exact numerator integrality and its residue modulo the larger exponent.
    for e1, E, r1, r2, s1, s2 in product(
        range(3, 24), range(3, 24), range(1, 16, 2), range(1, 16, 2), (-1, 0, 1), (-1, 0, 1)
    ):
        if e1 > E or (s1 and e1 % 2 == 0) or (s2 and E % 2 == 0):
            continue
        D = E - e1
        T = 1 << D
        R1 = Fraction(r1 * e1 + s1, e1)
        R2 = Fraction(r2 * E + s2, E)
        N = e1 * E * (R2 - T * R1)
        assert N.denominator == 1
        assert (N + s2 * D) % E == 0
        checks += 1

    # Sharp scalar envelope used after the main-term estimate.
    for M in range(0, 2000):
        assert 16 * (M + 1) ** 2 < 49 * (2 ** M)  # f(M) < 7/4
        checks += 1

    # K=ceil(log2(W+1)) implies W^2 * 2^(-2K) < 1.
    for W in range(1, 10000):
        K = (W + 1 - 1).bit_length()
        assert W * W < 2 ** (2 * K)
        checks += 1

    print(f"review82 exact cofactor/residue/constant regressions: {checks} PASS")


if __name__ == "__main__":
    main()
