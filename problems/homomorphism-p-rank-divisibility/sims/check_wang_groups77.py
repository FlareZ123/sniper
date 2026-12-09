#!/usr/bin/env python3
"""Finite brute-force checks of the cyclic-shift semidirect product."""
from itertools import product
from math import gcd


def normalize(x, m):
    a = x[0]
    return tuple((z - a) % m for z in x[1:])


def shift(n, p, m, j=1):
    x = (0,) + tuple(n)
    y = tuple(x[(i - j) % p] for i in range(p))
    return normalize(y, m)


def addn(a, b, m):
    return tuple((x + y) % m for x, y in zip(a, b))


def mul(x, y, p, m):
    n, j = x
    q, k = y
    shifted = q
    for _ in range(j):
        shifted = shift(shifted, p, m)
    return (addn(n, shifted, m), (j + k) % p)


def power(x, e, p, m):
    out = ((0,) * (p - 1), 0)
    for _ in range(e):
        out = mul(out, x, p, m)
    return out


def run(p, m, dmax=2):
    assert gcd(p, m) == 1
    N = list(product(range(m), repeat=p - 1))
    H = [(n, j) for n in N for j in range(p)]
    ident = ((0,) * (p - 1), 0)
    p_elements = [x for x in H if power(x, p, p, m) == ident]
    assert len(p_elements) == 1 + (p - 1) * (m ** (p - 1))
    generated = set()
    for x in p_elements:
        if x == ident:
            continue
        cyc = {power(x, k, p, m) for k in range(p)}
        generated.add(frozenset(cyc))
    assert len(generated) == m ** (p - 1)
    assert all(len(s) == p for s in generated)
    # A hom C_p^d -> H is an ordered commuting d-tuple of p-elements.
    for d in range(1, dmax + 1):
        cnt = 0
        for tup in product(p_elements, repeat=d):
            if all(mul(x, y, p, m) == mul(y, x, p, m)
                   for i, x in enumerate(tup) for y in tup[i + 1:]):
                cnt += 1
        expected = 1 + (p**d - 1) * m ** (p - 1)
        assert cnt == expected, (p, m, d, cnt, expected)
    print(f"PASS p={p}, m={m}, |H|={len(H)}, p-elements={len(p_elements)}, Sylow={len(generated)}")


if __name__ == "__main__":
    for p, m in ((2, 3), (3, 2), (3, 4), (5, 2)):
        run(p, m)
