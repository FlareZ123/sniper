#!/usr/bin/env python3
"""Independent exact census and gcd reconstruction for the Mersenne divisor-pair reduction.

Finite evidence only: no prime-pair existence or unbounded exclusion is claimed.
"""
from math import gcd, isqrt

checked_pairs = 0
admissible = []
for e in range(1, 21):
    a = 1 << e
    N = (1 << (2 * e)) - 1
    for x in range(1, isqrt(N) + 1):
        if N % x:
            continue
        y = N // x
        if x >= y:
            continue
        checked_pairs += 1
        assert x * y == N
        assert x & 1 and y & 1

        z, rem = divmod(x + y - 2 * a, 2)
        assert rem == 0 and z >= 0
        v = (y - x) // 2
        assert v > 0
        assert x == a + z - v and y == a + z + v
        assert v * v == z * z + 1 + z * (1 << (e + 1))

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
        assert rem == 0 and r > 0 and r & 1

        p = gcd(x, a + t)
        n = gcd(x, a - t)
        m = gcd(y, a + t)
        q = gcd(y, a - t)
        assert gcd(a + t, a - t) == 1
        assert x == n * p and y == m * q
        assert a + t == m * p and a - t == n * q
        assert x + y - 2 * a == (m - n) * (q - p)
        assert y - x == (m + n) * (q - p) + 2 * t
        admissible.append((e, x, y, z, v, s, t, r, p, q))

assert checked_pairs == 594, checked_pairs
assert len(admissible) == 8, len(admissible)
assert all(row[8] == 1 for row in admissible), admissible
print(f"factor pairs checked: {checked_pairs}")
print(f"nontrivial source-congruence tuples: {len(admissible)}")
print("all reconstructed p=gcd(x,2^e+t) are 1: PASS")
for row in admissible:
    print("e,x,y,z,v,s,t,r,p,q =", row)
