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


def check_kneser(m: int) -> None:
    from itertools import combinations
    assert m >= 6
    vertices = list(combinations(range(m), 2))
    adj = {a: {b for b in vertices if a != b and set(a).isdisjoint(b)} for a in vertices}
    expected_degree = (m - 2) * (m - 3) // 2
    assert all(len(adj[a]) == expected_degree for a in vertices)
    for i, a in enumerate(vertices):
        for b in vertices[i + 1:]:
            same = opposite = True
            for z in vertices:
                if z == a or z == b:
                    continue
                az, bz = int(z in adj[a]), int(z in adj[b])
                same &= az == bz
                opposite &= az + bz == 1
            assert not same, (m, a, b, "twins")
            assert not opposite, (m, a, b, "anti-twins")


def check_cyclic_latin_local(n: int) -> None:
    assert n >= 7
    vertices = [(i, j) for i in range(1, n) for j in range(1, n) if (i + j) % n != 0]
    adj = {
        a: {b for b in vertices if a != b and a[0] != b[0] and a[1] != b[1] and sum(a) % n != sum(b) % n}
        for a in vertices
    }
    expected_degree = n * n - 6 * n + 10
    assert len(vertices) == (n - 1) * (n - 2)
    assert all(len(adj[a]) == expected_degree for a in vertices)
    for i, a in enumerate(vertices):
        for b in vertices[i + 1:]:
            same = opposite = True
            for z in vertices:
                if z == a or z == b:
                    continue
                az, bz = int(z in adj[a]), int(z in adj[b])
                same &= az == bz
                opposite &= az + bz == 1
            assert not same, (n, a, b, "twins")
            assert not opposite, (n, a, b, "anti-twins")


def main() -> None:
    primes = [p for p in range(17, 202) if p % 8 == 1 and is_prime(p)]
    for p in primes:
        k, lam = check_prime(p)
        print(f"p={p}: k={k}, lambda={lam}, local twin/anti-twin free")
    assert primes
    print(f"PASS: {len(primes)} Paley local graphs checked exactly")
    for m in range(6, 15):
        check_kneser(m)
        print(f"m={m}: KG(m,2) local card twin/anti-twin free")
    print("PASS: Kneser local graphs checked exactly")
    for n in range(7, 15):
        check_cyclic_latin_local(n)
        print(f"n={n}: cyclic Latin-square complement local card twin/anti-twin free")
    print("PASS: cyclic Latin-square local graphs checked exactly")


if __name__ == "__main__":
    main()
