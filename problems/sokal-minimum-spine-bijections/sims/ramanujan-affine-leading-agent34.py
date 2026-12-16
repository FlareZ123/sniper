#!/usr/bin/env python3
"""Exact leading coefficient sanity check for Agent34's all-order theorem.

Requires SymPy. Uses independent direct path recurrence and exact polynomial
Bareiss determinants, with x=1 by homogeneity. No floating-point arithmetic.
"""
from itertools import combinations
from math import comb, factorial, prod
import sympy as sp
from sympy.polys.rings import ring

R, a, z = ring("a,z", sp.ZZ)
N = 12
F = [{(0, 0): 1}]
for n in range(N):
    g = {}
    for (i, u), w in F[-1].items():
        for p in range(i + 1):
            c = w * comb(i, p)
            for h in range(i - p + 1):
                j = i - p - h + 1
                q = (j, u + h)
                g[q] = g.get(q, 0) + c * (
                    factorial(i - p + 1) // factorial(i - p - h + 1))
    F.append(g)
f = [R.from_dict({(u, n-j-u): v for (j, u), v in g.items()})
     for n, g in enumerate(F)]
I = [R.zero] + [
    R.from_dict({(u+1, n-1-u): v for (j, u), v in F[n].items()
                 if j == 1})
    for n in range(1, len(F))]


def det(M):
    if not M:
        return R.one
    M = [row[:] for row in M]
    n, sign, prev = len(M), 1, R.one
    for k in range(n-1):
        if not M[k][k]:
            for i in range(k+1, n):
                if M[i][k]:
                    M[i], M[k] = M[k], M[i]
                    sign = -sign
                    break
            else:
                return R.zero
        p = M[k][k]
        for i in range(k+1, n):
            for j in range(k+1, n):
                M[i][j] = (p*M[i][j]-M[i][k]*M[k][j]).exquo(prev)
            M[i][k] = R.zero
        prev = p
    return sign*M[-1][-1]


def vandermonde(L):
    return prod(L[v]-L[u] for v in range(len(L)) for u in range(v))


def expected(rows, cols):
    r = len(rows)
    E = [k+sum(rows[:k])+sum(cols[:k])+(r-k)*(r-k-1)//2
         for k in range(r+1)]
    m, ans = min(E), R.zero
    for k, e in enumerate(E):
        if e != m:
            continue
        q = r-k
        num = vandermonde(rows[k:])*vandermonde(cols[k:])
        fac, rem = divmod(num, prod(factorial(i) for i in range(q)))
        assert rem == 0
        d = det([[I[i+j+1] for j in cols[:k]] for i in rows[:k]])
        ans += fac*(a+z)**(q*(q-1)//2)*d
    return m, ans


assert I[1] == a
count = 0
for r in range(1, 5):
    L = list(combinations(range(6), r))
    for k, rows in enumerate(L):
        for cols in L[k:]:
            d = det([[f[i+j] for j in cols] for i in rows])
            m, p = expected(rows, cols)
            observed = R.from_dict({uv: c for uv, c in d.items()
                                    if sum(uv) == m})
            assert min(map(sum, d)) == m, (rows, cols, m)
            assert p == observed, (rows, cols, p, observed)
            assert all(c >= 0 for c in p.values())
            count += 1
print("PASS", count, "arbitrary leading minors")
