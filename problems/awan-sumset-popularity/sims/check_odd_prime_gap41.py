#!/usr/bin/env python3
"""Exact regression checks for the binomial-four gap-resultant lemma."""
from math import comb, gcd


def A(n: int) -> int:
    return n * n + 5 * n + 5


def B(n: int) -> int:
    return comb(n + 4, 4)


def resultant(a: int, b: int) -> int:
    d = b - a
    return d * d * (d * d - 5)


def prime_factors(n: int):
    n = abs(n)
    p = 2
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            yield p, e
        p += 1 if p == 2 else 2
    if n > 1:
        yield n, 1


def check_pair(a: int, b: int) -> None:
    g = gcd(A(a), A(b))
    r = resultant(a, b)
    d = b - a
    assert r % g == 0, (a, b, g, r)
    assert (d * (a + b + 5)) % g == 0, (a, b, g)
    w = 2 * a + 5
    assert r == 4 * d * d * A(a) - (A(b) - A(a)) * d * (w - d)


def check_level(a: int, b: int) -> None:
    D = B(a) + B(b)
    m = 12 * D + 1
    assert A(a) * A(a) + A(b) * A(b) == 2 * m
    q3 = 1
    for p, e in prime_factors(m):
        if p % 4 == 3:
            assert e % 2 == 0, (a, b, p, e)
            assert p % 20 in (11, 19), (a, b, p, e)
            q3 *= p ** (e // 2)
    d = b - a
    gap_difference = d * (a + b + 5)
    assert resultant(a, b) % q3 == 0
    assert gap_difference % q3 == 0
    assert gcd(gap_difference, resultant(a, b)) % q3 == 0
    assert q3 <= gap_difference


def check_large_inert_prime_bound(a: int, b: int, h: int) -> None:
    D = B(a) + B(b)
    m = 12 * D + 1
    inert = [p for p, _ in prime_factors(m) if p % 4 == 3]
    pairs = [(x, y) for x in range(h + 1) for y in range(x, h + 1)
             if B(x) + B(y) == D]
    if any(2 * p > h for p in inert):
        assert len(pairs) <= 10, (a, b, h, m, inert, pairs)
    if any(p > h for p in inert):
        assert len(pairs) <= 1, (a, b, h, m, inert, pairs)


def main() -> None:
    pairs = 0
    for a in range(0, 301):
        for b in range(a + 1, 301):
            check_pair(a, b)
            pairs += 1
    for a, b in [(1621, 2112), (1882, 1943), (14, 24), (17, 23),
                 (5, 10), (1, 5), (10, 16), (1, 12)]:
        check_pair(a, b)
        check_level(a, b)
    for a, b, h in [(1, 5, 5), (10, 16, 16), (1, 12, 12), (10, 10, 10)]:
        check_large_inert_prime_bound(a, b, h)
    print(f"PASS: {pairs} exact pair checks; 8 named levels; inert-prime filters and conditional uniqueness")


if __name__ == "__main__":
    main()
