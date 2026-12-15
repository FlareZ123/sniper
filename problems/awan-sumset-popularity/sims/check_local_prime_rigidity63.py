#!/usr/bin/env python3
"""Exact small-prime classification for A(n)^2+A(m)^2 == 2 (mod p)."""
from itertools import product
from math import comb, gcd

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


# Exact double representation satisfying the p=7,11,13 restrictions together.
h = 50_000
pairs = ((15_649, 47_968), (30_754, 45_954))
B = lambda n: comb(n + 4, 4)
Aint = lambda n: n * n + 5 * n + 5
D = B(pairs[0][0]) + B(pairs[0][1])
assert D == 223_141_174_815_749_190
assert B(pairs[1][0]) + B(pairs[1][1]) == D
assert all(h // 100 <= a <= b <= h and a + b > h for a, b in pairs)
assert D % 1001 == 0
assert all(B(n) % 1001 == 0 for pair in pairs for n in pair)
(a, b), (c, d) = pairs
g_plus = gcd((Aint(a) + Aint(c)) // 2, (Aint(b) + Aint(d)) // 2)
g_minus = gcd(abs(Aint(c) - Aint(a)) // 2, abs(Aint(b) - Aint(d)) // 2)
g = gcd(g_plus, g_minus)
assert (g_plus // g, g_minus // g) == (1001, 159)
assert (1001 * 159 * (1001 - 159) * (1001 + 159)) % 5005 == 0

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
    "finite_prime_cases_checked": len(small_odd_primes),\n    "triple_local_restriction_double_witness": {\n        "height": h, "D": D, "pairs": [list(pairs[0]), list(pairs[1])],\n        "primitive_rotation": [1001, 159],\n    },
})
