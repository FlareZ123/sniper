#!/usr/bin/env python3
"""Integer arithmetic threshold certificate for Agent69's regulus obstruction."""
from math import comb

def is_prime_power(q):
    # Its least divisor >1 is prime; divide it out completely.
    for p in range(2, q + 1):
        if q % p == 0:
            n = q
            while n % p == 0:
                n //= p
            return n == 1
    return False

def parameters(q):
    d = 1
    while comb(d + 3, 3) <= q * (q - 1):
        d += 1
    e = d - 1
    return e, q - e

count = 0
even = []
for q in range(41, 2058):
    if not is_prime_power(q):
        continue
    count += 1
    e, r = parameters(q)
    assert r >= e + 2 and r >= 4
    for y in range(e - 1):
        z = r - y - 1
        assert z > 0
        assert z * (r - 1 - y // z) > e + q * y // r, (q, y)
    assert r * comb(r, 3) > 2 * comb(q - 2, 3), q
    if q % 2 == 0:
        assert r * comb(r - 1, 2) > 2 * comb(2 * q - 3 - r, 2), q
        R = r - 1
        Y = (2 * q - 3 * r) // 2
        if Y >= 0:
            assert R > 2 * Y + 1
            assert R * comb(R, 3) > 2 * comb(R + Y, 3), q
        even.append((q, e, r, Y))
assert count == 322
assert [x[0] for x in even] == [64, 128, 256, 512, 1024, 2048]
gap = [q for q in range(14, 41) if is_prime_power(q)]
assert gap == [16, 17, 19, 23, 25, 27, 29, 31, 32, 37]
print("PASS", count, "prime powers, even parameters", even, "remaining", gap)
