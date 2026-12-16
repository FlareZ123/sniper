#!/usr/bin/env python3
"""Exact replay of the bounded-outlier congruence and two strict examples."""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd, isqrt


def divisors(n):
    return sorted({d for j in range(1, isqrt(n) + 1) if n % j == 0
                   for d in (j, n // j)})


def params(q, p, m, u, v):
    assert 0 < u < v and gcd(u, v) == gcd(p, q) == 1
    assert m * (v - u) <= v and p * m % v == 0
    d, g = gcd(v, p), gcd(u, p)
    k, h = v // d, u // g
    assert m % k == 0
    w0 = (-g * (m // k) * pow(d, -1, q)) % q
    return h * q, (m + h * w0) % (h * q)


def check_cover(q, p, templates, period):
    assert period % q == 0
    congruences = [(q, 0)] + [params(q, p, *x) for x in templates]
    assert all(period % mod == 0 for mod, _ in congruences)
    assert all(any(t % mod == r for mod, r in congruences)
               for t in range(period))
    for t in range(max(m for m, _, _ in templates) + 1, 1000):
        if t % q == 0:
            assert F(t, t * p // q) == F(q, p)
            continue
        for m, u, v in templates:
            mod, r = params(q, p, m, u, v)
            if t % mod != r:
                continue
            X = F(p * ((t - m) * v + m * u), q * v)
            Y = X * v / u
            assert X.denominator == Y.denominator == 1
            assert X >= F((t - 1) * p, q) and X < Y
            assert (t - m) / X + m / Y == F(q, p)
            break
        else:
            raise AssertionError(t)


def affine_group_pairs(q, p, rho):
    """Exhaustive feasible (c,e) pairs, using the pole-cancellation criterion."""
    B = ((rho - 1) * p + q - 1) // q
    good = set()
    for c in range(1, q + 1):
        for b in range(B, (rho * p - (q - c) * B) // c + 1):
            e = (c * b + p - 1) // p
            delta = F(e * p - c * b, p)
            if delta == 0:
                good.add((c, e))
                continue
            gaps = sorted({F(v - u, v) for u in divisors(gcd(p, b))
                           for v in range(u + 1, int(F(u, 1) / (1 - delta)) + 1)
                           if gcd(u, v) == 1}, reverse=True)

            @lru_cache(None)
            def reachable(left, start):
                if left == 0:
                    return True
                return any(f <= left and reachable(left - f, i)
                           for i, f in enumerate(gaps[start:], start))

            if reachable(delta, 0):
                good.add((c, e))
    return good


def can_pack(pairs, c, e):
    if c == e == 0:
        return True
    return any(a <= c and b <= e and can_pack(pairs, c-a, e-b)
               for a, b in pairs)


def main():
    t3 = [(2, 1, 2), (1, 2, 13), (6, 38, 39)]
    t4 = [(2, 1, 2), (5, 15, 17), (3, 15, 17), (1, 3, 5), (4, 17, 20)]
    check_cover(3, 247, t3, 6)
    check_cover(4, 85, t4, 12)
    assert all(d % 3 != -247 % 3 for d in divisors(247**2))
    assert all(d % 4 != -85 % 4 for d in divisors(85**2))
    pairs3 = affine_group_pairs(3, 247, 2)
    pairs4 = affine_group_pairs(4, 85, 2)
    assert pairs3 == {(1, 1), (1, 2), (2, 2)}
    assert pairs4 == {(1, 1), (1, 2), (2, 2), (3, 2)}
    assert not can_pack(pairs3, 3, 2) and not can_pack(pairs4, 4, 2)
    primes = [s for s in range(7, 500) if s % 3 == 1 and
              all(s % d for d in range(2, isqrt(s) + 1))]
    count = 0
    for s in primes:
        for r in primes:
            if 5*s <= 4*r < 6*s:
                check_cover(3, s*r, [(2, 1, 2), (1, 2, s), (6, 2*r, 3*s)], 6)
                count += 1
    print(f'PASS: exact 6/12-residue covers, affine exclusions, {count} prime-pair covers')


if __name__ == '__main__':
    main()
