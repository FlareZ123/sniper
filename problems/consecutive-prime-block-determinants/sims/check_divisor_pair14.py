#!/usr/bin/env python3
"""Exact small-exponent regression for the opposite-sign Mersenne factorization.

This is a finite arithmetic check only; it makes no claim about prime-pair
existence or an unbounded exclusion.
"""
from math import isqrt


def divisors_up_to_sqrt(n: int):
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            yield d


checked_pairs = 0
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
        admissible.append((e, x, y, z, v, s, t, r))

print(f"factor pairs checked: {checked_pairs}")
print(f"pairs satisfying the source congruence: {len(admissible)}")
for row in admissible:
    print("e,x,y,z,v,s,t,r =", row)
