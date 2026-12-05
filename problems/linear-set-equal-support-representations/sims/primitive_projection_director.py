#!/usr/bin/env python3
"""Finite diagnostics for the primitive projection theorem (not proof premises)."""
from itertools import combinations_with_replacement, combinations
from math import gcd


def arithmetic():
    checks = 0
    for q in range(2, 14):
        for n in range(2, 61):
            Q = q**n
            seen = {}
            for i, j in combinations_with_replacement(range(1, n), 2):
                r = ((q**i - 1) * (q**j - 1)) % (Q - 1)
                assert r not in seen, (q, n, (i, j), seen.get(r))
                seen[r] = (i, j)
                checks += 1
    print('exponent-product residues:', checks, 'PASS')


def mul(a, b, Q, modulus):
    c = 0
    while b:
        if b & 1:
            c ^= a
        b >>= 1
        a <<= 1
        if a & Q:
            a ^= modulus
    return c


def binary(n, modulus):
    Q = 1 << n
    tab = [[mul(a, b, Q, modulus) for b in range(Q)] for a in range(Q)]
    assert all(len(set(row)) == Q for row in tab[1:])  # field check
    pow2 = [[x for x in range(Q)]]
    for _ in range(1, n):
        pow2.append([tab[x][x] for x in pow2[-1]])
    inv = [0] + [tab[x].index(1) for x in range(1, Q)]
    powers = [[tab[pow2[i][x]][inv[x]] for x in range(1, Q)] for i in range(1, n)]
    target = set(range(1, Q))
    for i, p in enumerate(powers, 1):
        assert (set(p) == target) == (gcd(i, n) == 1)
    checked = 0
    for i, j in combinations(range(n - 1), 2):
        u, v = powers[i], powers[j]
        for a in range(1, Q):
            av = tab[a]
            slopes = {x ^ av[y] for x, y in zip(u, v)}
            assert slopes != target, (n, i + 1, j + 1, a)
            checked += 1
    print(f'GF(2^{n}) one-exponent and {checked} normalized two-exponent scalar maps: PASS')


if __name__ == '__main__':
    arithmetic()
    for degree, modulus in [(3, 0xb), (4, 0x13), (5, 0x25), (6, 0x43), (7, 0x83), (8, 0x11d)]:
        binary(degree, modulus)
