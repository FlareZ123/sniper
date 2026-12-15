#!/usr/bin/env python3
"""Independent exact checks for Agent67's corrected-cofactor argument.

These checks validate algebraic identities, interval geometry, scalar envelopes,
CRT step sizes and the fixed-target Ridout error scale. They do not prove the
asymptotic theorem, prime-order reductions, or Ridout's theorem.
"""
from fractions import Fraction
from itertools import product


def ceil_log2_plus_one(w):
    return w.bit_length()


def main():
    checks = 0
    # Rebuild the four sign patterns from p=1+2ek and q=p+2e.
    for e, k, r in product(range(3, 42), range(1, 13), range(1, 32, 2)):
        p, q = 1 + 2 * e * k, 1 + 2 * e * (k + 1)
        for s, t in product((-1, 1), repeat=2):
            sigma = (t - s) // 2
            if sigma and e % 2 == 0:
                continue
            n = r * p + 2 * sigma * k
            m = r * q + 2 * sigma * (k + 1)
            assert m * p + s == n * q + t
            x = m * p + s
            R = Fraction(r * e + sigma, e)
            assert e * x == (r * e + sigma) * p * q - sigma * q + e * t
            assert R == Fraction(x, p * q) + Fraction(sigma, e * p) - Fraction(t, p * q)
            if sigma:
                assert R.denominator == e
            else:
                assert R.denominator == 1 and r % 2 == 1
            checks += 1

    # The interval geometry gives the exact two-coordinate displacement bound.
    for W, E, D in product(range(1, 90), range(1, 45), range(0, 20)):
        e1 = E - D
        if e1 < 1 or 2 * E > W:
            continue
        M = W - 2 * E
        for z in range(-M, M + 2 * D + 1):
            assert abs(z) + abs(z - 2 * D) <= 2 * (M + D)
            checks += 1

    # Exact numerator congruence and integrality for all sign triples.
    for e1, E, r1, r2, s1, s2 in product(
        range(3, 35), range(3, 35), range(1, 20, 2), range(1, 20, 2), (-1, 0, 1), (-1, 0, 1)
    ):
        if e1 > E or (s1 and e1 % 2 == 0) or (s2 and E % 2 == 0):
            continue
        D, T = E - e1, 1 << (E - e1)
        R1, R2 = Fraction(r1 * e1 + s1, e1), Fraction(r2 * E + s2, E)
        N = e1 * E * (R2 - T * R1)
        assert N.denominator == 1
        assert (N + s2 * D) % E == 0
        if D and E >= 2 * D and s2:
            assert abs(N) >= D
        checks += 1

    # Scalar inequalities: f(M) < 7/4 and W^2 2^(-2K) < 1.
    for M in range(0, 10000):
        assert 16 * (M + 1) ** 2 < 49 * (2 ** M)
        checks += 1
    for W in range(1, 20000):
        K = ceil_log2_plus_one(W)
        assert W * W < 2 ** (2 * K)
        checks += 1

    # CRT periods in the three same-sign cases.
    for u in range(3, 2000, 2):
        h = 2 * u
        assert (4 * h) % 8 == 0 and (4 * h) % h == 0
        assert (4 * h) // 8 == u
        # For e=2u, the effective order is h2=4u and the common
        # 8/h2 congruence period is 2h2.
        h2 = 4 * u
        assert (2 * h2) % 8 == 0 and (2 * h2) % h2 == 0
        checks += 1

    # Fixed-target approximation error is O(e^2 2^-2b), below 2^-3b/2.
    # Use the exact algebraic square difference; the denominator in
    # |y-sqrt(2/3)|=(y^2-2/3)/(y+sqrt(2/3)) exceeds 1.
    for b in range(21, 200):
        e = 2 * b + 1
        delta = Fraction(3 * e * e + 1, 3 * (1 << (2 * b)))
        assert delta < Fraction(1, 1 << ((3 * b) // 2))
        checks += 1

    print(f"agent50 independent corrected-cofactor review checks: {checks} PASS")


if __name__ == "__main__":
    main()
