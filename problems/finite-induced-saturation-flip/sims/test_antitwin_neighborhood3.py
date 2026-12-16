#!/usr/bin/env python3
"""Exact finite checks for the Paley local twin/anti-twin obstruction."""
from math import isqrt


def is_prime(n: int) -> bool:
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


def legendre(a: int, p: int) -> int:
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def check_prime(p: int) -> tuple[int, int]:
    assert p % 8 == 1 and p >= 17 and is_prime(p)
    squares = {x * x % p for x in range(1, p)}
    vertices = sorted(squares)
    adj = {x: {y for y in vertices if y != x and legendre(y - x, p) == 1} for x in vertices}
    k, lam = (p - 1) // 2, (p - 5) // 4
    assert len(vertices) == k and all(len(adj[x]) == lam for x in vertices)
    for i, x in enumerate(vertices):
        for y in vertices[i + 1:]:
            same = opposite = True
            U = 0
            for z in vertices:
                if z in (x, y):
                    continue
                ax, ay = int(y in adj[z]), int(x in adj[z])
                same &= ax == ay
                opposite &= ax + ay == 1
                U += legendre((z - x) * (z - y), p)
            assert not same, (p, x, y, "twins")
            assert not opposite, (p, x, y, "anti-twins")
            assert (2 * U + 2) ** 2 <= 4 * p
    assert (p - 7) ** 2 > 4 * p
    return k, lam


def main() -> None:
    primes = [p for p in range(17, 202) if p % 8 == 1 and is_prime(p)]
    for p in primes:
        k, lam = check_prime(p)
        print(f"p={p}: k={k}, lambda={lam}, local twin/anti-twin free")
    assert primes
    print(f"PASS: {len(primes)} Paley local graphs checked exactly")


if __name__ == "__main__":
    main()
