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


def check_oa_complement_local(q: int, forms: list[tuple[int, int]]) -> None:
    r = len(forms)
    assert q >= 3 * r - 2 and r >= 3
    rows = [(x, y) for x in range(q) for y in range(q)]
    values = {row: tuple((a * row[0] + b * row[1]) % q for a, b in forms) for row in rows}
    base = values[(0, 0)]
    vertices = [row for row in rows if all(v != b for v, b in zip(values[row], base))]
    adj = {a: {b for b in vertices if a != b and all(x != y for x, y in zip(values[a], values[b]))} for a in vertices}
    expected_size = (q - 1) * (q + 1 - r)
    expected_degree = (q - r) ** 2 + r - 2
    assert len(vertices) == expected_size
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
            assert not same, (q, r, a, b, "twins")
            assert not opposite, (q, r, a, b, "anti-twins")


def legendre_symbol_local(a: int, p: int) -> int:
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def check_paley_local_both_sides(p: int, epsilon: int) -> None:
    assert p >= 17 and p % 4 == 1 and epsilon in (-1, 1)
    chi = lambda x: legendre_symbol_local(x, p)
    vertices = [a for a in range(1, p) if chi(a) == epsilon]
    adj = {a: {b for b in vertices if a != b and chi(a - b) == epsilon} for a in vertices}
    for i, a in enumerate(vertices):
        for b in vertices[i + 1:]:
            U = sum(chi((z - a) * (z - b)) for z in vertices if z != a and z != b)
            T = sum(chi(z * (z - a) * (z - b)) for z in range(p))
            assert 2 * U == -2 + epsilon * T, (p, epsilon, a, b, "character identity")
            assert T * T <= 4 * p, (p, epsilon, a, b, "Hasse bound")
            same = opposite = True
            for z in vertices:
                if z == a or z == b:
                    continue
                az, bz = int(z in adj[a]), int(z in adj[b])
                same &= az == bz
                opposite &= az + bz == 1
            assert not same, (p, epsilon, a, b, "twins")
            assert not opposite, (p, epsilon, a, b, "anti-twins")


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

    check_oa_complement_local(7, [(1, 0), (0, 1), (1, 1)])
    print("PASS: OA(49,3,7,2) complement local graph")
    check_oa_complement_local(11, [(1, 0), (0, 1), (1, 1), (1, 2)])
    print("PASS: OA(121,4,11,2) complement local graph")

    check_oa_complement_local(13, [(1, 0), (0, 1), (1, 1), (1, 2), (1, 3)])

    check_oa_complement_local(17, [(1, 0), (0, 1), (1, 1), (1, 2), (1, 3), (1, 4)])

    for p in (17, 29, 37, 41, 53):
        for epsilon in (-1, 1):
            check_paley_local_both_sides(p, epsilon)


if __name__ == "__main__":
    main()
