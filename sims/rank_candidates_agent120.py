#!/usr/bin/env python3
"""Independent exact checks for k=5 local candidates and Lucas witnesses."""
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


# (d, ell) = (7, 23): the local ratio rank really is 11.
assert prime(23)
assert 4 * 4 % 23 == (-7) % 23
alpha7 = (1 + 4) * pow(2, -1, 23) % 23
beta7 = (1 - 4) * pow(2, -1, 23) % 23
ratio7 = alpha7 * pow(beta7, -1, 23) % 23
assert (alpha7, beta7, ratio7) == (14, 10, 6)
assert pow(ratio7, 11, 23) == 1 and ratio7 != 1
assert lucas(1, 2, 11) == 23 and valuation(lucas(1, 2, 11), 23) == 1

# (d, ell) = (23, 8191): ord_ell(2)=13 is not the A109 rank.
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

# First d=23 high-dyadic member: n=52, ell=467, exact rank and valuation.
ell467 = 467
u52_d23 = lucas(3, 8, 52)
assert prime(ell467)
assert u52_d23 == 89810418246516820681899
assert valuation(u52_d23, ell467) == 1
assert lucas_mod(3, 8, 52, ell467) == 0
assert all(lucas_mod(3, 8, k, ell467) != 0 for k in range(1, 52))

# First d=7 high-dyadic member: n=52, q=53, exact rank and valuation.
q53 = 53
assert prime(q53)
assert 24 * 24 % q53 == (-7) % q53
alpha7_53 = (1 + 24) * pow(2, -1, q53) % q53
beta7_53 = (1 - 24) * pow(2, -1, q53) % q53
ratio7_53 = alpha7_53 * pow(beta7_53, -1, q53) % q53
assert (alpha7_53, beta7_53, ratio7_53) == (39, 15, 45)
assert pow(ratio7_53, 52, q53) == 1
assert all(pow(ratio7_53, k, q53) != 1 for k in range(1, 52))
w52 = lucas(1, 2, 52)
assert w52 == 2964237 and valuation(w52, q53) == 1
assert lucas_mod(1, 2, 52, q53) == 0
assert all(lucas_mod(1, 2, k, q53) != 0 for k in range(1, 52))

print("PASS: (7,23) has ratio rank 11, combined order 11, local valuation 1.")
print("PASS: (23,8191) has ord_8191(2)=13 but ratio rank 195=3*5*13.")
print("PASS: h_23=3 and v_8191(U_195)=1, so its combined order is 585.")
print("PASS: d=23 first high-dyadic witness (n,ell)=(52,467), rank 52, valuation 1.")
print("PASS: d=7 first high-dyadic witness (n,q)=(52,53), rank 52, valuation 1.")
print("PASS: 8191, 467 and 53 are prime; all modular identities and exact ranks replayed.")
