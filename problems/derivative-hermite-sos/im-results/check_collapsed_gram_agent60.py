#!/usr/bin/env python3
"""Independent exact test of the compressed all-derivative Bezout Gram formula.

No input from the author checker. Polynomials are formed by ordinary product
and differentiation; all arithmetic is Fraction. This is diagnostic evidence,
not the proof of the all-parameter identity.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial


def mul(a, b):
    c = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def product(xs):
    a = [F(1)]
    for x in xs:
        a = mul(a, [F(-x), F(1)])
    return a


def derivative(a, k):
    for _ in range(k):
        a = [i*a[i] for i in range(1, len(a))]
    return a


def elementary_product(xs, k):
    """e_k(t-x : x in xs), obtained by a differentiated product."""
    n = len(xs)
    return [v/factorial(n-k) for v in derivative(product(xs), n-k)]


def bezout(f):
    """Coefficient matrix of (f(t)f'(u)-f(u)f'(t))/(t-u)."""
    r = len(f)-1
    g = derivative(f, 1)
    B = [[F(0)]*r for _ in range(r)]
    for a, ca in enumerate(f):
        for b, cb in enumerate(g):
            if a > b:
                for j in range(a-b):
                    B[a-1-j][b+j] += ca*cb
            elif a < b:
                for j in range(b-a):
                    B[b-1-j][a+j] -= ca*cb
    return B


def compressed_gram(xs, r):
    n = len(xs)
    s = r-1
    assert n >= 2*s
    C = comb(n, r)
    B = [[F(0)]*r for _ in range(r)]
    outer = F(n-s, C*C)
    columns = 0

    def add(w, h):
        nonlocal columns
        assert w >= 0
        if not w:
            return
        assert len(h) == r
        columns += 1
        for i in range(r):
            for j in range(r):
                B[i][j] += w*h[i]*h[j]

    add(outer*F(n-2*s, s+1), elementary_product(xs, s))
    for ell in range(1, s+1):
        w = outer*F(n-s+1, (s+1)*comb(s, ell))
        for J in combinations(range(n), ell):
            J = set(J)
            h = mul(product([xs[j] for j in J]),
                    elementary_product([xs[j] for j in range(n) if j not in J], s-ell))
            add(w, h)
    return B, columns


def main():
    matrices = entries = 0
    max_columns = 0
    for n in range(1, 13):
        samples = [tuple(0 for _ in range(n)),
                   tuple((i*i+3*i)%7-3 for i in range(n)),
                   tuple((-1)**i*(i+1) for i in range(n))]
        for r in range(1, min(n, n//2+1)+1):
            for xs in samples:
                q = [v*F(factorial(r), factorial(n))
                     for v in derivative(product(xs), n-r)]
                B = bezout(q)
                G, cols = compressed_gram(xs, r)
                assert B == G, (n, r, xs, B, G)
                matrices += 1
                entries += r*r
                max_columns = max(max_columns, cols)
    print(f"PASS: {matrices} exact coefficient matrices, {entries} rational entries")
    print(f"All integer n=1..12 and r with n>=2(r-1); three root lists each.")
    print(f"Maximum compressed columns used: {max_columns}")
    n, r = 30, 4
    old = sum(comb(n, m) for m in range(r-1, n))
    new = 1+sum(comb(n, j) for j in range(1, r))
    print(f"Column counts at n={n}, r={r}: original {old}, compressed {new}")


if __name__ == '__main__':
    main()
