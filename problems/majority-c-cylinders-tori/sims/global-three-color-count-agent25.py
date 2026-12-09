#!/usr/bin/env python3
"""Exact enumeration of all 3-global-alliance colorings on the 12 x 12 torus.
No external libraries. See global-three-color-count-agent25.md for why 12 suffices.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import permutations

L = 12
P3 = ((1,-1,0),(0,1,-1))
P4 = ((1,0,-1,0),(0,1,0,-1))
P6 = ((1,0,-1,-1,0,1),(0,1,1,0,-1,-1))
ROOTS = ((1,0),(0,1),(-1,-1))  # 1, omega, omega^2 in Q(omega)
POINTS = [(x,y) for y in range(L) for x in range(L)]
PIVOTS = [(x,0) for x in range(7)] + [(x,1) for x in range(5)]

def basis(x,y):
    return ([v[x%3] for v in P3] + [v[y%3] for v in P3]
            + [a[x%4]*b[y%6] for a in P4 for b in P6]
            + [b[x%6]*a[y%4] for a in P4 for b in P6])

def inverse(a):
    n = len(a)
    t = [[Q(z) for z in r] + [Q(i==j) for j in range(n)] for i,r in enumerate(a)]
    for i in range(n):
        k = next(k for k in range(i,n) if t[k][i])
        t[k],t[i] = t[i],t[k]
        q = t[i][i]
        t[i] = [z/q for z in t[i]]
        for k in range(n):
            if k != i:
                q = t[k][i]
                t[k] = [z-q*w for z,w in zip(t[k],t[i])]
    assert all(t[i][j]==(i==j) for i in range(n) for j in range(n))
    return [r[n:] for r in t]

B = [basis(*p) for p in PIVOTS]
BI = inverse(B)
COEF = []
for p in POINTS:
    r = basis(*p)
    c = [sum(r[k]*BI[k][j] for k in range(12)) for j in range(12)]
    assert all(z.denominator == 1 for z in c)
    c = tuple(map(int,c))
    assert [sum(c[k]*B[k][j] for k in range(12)) for j in range(12)] == r
    COEF.append(c)
assert max(abs(z) for r in COEF for z in r) == 5

# Test each root constraint as soon as its last nonzero pivot has been assigned.
SCHEDULE = [[] for _ in PIVOTS]
for c in COEF:
    j = max(i for i,v in enumerate(c) if v)
    SCHEDULE[j].append(tuple((i,v) for i,v in enumerate(c) if v))

patterns = set()
nodes = 0

def evaluate(c,a):
    return tuple(sum(v*a[i][j] for i,v in c) for j in (0,1))

def dfs(a):
    global nodes
    nodes += 1
    j = len(a)
    if j == 12:
        f = tuple(ROOTS.index(evaluate(tuple(enumerate(c)),a)) for c in COEF)
        patterns.add(f)
        return
    for z in ROOTS:
        a.append(z)
        if all(evaluate(c,a) in ROOTS for c in SCHEDULE[j]):
            dfs(a)
        a.pop()

dfs([])

def at(f,x,y): return f[(y%L)*L+x%L]

def period(f,axis):
    return next(d for d in range(1,L+1)
                if all(at(f,x+(d if axis==0 else 0),y+(d if axis==1 else 0))
                       == at(f,x,y) for x,y in POINTS))

counts, reflected = Counter(), Counter()
for f in patterns:
    for x,y in POINTS:
        assert sorted((at(f,x+1,y),at(f,x-1,y),at(f,x,y+1),at(f,x,y-1))) == sorted((0,1,2,at(f,x,y)))
    key = period(f,0),period(f,1)
    counts[key] += 1
    if all(at(f,x,y)==at(f,x,-1-y) for x,y in POINTS):
        reflected[key] += 1
assert counts == {(3,1):6,(1,3):6,(4,6):60,(6,4):60}
assert reflected == {(3,1):6,(4,6):12,(6,4):30}

# Orbit classification by independent translations and global color permutations.
TEMPLATES = (((0,1,2),), ((0,),(1,),(2,)),
             ((2,1,1,2),(0,0,0,0),(1,2,2,1),(1,2,2,1),(0,0,0,0),(2,1,1,2)),
             ((2,1,1,2),(0,1,1,0),(0,2,2,0),(1,2,2,1),(1,0,0,1),(2,0,0,2)))
TEMPLATES += tuple(tuple(zip(*t)) for t in TEMPLATES[2:])
union=set()
sizes=[]
for t in TEMPLATES:
    h,w=len(t),len(t[0])
    orbit={tuple(p[t[(y+dy)%h][(x+dx)%w]] for x,y in POINTS)
           for dx in range(w) for dy in range(h) for p in permutations(range(3))}
    assert not (orbit & union)
    union |= orbit
    sizes.append(len(orbit))
assert sizes == [6,6,36,24,36,24]
assert union == patterns
print('DFS nodes:',nodes,'labeled patterns:',len(patterns))
print('period counts:',dict(sorted(counts.items())))
print('reflection counts:',dict(sorted(reflected.items())))
print('translation/color orbit sizes:',sizes)
