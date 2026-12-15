#!/usr/bin/env python3
"""Regression for Hudson-Williams (1983), Theorem 2.

The first two examples are sign-locked endpoint-only candidates with v2(K)=4:
one has order e and is a 32nd power; the other has order 2e and is exactly
a 16th power. Their neighboring integers at distance 2e are composite.
The third is the paper's P=2113 example, checking the other Whiteman branch.
"""
from math import gcd


def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def prime_divisors(n):
    out = set()
    d = 2
    while d * d <= n:
        if n % d == 0:
            out.add(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        out.add(n)
    return out


def v2(n):
    assert n > 0
    return (n & -n).bit_length() - 1


examples = [
    {
        "p": 4513, "e": 47, "K": 48, "order": 47,
        "a": -47, "b": 48, "c": 65, "d": 12,
        "x": 7, "u": -30, "v": 36, "w": -6,
        "C_mod_16": 0, "R": 3091, "branch": "B", "neighbor": 4419,
    },
    {
        "p": 2657, "e": 83, "K": 16, "order": 166,
        "a": 49, "b": 16, "c": 33, "d": 28,
        "x": -25, "u": -10, "v": 4, "w": 30,
        "C_mod_16": 8, "R": 1680, "branch": "B", "neighbor": 2823,
    },
    {
        "p": 2113, "e": 66, "K": 16, "order": 132,
        "a": 33, "b": 32, "c": -31, "d": 24,
        "x": -17, "u": 28, "v": -8, "w": 8,
        "C_mod_16": 8, "R": 1099, "branch": "A", "neighbor": None,
    },
]

for z in examples:
    p, e, K, order = z["p"], z["e"], z["K"], z["order"]
    a, b, c, d = z["a"], z["b"], z["c"], z["d"]
    x, u, v, w = z["x"], z["u"], z["v"], z["w"]

    assert is_prime(p)
    assert p % 32 == 1
    assert p - 1 == 2 * e * K
    assert v2(K) == 4
    assert order in (e, 2 * e)
    assert pow(2, order, p) == 1
    for q in prime_divisors(order):
        assert pow(2, order // q, p) != 1
    assert pow(2, (p - 1) // 16, p) == 1
    expected = 1 if z["C_mod_16"] == 0 else p - 1
    assert pow(2, (p - 1) // 32, p) == expected

    assert a % 4 == 1 and b % 4 == 0
    assert c % 4 == 1 and d % 2 == 0
    assert x % 8 == 7 and u % 2 == v % 2 == w % 2 == 0
    assert p == a * a + b * b
    assert p == c * c + 2 * d * d
    assert p == x * x + 2 * (u * u + v * v + w * w)
    assert 2 * x * v == u * u - 2 * u * w - w * w

    lhs = b * d * (x * x - 2 * v * v) % p
    rhs = a * c * (u * u + 2 * u * w - w * w) % p
    assert lhs == rhs

    C = b // 4 + d - 2 * (u + w)
    assert C % 16 == z["C_mod_16"]
    U = (u + w) // 4
    if z["branch"] == "A":
        B, D = b // 32, d // 8
        assert b % 32 == 0 and d % 8 == 0
        assert u % 4 == 0 and w % 4 == 0
        assert C % 16 == (8 * (B + D - U)) % 16
    else:
        Y, Z = b // 16, d // 4
        assert b % 32 == 16 and d % 8 == 4
        assert Y % 2 == 1 and Z % 2 == 1
        assert u % 4 == 2 and w % 4 == 2
        assert C % 16 == (8 * ((Y + Z) // 2 - U)) % 16

    numerator = (d * x + c * v) * (a * (u + w) - b * (u - w))
    denominator = 2 * b * d * (u * u + w * w)
    assert gcd(denominator, p) == 1
    R = numerator * pow(denominator, -1, p) % p
    assert R == z["R"]
    assert pow(R, 16, p) == 1
    assert pow(R, 8, p) == p - 1
    assert pow(R, C, p) == pow(2, (p - 1) // 32, p)

    if z["neighbor"] is not None:
        assert not is_prime(z["neighbor"])

print("PASS: Hudson-Williams Case B, P=4513 (order e, 32nd power)")
print("PASS: Hudson-Williams Case B, P=2657 (order 2e, not 32nd power)")
print("PASS: Hudson-Williams Case A, P=2113 (published reference example)")
