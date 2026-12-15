#!/usr/bin/env python3
"""Check the exact cofactor-matrix reduction for opposite-sign divisor pairs."""
from math import gcd, isqrt


def check_pair(e, k, t, p, q):
    assert e >= 3 and e % 2 == 1 and k >= 1 and t in (-1, 1)
    assert p == 1 + 2 * e * k
    assert q == p + 2 * e
    assert gcd(p, q) == 1
    assert pow(2, e, p) == (-t) % p
    assert pow(2, e, q) == t % q

    A, rem_a = divmod(2**e + t, p)
    B, rem_b = divmod(2**e - t, q)
    assert rem_a == rem_b == 0
    assert A > 0 and B > 0 and A % 2 == B % 2 == 1

    U = (p + q) // 2
    assert U == 1 + e * (2 * k + 1)
    V, W = (A - B) // 2, (A + B) // 2
    assert V > 0 and V % 2 == 0 and W > 0 and W % 2 == 1
    assert U * V - e * W == t
    assert U * W - e * V == 2**e
    assert p * q == U * U - e * e
    assert A * B == W * W - V * V
    assert (U * U - e * e) * (W * W - V * V) == 2 ** (2 * e) - 1

    numerator_v = e * 2**e + t * U
    numerator_w = U * 2**e + e * t
    assert numerator_v % (p * q) == 0
    assert V == numerator_v // (p * q)
    assert W == numerator_w // (p * q)

    assert U <= 2**e
    assert p * q <= (e + 1) * 2 ** (e - 1)
    bound = (isqrt(e * e + (e + 1) * 2 ** (e - 1)) - e - 1) // (2 * e)
    assert k <= bound


# Both are divisor-pair endpoints; each neighboring member is composite.
check_pair(47, 47, +1, 4419, 4513)
check_pair(83, 16, +1, 2657, 2823)

# Exhaustively check the single-divisibility equivalence on a finite grid.
checked = 0
for e in range(3, 32, 2):
    for k in range(1, 101):
        p = 1 + 2 * e * k
        q = p + 2 * e
        U = (p + q) // 2
        for t in (-1, +1):
            pair_condition = (2**e + t) % p == 0 and (2**e - t) % q == 0
            single_condition = (e * 2**e + t * U) % (p * q) == 0
            assert pair_condition == single_condition
            checked += 1

print("PASS: cofactor matrix identities for e=47 and e=83")
print(f"PASS: single-divisibility equivalence on {checked} small parameter cases")
