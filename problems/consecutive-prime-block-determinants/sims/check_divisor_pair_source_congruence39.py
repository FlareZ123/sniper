#!/usr/bin/env python3
"""Exact audit of both congruences in the opposite-sign Mersenne reduction."""
from math import isqrt

checked = 0
sum_only = []
fully_source_admissible = []
for e in range(1, 21):
    a = 1 << e
    N = (1 << (2 * e)) - 1
    for x in range(1, isqrt(N) + 1):
        if N % x:
            continue
        y = N // x
        if x >= y:
            continue
        checked += 1
        z, rem = divmod(x + y - 2 * a, 2)
        assert rem == 0 and z >= 0
        v = (y - x) // 2
        assert x == a + z - v and y == a + z + v
        assert v * v == z * z + 1 + z * (1 << (e + 1))
        if z == 0:
            assert (x, y) == (a - 1, a + 1)
            continue
        if z % (4 * e):
            continue
        s = z // (4 * e)
        residue = (2 * s) % e
        if residue not in (1 % e, (-1) % e):
            continue
        t = 1 if residue == 1 % e else -1
        r, rem = divmod(2 * s - t, e)
        assert rem == 0 and r > 0 and r % 2 == 1
        row = (e, x, y, z, v, s, t, r)
        sum_only.append(row)
        # Original source also defines v = 2e*V + t for integer V.
        if (v - t) % (2 * e) == 0:
            V = (v - t) // (2 * e)
            assert V > 0
            fully_source_admissible.append(row)

assert checked == 594, checked
assert len(sum_only) == 8, len(sum_only)
assert len(fully_source_admissible) == 7, len(fully_source_admissible)
rejected = [row for row in sum_only if row not in fully_source_admissible]
assert rejected == [(7, 43, 381, 84, 169, 3, -1, 1)]
for e, x, y, z, v, s, t, r in rejected:
    print(f"REJECTED missing v-congruence: e={e}, x={x}, y={y}, z={z}, v={v}, s={s}, t={t}, r={r}, v mod 2e={v%(2*e)}")
print(f"factor pairs checked: {checked}")
print(f"pairs satisfying sum congruence only: {len(sum_only)}")
print(f"pairs satisfying both source congruences: {len(fully_source_admissible)}")
