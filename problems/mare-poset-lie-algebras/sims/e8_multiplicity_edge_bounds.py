#!/usr/bin/env python3
"""Reproduce the E8 trace-moment divisor table for 1 <= r <= 15.

The sixth-moment integrality condition is 900 * r**2 | m**3. For each
prime p, this forces v_p(m) >= ceil(v_p(900*r**2)/3). The representation
and connected-component argument separately gives m >= 247*r.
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
expected_bounds = [270, 540, 810, 1020, 1350, 1620, 1890, 2040, 2250, 2700, 2970, 3060, 3510, 3780, 4050]

print("r,d_r,lower_bound")
for r, (d_expected, bound_expected) in enumerate(zip(expected, expected_bounds), start=1):
    d = forced_divisor(r)
    bound = ((247 * r + d - 1) // d) * d
    assert d == d_expected, (r, d, d_expected)
    assert (d ** 3) % (900 * r * r) == 0
    assert bound == bound_expected
    print(f"{r},{d},{bound}")
