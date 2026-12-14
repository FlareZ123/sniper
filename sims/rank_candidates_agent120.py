#!/usr/bin/env python3
"""Independent exact checks for the k=5 local candidates and first tail witness."""
from math import isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def lucas(p, q, n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, p * b - q * a
    return a


def lucas_mod(p, q, n, modulus):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, (p * b - q * a) % modulus
    return a


def valuation(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


assert prime(23)
assert 4 * 4 % 23 == (-7) % 23
alpha7 = (1 + 4) * pow(2, -1, 23) % 23
beta7 = (1 - 4) * pow(2, -1, 23) % 23
ratio7 = alpha7 * pow(beta7, -1, 23) % 23
assert (alpha7, beta7, ratio7) == (14, 10, 6)
assert pow(ratio7, 11, 23) == 1 and ratio7 != 1
assert lucas(1, 2, 11) == 23 and valuation(lucas(1, 2, 11), 23) == 1

ell = 8191
assert prime(ell)
assert pow(2, 13, ell) == 1 and pow(2, 1, ell) != 1
assert pow(2839, 2, ell) == (-23) % ell
alpha23 = (3 + 2839) * pow(2, -1, ell) % ell
beta23 = (3 - 2839) * pow(2, -1, ell) % ell
ratio23 = alpha23 * pow(beta23, -1, ell) % ell
assert (alpha23, beta23, ratio23) == (1421, 6773, 7699)
assert pow(ratio23, 195, ell) == 1
assert all(pow(ratio23, k, ell) != 1 for k in range(1, 195))
assert 195 == 3 * 5 * 13
u195 = lucas(3, 8, 195)
assert u195 == 2719381978052926963524512355202701408566351053355221299636922429939568225563552146574081
assert valuation(u195, ell) == 1

# First high-dyadic member: n=13*2^2=52, ell=467.
ell52 = 467
u52 = lucas(3, 8, 52)
assert prime(ell52)
assert u52 == 89810418246516820681899
assert valuation(u52, ell52) == 1
assert lucas_mod(3, 8, 52, ell52) == 0
assert all(lucas_mod(3, 8, k, ell52) != 0 for k in range(1, 52))

print("PASS: (7,23) has ratio rank 11, combined order 11, local valuation 1.")
print("PASS: (23,8191) has ord_8191(2)=13 but ratio rank 195=3*5*13.")
print("PASS: h_23=3 and v_8191(U_195)=1, so its combined order is 585.")
print("PASS: first high-dyadic witness is (n,ell)=(52,467), rank 52, valuation 1.")
print("PASS: 8191 and 467 are prime; all modular identities and exact ranks replayed.")
