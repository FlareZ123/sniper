#!/usr/bin/env python3
"""Exact scalar regressions for the mutual-pair packing proof.
No claim that the finite sample proves the asymptotic theorem or scans primes.
"""
from fractions import Fraction
from itertools import product


def cofactor_checks():
    count = 0
    for e, k, r, s, t in product(range(3, 42), range(1, 13), range(1, 18, 2), (-1, 1), (-1, 1)):
        p, q = 1 + 2 * e * k, 1 + 2 * e * (k + 1)
        sigma = (t - s) // 2
        n = r * p + 2 * sigma * k
        m = r * q + 2 * sigma * (k + 1)
        x = n * q + t  # generic exact integer, not assumed a power of two
        assert m * p + s == x
        assert m - n == 2 * e * r + 2 * sigma
        assert n > 0 and n % 2 == 1 and m % 2 == 1
        assert e * x == (e * r + sigma) * p * q - sigma * q + e * t
        R = Fraction(r * e + sigma, e)
        assert R == Fraction(x, p * q) + Fraction(sigma, e * p) - Fraction(t, p * q)
        assert R.denominator == (1 if sigma == 0 else e)
        count += 1
    return count


def residue_checks():
    count = 0
    for E in range(3, 160):
        for D in range(1, E // 2 + 1):
            e = E - D
            T = 1 << D
            for r, u, s, t in product((1, 3, 5), (1, 3, 5), (-1, 0, 1), (-1, 0, 1)):
                N = e * E * (u - T * r) + e * t - E * T * s
                assert N == E * (e * (u - T * r) - T * s + t) - t * D
                assert (N + t * D) % E == 0
                if abs(N) < D:
                    assert t == 0 and N == 0
                if abs(N) < E - D:
                    assert N == -t * D
                    assert (T * s - t) % e == 0
                count += 1
    return count


def dyadic_checks():
    count = hits = central_hits = unresolved_small = large = 0
    # Finite exact checks of both branches; d<=48 deliberately includes
    # small moduli where the asymptotic central-size disjunction can fail.
    for d in list(range(3, 49)) + [64, 80, 96, 128, 192, 256, 512]:
        power = 1 << d
        for mu in range(1, 12, 2):
            for delta in range(-4 * d + 1, 4 * d, 2):
                if (power + delta) % mu:
                    continue
                m = (power + delta) // mu
                if m <= 2:
                    continue
                rem = 1
                for g in range(1, 6 * d + 1):
                    rem = (rem * 2) % m
                    k, r = divmod(g, d)
                    u = (1 << r) * (-delta) ** k
                    v = (-delta) ** (k + 1)
                    assert (rem - u) % m == 0
                    assert (rem * (1 << (d - r)) - v) % m == 0
                    count += 1
                    if d >= 128:
                        # Uniform explicit finite version of the polynomial-
                        # versus-exponential argument, independent of rem.
                        assert abs(u) + 1 < m or (r > 0 and abs(v) + (1 << (d - r)) < m)
                        large += 1
                    if rem not in (1, m - 1):
                        continue
                    s = 1 if rem == 1 else -1
                    hits += 1
                    first = abs(u - s) < m
                    second = r > 0 and abs(v - s * (1 << (d - r))) < m
                    if first or second:
                        assert r == 0 and abs(delta) == 1
                        central_hits += 1
                    else:
                        unresolved_small += 1
    return count, hits, central_hits, unresolved_small, large


def geometric_checks():
    count = 0
    for D in range(3, 200):
        for M in range(0, 150):
            assert (M + D) ** 2 <= D**2 * (1 << M)
            count += 1
    return count


if __name__ == '__main__':
    c = cofactor_checks()
    r = residue_checks()
    d, hits, central, small, large = dyadic_checks()
    g = geometric_checks()
    print(f'PASS cofactor={c} residues={r} dyadic={d} dyadic_congruences={hits} central_hits={central} small_unresolved={small} uniform_large={large} geometric={g}')
