"""Exact arithmetic sanity check of the quadratic frontier; requires networkx.
Run python3 verify-exact-quadratic-shift-frontier.py.
The accompanying manuscript contains the proof, not this finite test.
"""
import networkx as nx
from math import isqrt
from itertools import combinations


def optimum(a, c):
    D = a*a - 4*c
    if D >= 0 and isqrt(D)**2 == D:
        return None
    if D < 0:
        r = (a+1)//2
    else:
        # D nonsquare; exact floor((a-sqrt(D))/2).
        r = (a-isqrt(D)-1)//2
    L = c+a+1-r*(a+1-r)
    if D == -4:
        L -= 1
    return L, r


checks = 0
for a in range(-100, 101):
    for c in range(-100, 101):
        ans = optimum(a, c)
        if ans is None:
            continue
        L, r = ans
        D = a*a-4*c
        if D == -4:
            C = 2-a//2
            N = 3
            assert N-C == L and 2*C+a == 4 and C*C+a*C+c == 5
        else:
            C = c-r*(a+1-r)
            s = C+r
            t = C+a+1-r
            N = s+t
            assert s > 0 and t > 0 and N-C == L
            assert s+t-1 == 2*C+a and s*t == C*C+a*C+c
        checks += 1
print("construction checks", checks)

count = shifts = exceptions = 0
for G in nx.graph_atlas_g():
    n = len(G)
    if n < 3:
        continue
    H = nx.complement(G)
    es = list(H.edges())
    e = len(es)
    m2 = sum(len(set(x+y)) == 4 for x, y in combinations(es, 2))
    triangles = [q for q in combinations(H, 3)
                 if all(H.has_edge(a, b) for a, b in combinations(q, 2))]
    tri = len(triangles)
    # Exact chi=n-2 iff some two-saving clique partition exists,
    # but no three-saving partition (three edges, triangle+edge, or K4).
    if m2+tri == 0:
        continue
    if any(len(set(x+y+z)) == 6 for x, y, z in combinations(es, 3)):
        continue
    if any(not set(q).intersection(x) for q in triangles for x in es):
        continue
    if any(all(H.has_edge(a, b) for a, b in combinations(q, 2))
           for q in combinations(H, 4)):
        continue
    count += 1
    if not any(all(a in q or b in q for a, b in es)
               for q in combinations(H, 2)):
        assert nx.is_isomorphic(H.subgraph([v for v in H if H.degree(v)]),
                                nx.cycle_graph(5))
        exceptions += 1
    # In the falling-factorial basis the coefficients count partitions:
    # residual y^2+(e-1)y+m2+tri, y=lambda-(n-2).
    for a in range(-20, 21):
        if (e-1-a) % 2:
            continue
        C = (e-1-a)//2
        c = m2+tri-C*C-a*C
        ans = optimum(a, c)
        if ans is not None:
            b = n-2-C
            D = a*a-4*c
            L, r = ans
            assert b >= L, (n, e, a, c, ans)
            if D == -4 and b == L:
                assert n-2 >= 3
            else:
                assert n-2 >= b+c-r*(a+1-r)
            shifts += 1
print("atlas chi=n-2 graphs", count, "C5 exceptions", exceptions,
      "irreducible comparisons", shifts)
