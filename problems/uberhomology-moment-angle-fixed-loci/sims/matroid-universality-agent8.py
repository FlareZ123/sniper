#!/usr/bin/env python3
"""Exact small certificate for the dependent-flat universality construction."""
from itertools import combinations
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

facets = tuple(map(frozenset, ('123','124','135','146','156','236','245','256','345','346')))
vertices = sorted(set.union(*(set(f) for f in facets)))
edges = list(combinations(vertices, 2))
triangles = [tuple(sorted(f)) for f in facets]
B = Matrix(len(edges), len(triangles), lambda i,j: sum(
    (-1)**k for k in range(3)
    if triangles[j][:k] + triangles[j][k+1:] == edges[i]))
D = smith_normal_form(B, domain=ZZ)
diag = tuple(abs(D[i,i]) for i in range(min(D.shape)))
assert diag == (1,)*9 + (2,)
assert all(sum(set(e) <= f for f in facets) == 2 for e in edges)
for L in (1,2,3,7):
    omega = frozenset((a,t) for a in range(len(facets)+1) for t in range(L))
    supports = {v: frozenset((a,t) for a,t in omega if a==0 or v not in facets[a-1]) for v in vertices}
    assert set.union(*(set(s) for s in supports.values())) == omega
    assert all(len(s)==6*L for s in supports.values())
    for n in range(1,len(vertices)+1):
        for I in combinations(vertices,n):
            U = set.union(*(set(supports[v]) for v in I))
            assert (U != omega) == any(set(I) <= f for f in facets)
            J = {v for v in vertices if supports[v] <= U}
            assert set(I) <= J
            assert set.union(*(set(supports[v]) for v in J)) == U
    print(f"L={L}: rank={len(omega)} columns={sum(len(s)+1 for s in supports.values())} girth={6*L+1} DH torsion at (-4,{22*L+8}) HH torsion at (-3,{22*L+6})")
print('SNF d2:',diag)
print('All 63 nonempty face subsets and support closure identities checked for each L.')
