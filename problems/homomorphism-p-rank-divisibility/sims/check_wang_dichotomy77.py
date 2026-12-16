#!/usr/bin/env python3
"""Deterministic small-parameter check of the rank-one p-adic construction."""
from math import gcd


def valuation(n: int, p: int) -> int:
    assert n > 0 and p > 1
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def principal_root(p: int, a: int, b: int) -> int:
    """Unique x in 1+pZ/p^a with x^(p-1)=-1/b mod p^a."""
    mod = p**a
    u = (-pow(b, -1, mod)) % mod
    assert u % p == 1 % p
    if a == 1:
        return 1
    e = pow(p - 1, -1, p ** (a - 1))
    x = pow(u, e, mod)
    assert x % p == 1 % p
    assert pow(x, p - 1, mod) == u
    return x


def crt_with_pprime_part(y: int, p_power: int, d: int) -> int:
    """m=y mod p_power, m=1 mod d; d is coprime to p_power."""
    if d == 1:
        m = y
    else:
        t = ((1 - y) * pow(p_power, -1, d)) % d
        m = y + p_power * t
    if m < 2:
        m += p_power * d
    assert m % p_power == y % p_power
    assert m % d == 1 % d
    return m


def build(p: int, d: int, a: int, pprime_part: int) -> tuple[int, int]:
    assert p >= 2 and d >= 1 and a >= 1
    assert gcd(p, pprime_part) == 1
    b = p**d - 1
    root_a = principal_root(p, a, b)
    root_next = principal_root(p, a + 1, b)
    assert root_next % (p**a) == root_a
    # Choose any lift other than the unique next-level root.
    y = next(root_a + t * p**a for t in range(p)
             if (root_a + t * p**a) % (p ** (a + 1)) != root_next)
    m = crt_with_pprime_part(y, p ** (a + 1), pprime_part)
    assert gcd(m, p * pprime_part) == 1
    count = 1 + b * m ** (p - 1)
    assert count % (p**a) == 0
    assert count % (p ** (a + 1)) != 0
    return m, count


def main() -> None:
    cases = 0
    for p in (2, 3, 5, 7, 11):
        for d in (1, 2, 3):
            for a in range(1, 9):
                for D in (1, 2, 6, 10):
                    if gcd(p, D) != 1:
                        continue
                    m, count = build(p, d, a, D)
                    assert valuation(count, p) == a
                    cases += 1
    print(f"PASS: {cases} cases; p in {{2,3,5,7,11}}, d=1..3, a=1..8, CRT p'-parts {{1,2,6,10}} where coprime")


if __name__ == "__main__":
    main()
