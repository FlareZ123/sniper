#!/usr/bin/env python3
"""Exact terminal-colour and rational log-curvature checks; standard library."""
from itertools import product, combinations
from fractions import Fraction as Q
from collections import Counter


def rank_counts(v, edges):
    m = len(edges)
    counts = Counter()
    for mask in range(1 << m):
        parent = list(range(v))
        k = v
        def find(a):
            while parent[a] != a:
                a = parent[a]
            return a
        for i, (a, b) in enumerate(edges):
            if mask >> i & 1:
                a, b = find(a), find(b)
                if a != b:
                    parent[a] = b
                    k -= 1
        j = mask.bit_count()
        counts[j-v+k, m-j] += 1
    return counts


def mul(A, B):
    return (A[0]*B[0], A[1]*B[0]+A[0]*B[1],
            A[2]*B[0]+2*A[1]*B[1]+A[0]*B[2])


def power(A, n):
    ans = (1, 0, 0)
    for _ in range(n):
        ans = mul(ans, A)
    return ans


def Hjet(counts, s, y):
    a = 1+y
    U = (a**s-1, s*a**(s-1), s*(s-1)*a**(s-2))
    ans = [0, 0, 0]
    for (c, p), mult in counts.items():
        J = mul(power((y, 1, 0), c), power(U, p))
        for i in range(3):
            ans[i] += (-1)**c * mult * J[i]
    return ans


def curvature(v, E, s, y):
    h, d, e = Hjet(rank_counts(v, E), s, y)
    assert h > 0
    return (len(E)-v)/y**2 + e/h - (d/h)**2


def terminal_colours(v, edges, s, q):
    # Independently enumerate base vertex colour assignments, using path recurrence.
    a, b = 0, 1
    for _ in range(s-1):
        a, b = (q-1)*b, a+(q-2)*b
    ans = 0
    for col in product(range(q), repeat=v):
        weight = 1
        for u,w in edges:
            weight *= a if col[u] == col[w] else b
        ans += weight
    return ans


bases = [
    ('vertex', 1, []), ('edge', 2, [(0,1)]),
    ('cycle', 3, [(0,1),(1,2),(2,0)]),
    ('theta', 2, [(0,1)]*3), ('figure8', 1, [(0,0)]*2),
    ('K4', 4, list(combinations(range(4),2))),
    ('K33', 6, [(i,j) for i in range(3) for j in range(3,6)]),
    ('barbell', 2, [(0,0),(1,1),(0,1)]),
]
checks = 0
for _, v, E in bases:
    C = rank_counts(v, E)
    for s in range(3, 7):
        N = v+len(E)*(s-1)
        for q in (2,3,4):
            y = Q(-q)
            h = Hjet(C, s, y)[0]
            assert (-1)**N * y**(v-len(E)) * h == terminal_colours(v,E,s,q)
            checks += 1
print(f'PASS {checks} exact terminal-colour identities')
for name, s, d, lower in [('K4',12,7,5),('K33',7,5,3),('figure8',70,14,Q(3,4))]:
    _,v,E = next(b for b in bases if b[0]==name)
    val = curvature(v,E,s,Q(1,d))
    assert val > lower
    print(f'PASS {name}: n={v+len(E)*(s-1)}, x=-1/{d}, L_second>{lower}; approximate {float(val):.12f}')
# Independent factored cycle-product derivative for the figure-eight.
y=Q(1,14); a=1+y; s=70; d=s-1
factored = 1/y**2-2*s/a**2-2*d*((d+1)*a**d-1)/(a*a*(a**d-1)**2)
assert factored == curvature(1,[(0,0)]*2,s,y)
print('PASS independent figure-eight factorization')
