#!/usr/bin/env python3
"""Exact finite certificate for tau(n)^10 <= 2^447 * n.
No external libraries or floating-point arithmetic are used.
"""
from math import isqrt

assert 22**10 < 2 * 21**10  # after exponent 20, ratio is decreasing
primes = [p for p in range(2, 1024)
          if all(p % q for q in range(2, isqrt(p) + 1))]
assert len(primes) == 172
powers = {}
for p in primes:
    b = 0
    while any((a + 1)**10 > (1 << b)*p**a for a in range(21)):
        b += 1
    assert all((a + 1)**10 <= (1 << b)*p**a for a in range(21))
    powers[p] = b
assert sum(powers.values()) == 447
print(f"Checked {len(primes)} primes; sum of exponents = {sum(powers.values())}")
