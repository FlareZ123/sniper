#!/usr/bin/env python3
"""Exact small-exponent regression for the opposite-sign Mersenne factorization.

This is a finite arithmetic check only; it makes no claim about prime-pair
existence or an unbounded exclusion.
"""
from math import gcd, isqrt


def divisors_up_to_sqrt(n: int):
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            yield d


checked_pairs = 0
crossed_pairs = 0
admissible = []
for e in range(1, 21):
    a = 1 << e
    mersenne = (1 << (2 * e)) - 1
    for x in divisors_up_to_sqrt(mersenne):
        y = mersenne // x
        if x >= y:
            continue
        checked_pairs += 1
        assert x * y == mersenne
        assert x % 2 == y % 2 == 1
        z, rem = divmod(x + y - 2 * a, 2)
        assert rem == 0 and z >= 0
        v = (y - x) // 2
        assert v > 0
        assert x == a + z - v and y == a + z + v
        assert v * v == z * z + 1 + z * (1 << (e + 1))

        if z > 0:
            c = v - z
            assert c > 0 and x == a - c
            assert (c * c - 1) % x == 0
            X = gcd(x, c - 1)
            Y, rem = divmod(x, X)
            assert rem == 0 and gcd(X, Y) == 1
            assert (c - 1) % X == 0 and (c + 1) % Y == 0
            A, remA = divmod(a - 1, X)
            B, remB = divmod(a + 1, Y)
            assert remA == remB == 0
            d_minus, d_plus = B - X, A - Y
            assert d_minus > 0 and d_plus > 0
            assert x == X * Y and y == A * B
            assert d_minus * d_plus == 2 * z
            assert Y * d_minus - X * d_plus == 2
            assert d_minus % 2 == d_plus % 2 == 0
            g_minus, g_plus = d_minus // 2, d_plus // 2
            assert Y * g_minus - X * g_plus == 1
            assert g_minus * g_plus == z // 2
            assert gcd(g_minus, g_plus) == 1
            crossed_pairs += 1

        if z == 0:
            assert (x, y) == (a - 1, a + 1)
            continue
        if z % (4 * e):
            continue
        s = z // (4 * e)
        if (2 * s) % e not in (1 % e, (-1) % e):
            continue
        t = 1 if (2 * s) % e == 1 % e else -1
        r, rem = divmod(2 * s - t, e)
        assert rem == 0 and r > 0 and r % 2 == 1
        c = v - z
        X = gcd(x, c - 1)
        Y = x // X
        A = (a - 1) // X
        B = (a + 1) // Y
        g_minus = (B - X) // 2
        g_plus = (A - Y) // 2
        assert Y * g_minus - X * g_plus == 1
        assert g_minus * g_plus == 2 * e * s
        if t == 1:
            assert (Y * g_minus - 1) % e == 0
            assert (X * g_plus) % e == 0
        else:
            assert (Y * g_minus) % e == 0
            assert (X * g_plus + 1) % e == 0
        admissible.append((e, x, y, z, v, s, t, r))

print(f"factor pairs checked: {checked_pairs}")
print(f"nontrivial crossed factorizations checked: {crossed_pairs}")
print(f"pairs satisfying the source congruence: {len(admissible)}")
for row in admissible:
    print("e,x,y,z,v,s,t,r =", row)
