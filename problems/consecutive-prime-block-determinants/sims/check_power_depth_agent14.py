#!/usr/bin/env python3
"""Exact regression for the 2-primary power-depth lemma.

For ell-1 = 2*e*2^s*m with e,m odd, an element of order e has
power depth s+1; an element of order 2e has power depth s.
The cyclic-group equivalence is checked exhaustively for small groups.
"""

from math import gcd


def v2(n: int) -> int:
    assert n > 0
    return (n & -n).bit_length() - 1


# Check the cyclic-group criterion:
# g^a is a 2^r-th power in C_n iff ord(g^a) | n/2^r,
# whenever 2^r | n.
for n in range(1, 401):
    smax = v2(n)
    for r in range(smax + 1):
        power = 1 << r
        for a in range(n):
            order = n // gcd(n, a)
            exponent_condition = a % power == 0
            order_condition = (n // power) % order == 0
            assert exponent_condition == order_condition, (n, a, r, order)

# Exact endpoint-depth arithmetic, with odd e and odd cofactor m.
for e in range(1, 80, 2):
    for m in range(1, 80, 2):
        for s in range(0, 13):
            group_order = 2 * e * (1 << s) * m
            for order, depth in ((e, s + 1), (2 * e, s)):
                assert group_order % ((1 << depth) * order) == 0
                assert group_order % ((1 << (depth + 1)) * order) != 0

# Check the four sign-lock survivors' endpoint order assignment.
survivors = [
    (+1, 3, 0, "p", 2),  # order 2e
    (+1, 3, 3, "q", 1),  # order e
    (-1, 1, 0, "p", 1),  # order e
    (-1, 1, 3, "q", 2),  # order 2e
]
for t, e_mod4, k_mod4, endpoint, order_factor in survivors:
    assert endpoint == ("p" if k_mod4 == 0 else "q")
    assert order_factor in (1, 2)

# In particular, when v2(K)=4, the order-e orientations are 32nd powers,
# while the order-2e orientations are exactly 16th-power depth.
for t, e_mod4, k_mod4, endpoint, order_factor in survivors:
    K = 16 * 3
    e = 3 if e_mod4 == 3 else 1
    n = 2 * e * K
    order = order_factor * e
    depth = v2(n // order)
    assert depth == (5 if order_factor == 1 else 4)

print("PASS: cyclic power-residue/order equivalence for all n <= 400")
print("PASS: exact 2-primary depth for odd e,m and s <= 12")
print("PASS: sign-lock endpoint orders and the K=16 mod 32 refinement")
