#!/usr/bin/env python3
"""Exact local-prime classification and collision regression for A(n)=n^2+5n+5."""
from itertools import product
from math import comb, gcd

RIGID = (3, 5, 7, 11, 13)
WITNESSES = {
    17: (2, 4), 19: (5, 7), 23: (2, 7), 29: (5, 9),
    31: (0, 8), 37: (3, 10), 41: (0, 17), 43: (1, 6),
    47: (2, 5), 53: (1, 13), 59: (0, 18), 61: (1, 18), 67: (1, 7),
}

def A_mod(n: int, p: int) -> int:
    return (n * n + 5 * n + 5) % p

def A(n: int) -> int:
    return n * n + 5 * n + 5

def B(n: int) -> int:
    return comb(n + 4, 4)

# Finite regression for the Hensel-surjectivity statement (the proof is in the note).
prime_power_lifts_checked = 0
for prime in RIGID:
    for exponent in range(1, 5):
        modulus = prime ** exponent
        image = {A(n) ** 2 % modulus for n in range(modulus)}
        targets = {1 + prime * t for t in range(prime ** (exponent - 1))}
        assert targets <= image, (prime, exponent, targets - image)
        prime_power_lifts_checked += len(targets)

def primes_through(n: int) -> list[int]:
    sieve = [True] * (n + 1)
    sieve[0:2] = [False, False]
    for q in range(2, int(n**0.5) + 1):
        if sieve[q]:
            for k in range(q * q, n + 1, q):
                sieve[k] = False
    return [q for q in range(2, n + 1) if sieve[q]]

for prime in RIGID:
    image = {A_mod(n, prime) for n in range(prime)}
    square_image = {x * x % prime for x in image}
    sums = {(x, y) for x, y in product(square_image, repeat=2)
            if (x + y) % prime == 2}
    assert sums == {(1, 1)}, (prime, image, square_image, sums)

for prime, (a, b) in WITNESSES.items():
    x, y = A_mod(a, prime), A_mod(b, prime)
    sx, sy = x * x % prime, y * y % prime
    assert (sx + sy) % prime == 2, (prime, a, b, x, y, sx, sy)
    assert (sx, sy) != (1, 1), (prime, a, b, sx, sy)

COLLISIONS = (
    (50_000, 223_141_174_815_749_190,
     ((15_649, 47_968), (30_754, 45_954)), (1001, 159)),
    (150_000, 11_491_171_462_432_636_975,
     ((65_713, 126_629), (92_441, 119_326)), (40593, 5668)),
    (250_000, 154_698_782_943_019_725_410,
     ((39_036, 246_804), (168_398, 232_228)), (276815, 64681)),
)

for h, expected_D, pairs, expected_rotation in COLLISIONS:
    (a, b), (c, d) = pairs
    D = B(a) + B(b)
    assert D == expected_D
    assert B(c) + B(d) == D
    assert all(h // 100 <= x <= y <= h and x + y > h
               for x, y in pairs)
    assert D % 1001 == 0
    assert all(B(n) % 1001 == 0 for pair in pairs for n in pair)

    g_plus = gcd((A(a) + A(c)) // 2, (A(b) + A(d)) // 2)
    g_minus = gcd(abs(A(c) - A(a)) // 2, abs(A(d) - A(b)) // 2)
    common = gcd(g_plus, g_minus)
    rotation = (g_plus // common, g_minus // common)
    assert rotation == expected_rotation, (h, rotation, expected_rotation)
    p, q = rotation
    assert (p * q * (p - q) * (p + q)) % 5005 == 0
    assert all(D % r == 0 for r in (7, 11, 13))

small_odd_primes = [p for p in primes_through(67) if p != 2]
assert set(small_odd_primes) == set(RIGID) | set(WITNESSES)

print({
    "rigid_primes_through_67": list(RIGID),
    "nonrigid_witness_count": len(WITNESSES),
    "finite_prime_cases_checked": len(small_odd_primes),
    "prime_power_lift_targets_checked": prime_power_lifts_checked,
    "exact_1001_divisible_double_levels": [
        {"h": h, "D": D, "pairs": [list(pairs[0]), list(pairs[1])],
         "primitive_rotation": list(rotation)}
        for h, D, pairs, rotation in COLLISIONS
    ],
})

# CI regression includes the prime-power Hensel image checks through exponent four.
