#!/usr/bin/env python3
"""Exact regression checks for the binomial-four gap-resultant lemma."""
from math import gcd


def A(n: int) -> int:
    return n * n + 5 * n + 5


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
    assert r % g == 0, (a, b, g, r)
    d = b - a
    assert (d * (a + b + 5)) % g == 0, (a, b, g)
    w = 2 * a + 5
    assert r == 4 * d * d * A(a) - (A(b) - A(a)) * d * (w - d)


def check_level(a: int, b: int) -> None:
    from math import comb
    D = comb(a + 4, 4) + comb(b + 4, 4)
    m = 12 * D + 1
    assert A(a) * A(a) + A(b) * A(b) == 2 * m
    q3 = 1
    for p, e in prime_factors(m):
        if p % 4 == 3:
            assert e % 2 == 0, (a, b, p, e)
            assert p % 20 in (11, 19), (a, b, p, e)
            q3 *= p ** (e // 2)
    assert resultant(a, b) % q3 == 0, (a, b, m, q3, resultant(a, b))
    assert gcd((b - a) * (a + b + 5), resultant(a, b)) % q3 == 0


def main() -> None:
    pairs = 0
    for a in range(0, 301):
        for b in range(a + 1, 301):
            check_pair(a, b)
            pairs += 1
    for a, b in [(1621, 2112), (1882, 1943), (14, 24), (17, 23), (5, 10), (1, 5), (10, 16), (1, 12)]:
        check_pair(a, b)
        check_level(a, b)
    print(f"PASS: {pairs} exact pair checks; 8 named level checks; resultant and 3-mod-4 square-part divisibility")


if __name__ == "__main__":
    main()
