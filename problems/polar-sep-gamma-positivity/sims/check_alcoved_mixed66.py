#!/usr/bin/env python3
"""Direct integer-potential count for exact constraint-failure masks.
No parity runs, linear extensions, or Eulerian polynomials are used.
"""
from itertools import product
from collections import Counter
from math import comb
import random


def arcs_for(k, m):
    n = len(m)
    return [(a,b,(m[a]-m[b]+1)//k) for a in range(n) for b in range(n)
            if a != b and (m[a]-m[b]+1)%k == 0]


def distances(n, arcs):
    D = [[10**9]*n for _ in range(n)]
    for i in range(n): D[i][i] = 0
    for a,b,c in arcs: D[a][b] = min(D[a][b],c)
    for j in range(n):
        for a in range(n):
            for b in range(n):
                if D[a][j] < 10**8 and D[j][b] < 10**8:
                    D[a][b] = min(D[a][b],D[a][j]+D[j][b])
    return D if max(map(max,D)) < 10**8 else None


def mask_counts(n, D, optional, t):
    f = {0:0}
    C = Counter()
    def go():
        if len(f) == n:
            F = sum(1<<j for j,(a,b,c) in enumerate(optional) if f[a]-f[b] > t*c)
            C[F] += 1
            return
        lo,hi,a = min(((max(f[b]-t*D[b][v] for b in f),
                        min(f[b]+t*D[v][b] for b in f),v)
                       for v in range(n) if v not in f),key=lambda p:p[1]-p[0])
        for x in range(lo,hi+1):
            f[a] = x
            go()
            del f[a]
    go()
    return C


def check(n,k,base,optional):
    D=distances(n,base)
    assert D is not None
    N=n-k  # Ehrhart numerator degree
    counts=[mask_counts(n,D,optional,t) for t in range(n+1)]
    masks=set().union(*(c.keys() for c in counts))
    assert counts[0] == {0:1}
    nonzero=0
    for F in masks:
        h=[sum((-1)**i*comb(n,i)*counts[j-i][F] for i in range(j+1)) for j in range(n+1)]
        assert all(x==0 for x in h[N+1:]),(n,k,base,optional,F,h)
        g=[]
        for j in range(N//2+1):
            g.append(h[j]-sum(g[i]*comb(N-2*i,j-i) for i in range(j)))
        assert min(g)>=0,(n,k,base,optional,F,h,g)
        assert h[:N+1] == [sum(g[i]*comb(N-2*i,j-i) for i in range(min(j,N-j)+1))
                           for j in range(N+1)],(n,k,base,optional,F,h,g)
        if F:
            assert g[0]==0
            if N>=2: assert g[1]==counts[1][F]
        if any(g): nonzero+=1
    return len(masks),nonzero,sum(sum(c.values()) for c in counts)


def main():
    totals=Counter()
    def trial(n,k,base,extra):
        nm,nz,pts=check(n,k,base,extra)
        totals['instances']+=1
        totals['odd_index' if k%2 else 'even_index']+=1
        totals['nonzero_masks']+=nz
        totals['observed_masks']+=nm
        totals['literal_lattice_points']+=pts
    for n in (2,3):
        for k in range(1,n+1):
            for r in product(range(k),repeat=n-1):
                m=(0,)+r
                if len(set(m))<k: continue
                arcs=arcs_for(k,m)
                for S in range(1<<len(arcs)):
                    base=[a for j,a in enumerate(arcs) if S>>j&1]
                    if distances(n,base) is None: continue
                    trial(n,k,base,[a for j,a in enumerate(arcs) if not S>>j&1])
    rng=random.Random(663021)
    for _ in range(200):
        n=rng.choice((3,4,5))
        k=rng.randrange(1,n+1)
        r=list(range(1,k))+[rng.randrange(k) for _ in range(n-k)]
        rng.shuffle(r)
        m=[0]+[v+k*rng.randrange(-2,3) for v in r]
        arcs=arcs_for(k,m)
        base=arcs[:]
        rng.shuffle(arcs)
        for a in arcs:
            if rng.random()<0.8:
                reduced=[b for b in base if a!=b]
                if distances(n,reduced) is not None: base=reduced
        extra=[a for a in arcs if a not in base][:6]
        trial(n,k,base,extra)
    print(dict(totals))
    print('PASS: all exact-mask numerators have the predicted common gamma degree, symmetry, nonnegative gamma coefficients, and t=1 first-coefficient identities.')

if __name__=='__main__': main()
