#!/usr/bin/env python3
"""Exact small-prime classification for A(n)^2+A(m)^2 == 2 (mod p)."""
from itertools import product

RIGID = (3, 5, 7, 11, 13)
WITNESSES = {
    17: (2, 4), 19: (5, 7), 23: (2, 7), 29: (5, 9),
    31: (0, 8), 37: (3, 10), 41: (0, 17), 43: (1, 6),
    47: (2, 5), 53: (1, 13), 59: (0, 18), 61: (1, 18), 67: (1, 7),
}

def A(n: int, p: int) -> int:
    return (n * n + 5 * n + 5) % p

def primes_through(n: int) -> list[int]:
    sieve = [True] * (n + 1)
    sieve[0:2] = [False, False]
    for q in range(2, int(n**0.5) + 1):
        if sieve[q]:
            for k in range(q * q, n + 1, q):
                sieve[k] = False
    return [q for q in range(2, n + 1) if sieve[q]]

for p in RIGID:
    image = {A(n, p) for n in range(p)}
    square_image = {x * x % p for x in image}
    sums = {(x, y) for x, y in product(square_image, repeat=2)
            if (x + y) % p == 2}
    assert sums == {(1, 1)}, (p, image, square_image, sums)

for p, (a, b) in WITNESSES.items():
    x, y = A(a, p), A(b, p)
    sx, sy = x * x % p, y * y % p
    assert (sx + sy) % p == 2, (p, a, b, x, y, sx, sy)
    assert (sx, sy) != (1, 1), (p, a, b, sx, sy)

small_odd_primes = [p for p in primes_through(67) if p != 2]
assert set(small_odd_primes) == set(RIGID) | set(WITNESSES)
print({
    "rigid_primes_through_67": list(RIGID),
    "nonrigid_witnesses_17_to_67": {
        p: {
            "a_b": list(WITNESSES[p]),
            "A_a_A_b": [A(WITNESSES[p][0], p), A(WITNESSES[p][1], p)],
            "squares": [A(WITNESSES[p][0], p)**2 % p,
                        A(WITNESSES[p][1], p)**2 % p],
        }
        for p in WITNESSES
    },
    "finite_prime_cases_checked": len(small_odd_primes),
})
