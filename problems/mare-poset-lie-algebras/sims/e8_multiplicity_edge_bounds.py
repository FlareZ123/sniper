#!/usr/bin/env python3
"""Reproduce the E8 trace-moment divisor table for 1 <= r <= 15.

Input to the arithmetic: 900 * r**2 divides m**3. For each prime p,
this forces v_p(m) >= ceil(v_p(900*r**2)/3). The graph argument in the
manuscript separately gives m >= max(247, 149*r + 1), and the table's
d_r properties sharpen this to m >= max(270, 150*r).
"""

from math import prod


def factorization(n: int) -> dict[int, int]:
    out: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def forced_divisor(r: int) -> int:
    factors = factorization(900 * r * r)
    return prod(p ** ((e + 2) // 3) for p, e in factors.items())


expected = [30, 60, 90, 60, 150, 180, 210, 120, 90, 300, 330, 180, 390, 420, 450]
expected_bounds = [270, 300, 450, 600, 750, 900, 1050, 1200, 1350, 1500, 1650, 1800, 1950, 2100, 2250]

print("r,d_r,lower_bound")
for r, (d_expected, bound_expected) in enumerate(zip(expected, expected_bounds), start=1):
    d = forced_divisor(r)
    bound = max(270, 150 * r)
    assert d == d_expected, (r, d, d_expected)
    assert d > r
    assert (150 * r) % d == 0
    assert (d ** 3) % (900 * r * r) == 0
    assert bound == bound_expected
    print(f"{r},{d},{bound}")
