#!/usr/bin/env python3
"""Exact all-order Appell/outlier Bezout Gram diagnostics, no finite-n limit."""
from itertools import combinations
from math import comb, factorial, prod


def derivative(f):
    return [i*f[i] for i in range(1, len(f))]


def appell(a, r):
    f = [0]*r+[1]
    for x in a:
        fp = derivative(f)
        f = [v-x*(fp[i] if i < len(fp) else 0) for i, v in enumerate(f)]
    return f


def bezout(f):
    r = len(f)-1
    g = derivative(f)
    B = [[0]*r for _ in range(r)]
    for a, ca in enumerate(f):
        for b, cb in enumerate(g):
            if a > b:
                for j in range(a-b):
                    B[a-1-j][b+j] += ca*cb
            elif a < b:
                for j in range(b-a):
                    B[b-1-j][a+j] -= ca*cb
    return B


def gram(a, r):
    s, m = r-1, len(a)
    G = [[0]*r for _ in range(r)]
    for ell in range(min(s, m)+1):
        w = r*factorial(ell)**2*comb(s, ell)
        for tup in combinations(range(m), ell):
            J = set(tup)
            b = appell([x for i, x in enumerate(a) if i not in J], s-ell)
            b = [v*prod(a[i] for i in J) for v in b]+[0]*ell
            for i in range(r):
                for j in range(r):
                    G[i][j] += w*b[i]*b[j]
    return G


def main():
    cases = entries = 0
    for m in range(9):
        lists = [tuple(0 for _ in range(m)),
                 tuple((i*i+i)%5-2 for i in range(m)),
                 tuple((-1)**i*(i+1) for i in range(m))]
        for r in range(1, 10):
            for a in lists:
                B, G = bezout(appell(a, r)), gram(a, r)
                assert B == G, (m, r, a)
                cases += 1
                entries += r*r
    print(f"PASS: {cases} Appell/outlier coefficient matrices, {entries} integer entries")
    print("Every M=0..8 and degree r=1..9, three parameter lists each.")
    print("Includes repeated, zero and mixed-sign parameters; all r>M degeneracies.")


if __name__ == '__main__':
    main()
