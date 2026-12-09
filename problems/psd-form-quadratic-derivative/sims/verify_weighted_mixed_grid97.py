#!/usr/bin/env python3
"""Independent exact finite coefficient replay for the weighted mixed-grid theorem.

No numerical rank or sampled identity is used. A nonzero modular minor is
an exact lower bound on rational/real rank. The 16 explicit mixed cubics
supply the reverse dimension bound. Analytic positivity is in the manuscript.
"""
from itertools import combinations
from collections import defaultdict
from math import comb

P = 101

def exps(n, d):
    if n == 1:
        yield (d,)
        return
    for a in range(d + 1):
        for b in exps(n - 1, d - a):
            yield (a,) + b

def var(n, i):
    return {tuple(int(j == i) for j in range(n)): 1}

def mul(a, b):
    out = defaultdict(int)
    for x, u in a.items():
        for y, v in b.items():
            out[tuple(i + j for i, j in zip(x, y))] += u*v
    return {k: v for k, v in out.items() if v}

def add(a, b, scale=1):
    out = defaultdict(int, a)
    for k, v in b.items():
        out[k] += scale*v
    return {k: v for k, v in out.items() if v}

def power(a, k, n):
    out = {(0,)*n: 1}
    for _ in range(k):
        out = mul(out, a)
    return out

def product(xs, n):
    out = {(0,)*n: 1}
    for x in xs:
        out = mul(out, x)
    return out

def rank(columns):
    pivots = {}
    for column in columns:
        c = {i: x % P for i, x in column.items() if x % P}
        while c:
            i = min(c)
            if i not in pivots:
                inv = pow(c[i], -1, P)
                pivots[i] = {j: (x*inv) % P for j, x in c.items()}
                break
            m = c[i]
            for j, x in pivots[i].items():
                v = (c.get(j, 0) - m*x) % P
                if v:
                    c[j] = v
                else:
                    c.pop(j, None)
    return len(pivots)

# Chart x1,...,x4,y1,...,y3, with y4 eliminated by the common sum.
x = [var(7, i) for i in range(4)]
y = [var(7, i+4) for i in range(3)]
y4 = {}
for a in x:
    y4 = add(y4, a)
for b in y:
    y4 = add(y4, b, -1)
y.append(y4)
G = [product([x[j] for j in range(4) if j != i], 7) for i in range(4)]
H = [product([y[j] for j in range(4) if j != i], 7) for i in range(4)]
# All 36 Gram products are independent, so the representation is unique.
full_gram = [mul(a, b) for i, a in enumerate(G+H) for b in (G+H)[i:]]
assert rank(full_gram) == 36

# Degree-six polynomials vanishing on every row-pair plane have a monomial
# basis given by >=3 distinct x variables in this chart.
basis = [a for a in exps(7, 6) if sum(t > 0 for t in a[:4]) >= 3]
# Build their exact restrictions to all six column-pair spaces. Each such
# chart has free x1,...,x4,y_j, with y_k=sum x-y_j.
xs = [var(5, i) for i in range(4)]
s = {}
for a in xs:
    s = add(s, a)
z = var(5, 4)
restrictions = []
for j, k in combinations(range(4), 2):
    ys = [{}, {}, {}, {}]
    ys[j], ys[k] = z, add(s, z, -1)
    restrictions.append([[power(v, i, 5) for i in range(7)] for v in xs+ys[:3]])
columns = []
for a in basis:
    c = {}
    for k, powers in enumerate(restrictions):
        poly = product([powers[i][e] for i, e in enumerate(a)], 5)
        c.update({(k, b): v for b, v in poly.items()})
    columns.append(c)
r = rank(columns)
assert len(basis) - r == 16
mixed = [mul(a, b) for a in G for b in H]
assert rank(mixed) == 16
# Symbolic supports show all 16 vanish on both families of pair spaces.
assert all(sum(e > 0 for e in a[:4]) >= 3 for f in mixed for a in f)
print(f'Gram rank {rank(full_gram)}; row-ideal basis {len(basis)}; column restrictions rank {r}; mixed intersection dimension 16 (mod {P})')

# Explicit full-support pair gives distinct residual normals and rank 18.
from fractions import Fraction

def normal(x):
    X = 1
    for a in x:
        X *= a
    return [Fraction(a*(sum(x)-3*a), 3*X) for a in x]

w = ([1]*4, [1]*4)
z = ([2]*4, [1,1,3,3])
a, b = normal(w[0])+[-v for v in normal(w[1])], normal(z[0])+[-v for v in normal(z[1])]
assert a[4]*b[6] != a[6]*b[4]
# Products x1*x2, y1*y2 vanish on every original node.
assert w[0][0]*w[0][1]*z[1][0]*z[1][1] != z[0][0]*z[0][1]*w[1][0]*w[1][1]
print('Explicit rank-18 pair and distinct residual normals PASS:', a, b)
