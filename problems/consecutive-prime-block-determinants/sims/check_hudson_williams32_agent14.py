#!/usr/bin/env python3
"""Regression for Hudson-Williams (1983), Theorem 2, on two endpoints.

Both examples have v2(K)=4. The first has order e and is a 32nd power;
the second has order 2e and is exactly a 16th power. Each is endpoint-only:
the neighboring integer at distance 2e is composite.
"""

from math import gcd, isqrt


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


def v2(n):
    assert n > 0
    return (n & -n).bit_length() - 1


examples = [
    {
        "p": 4513, "e": 47, "K": 48, "order": 47,
        "sign": +1, "a": -47, "b": 48, "c": 65, "d": 12,
        "x": 7, "u": -30, "v": 36, "w": -6,
        "C_mod_16": 0, "R": 3091, "neighbor": 4419,
    },
    {
        "p": 2657, "e": 83, "K": 16, "order": 166,
        "sign": -1, "a": 49, "b": 16, "c": 33, "d": 28,
        "x": -25, "u": -10, "v": 4, "w": 30,
        "C_mod_16": 8, "R": 1680, "neighbor": 2823,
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
    for prime_divisor in (2, e):
        if order % prime_divisor == 0:
            assert pow(2, order // prime_divisor, p) != 1
    assert pow(2, (p - 1) // 16, p) == 1
    assert pow(2, (p - 1) // 32, p) == (1 if order == e else p - 1)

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
    numerator = (d * x + c * v) * (a * (u + w) - b * (u - w))
    denominator = 2 * b * d * (u * u + w * w)
    assert gcd(denominator, p) == 1
    R = numerator * pow(denominator, -1, p) % p
    assert R == z["R"]
    assert pow(R, 16, p) == 1
    assert pow(R, 8, p) == p - 1
    assert pow(R, C, p) == pow(2, (p - 1) // 32, p)

    # These are not full source-compatible prime pairs.
    assert not is_prime(z["neighbor"])

print("PASS: Hudson-Williams 32nd-power formula for P=4513 (order e)")
print("PASS: Hudson-Williams 32nd-power formula for P=2657 (order 2e)")
