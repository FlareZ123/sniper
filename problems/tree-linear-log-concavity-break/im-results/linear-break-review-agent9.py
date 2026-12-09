#!/usr/bin/env python3
"""Independent exact-arithmetic replay for Galvin Q3.1 (Agent 9).
Enumerate the 14-vertex seed independently; check the strict probability
bounds, padding inequalities and improved rank-location constant.
"""
from fractions import Fraction as F

def seed(k):
    if k == 0:
        return 2, [(0, 1)]
    n, E = seed(k - 1)
    return 2 + 2*n, [(0, 1), (1, 2), (1, 2+n)] + [
        (u+off, v+off) for off in (2, 2+n) for u, v in E]

def split_poly(n, E):
    C = [[0]*(n+1) for _ in range(2)]
    edge_masks = [(1 << u) | (1 << v) for u, v in E]
    for mask in range(1 << n):
        if all(mask & e != e for e in edge_masks):
            C[mask & 1][mask.bit_count()] += 1
    return [tuple(c[:1+max(i for i, x in enumerate(c) if x)]) for c in C]

def evaluate(c, x):
    return sum(a*x**i for i, a in enumerate(c))

def ratio(k, x):
    z0, z1 = split_poly(*seed(k))
    return F(evaluate(z1, x), evaluate(z0, x))

L, U = 15000, 16900
for x in (L, U):
    s = ratio(0, x)
    for k in (1, 2):
        s = x*(1+s)**2/(x+(1+s)**2)
        assert ratio(k, x) == s
assert ratio(2, L) > 24 and ratio(2, U) < 25
z0, z1 = split_poly(*seed(2))
assert len(z0) == len(z1) == 8
assert F(37, L) < F(1, 3)
p, eps = F(24, 25), F(1, 25)
assert 4*p*p > 2
v = eps/(2*p*p-eps-1/(2*p))
assert v/(3*p*p) < F(12, 1000)
assert 2*v/3 < F(22, 1000)
assert p/(1+p) > F(48, 100)
a = F(48, 100)*F(1, 2)*(1-F(12, 1000)/F(19,100)**2)*(1-F(22, 1000)/F(19,100)**2)
b = (F(1,2)*F(12,1000)+F(52,100)*F(22,1000))/F(29,100)**2
assert a > b*b
assert F(1, 40000) < F(1, 1+2*U)
assert F(U, 2**18)/(1-F(18, 1+2*L)) < F(1,15)
assert F(15,16)/(19+F(1,100)) > F(49,1000)
x0 = x1 = 7
for h in range(1, 31):
    x0, x1 = 2*max(x0,x1), 1+2*x0
    assert x1-x0 == (-1)**(h+1)
    assert F(max(x0,x1),2**h) == 7+sum(F(1,2**i) for i in range(1,h+1,2))
    assert F(max(x0,x1),2**h) < F(23,3)
rank_fraction = (7+F(25,51))/F(23,3)
assert 1-rank_fraction == F(9,391)
assert F(9,391) > F(23,1000)
print('Seed conditional coefficients:', z0, z1)
print('Strict mass-gap margin:', a-b*b, float(a-b*b))
print('All independent rational checks passed; improved c =', 1-rank_fraction)
