#!/usr/bin/env python3
"""Exact A4-on-six-edges parity-code sextic moment certificate. Stdlib only."""
from itertools import permutations, combinations
from fractions import Fraction as F
from collections import Counter
from math import prod

# Each tuple gives (a,b,e) followed by weight/vector pairs. a=opposite pairs,
# b=other pairs, e=unions of two opposite pairs, all normalized per monomial.
DATA = [
    ('0 0 0', [('120', 'a00000'), ('6', 'a0000a'), ('24', 'aa0000')]),
    ('0 1/2 0', [('48', 'a00000'), ('48', 'aa0000'), ('4', 'aaa000'), ('4', 'aa0a00'), ('3/2', 'aaaaa1'), ('1/2', 'aaaaaa')]),
    ('1 0 0', [('96', 'a00000'), ('30', 'a0000a'), ('3', 'aa00a1'), ('3', 'aa00aa')]),
    ('1 1/2 -1/2', [('18', 'a00000'), ('24', 'a0000a'), ('36', 'aa0000'), ('3', 'aa00a1'), ('6', 'aaaa01')]),
    ('1 1 -1/2', [('27/5', 'a0000a'), ('12/5', 'aa0000'), ('42/5', 'aa00a0'), ('42/5', 'aa000a'), ('12', 'aaa000'), ('12', 'aa0a00'), ('24/5', 'aa00a1'), ('12/5', 'aaaa01'), ('9/5', 'aaaaa1')]),
    ('1 1 1', [('12', 'a0000a'), ('16', 'aaa000'), ('16', 'aa0a00'), ('12', 'aa00aa'), ('2', 'aaaaaa')]),
]
CUTS = [(-1,0,-2,0),(-1,0,1,0),(-1,2,0,1),
        (0,-1,-1,0),(0,-1,1,0),(1,0,0,1)]
EDGES = list(combinations(range(4),2))
G = [tuple(EDGES.index(tuple(sorted((p[i],p[j])))) for i,j in EDGES)
     for p in permutations(range(4))
     if sum(p[i]>p[j] for i,j in combinations(range(4),2))%2==0]
PAIRS = ((0,5),(1,4),(2,3))
CODE = {0}|{63^sum(1<<i for i in p) for p in PAIRS}

def comps(n,d):
    if n==1:
        yield (d,)
    else:
        for i in range(d+1):
            for e in comps(n-1,d-i):
                yield (i,)+e

def act(e,g):
    out=[0]*6
    for i,k in enumerate(e): out[g[i]]=k
    return tuple(out)

def basis(d):
    return sorted({tuple(sorted({act(e,g) for g in G}))
                   for e in comps(6,d)
                   if sum((k%2)<<i for i,k in enumerate(e)) in CODE})

def solve(A,b):
    m=[[F(x) for x in r]+[F(y)] for r,y in zip(A,b)]
    for i in range(len(m)):
        p=next((j for j in range(i,len(m)) if m[j][i]),None)
        if p is None: return
        m[i],m[p]=m[p],m[i]
        v=m[i][i];m[i]=[x/v for x in m[i]]
        for j in range(len(m)):
            if j!=i:
                v=m[j][i];m[j]=[x-v*y for x,y in zip(m[j],m[i])]
    return tuple(r[-1] for r in m)

def lap(orb):
    out=Counter()
    for e in orb:
        for i,k in enumerate(e):
            if k>=2:
                u=list(e);u[i]-=2
                out[tuple(u)]+=k*(k-1)
    return out

def q_index(e):
    s=tuple(i for i,k in enumerate(e) if k)
    if len(s)==1:return 0
    if len(s)==4:return 3
    assert len(s)==2
    return 1 if s in PAIRS else 2

def val(orb,p):
    return sum(prod(x**k for x,k in zip(p,e)) for e in orb)

def main():
    assert len(G)==12
    pair_orbits={tuple(sorted({tuple(sorted((g[i],g[j]))) for g in G}))
                 for i,j in combinations(range(6),2)}
    assert sorted(map(len,pair_orbits))==[3,12] and PAIRS in pair_orbits
    vs=set()
    for rr in combinations(CUTS,3):
        v=solve([r[:-1] for r in rr],[r[-1] for r in rr])
        if v is not None and all(sum(x*y for x,y in zip(r,v))<=r[-1] for r in CUTS):
            vs.add(v)
    assert vs=={tuple(map(F,v.split())) for v,_ in DATA}
    b4,b6=basis(4),basis(6)
    assert len(b4)==4 and len(b6)==11
    for vs,atoms in DATA:
        q=(F(1),*map(F,vs.split()))
        for orb in b6:
            L=lap(orb)
            # Check orbit-constant derivative coefficients independently.
            assert all(len({L[e] for e in r})==1 for r in b4)
            assert set(L)<=set(e for r in b4 for e in r)
            target=sum(L[r[0]]*len(r)*q[q_index(r[0])] for r in b4)
            rhs=F(0)
            for w,s in atoms:
                p=tuple(-1 if c=="a" else int(c) for c in s)
                assert len(p)==6 and any(p) and F(w)>0
                rhs+=F(w)*val(orb,p)
            assert target==rhs,(vs,orb,target,rhs)
    print("PASS: 6 exact vertices, 11 sextic basis elements, 66 rational identities,",sum(len(a) for _,a in DATA),"positive atoms")

if __name__=="__main__":main()
