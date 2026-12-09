#!/usr/bin/env python3
"""Finite checks of the affine block construction; analytic proof is independent."""
from collections import Counter
from itertools import product, combinations
from random import Random
from math import isqrt

def verify(q, trials=100):
    s = q**3
    pts = list(product(range(q), repeat=3))
    ids = {p:i for i,p in enumerate(pts)}
    incidence = {}
    pointdeg = Counter()
    codeg = Counter()
    for a,b,u,v in product(range(q), repeat=4):
        line = tuple(ids[x,(a*x+u)%q,(b*x+v)%q] for x in range(q))
        for c in range(q):
            incidence[a,b,u,v,c] = line
        for i in line: pointdeg[i] += q
        for i,j in combinations(sorted(line),2): codeg[i,j] += q
    assert len(incidence) == q**5
    assert len(pointdeg)==s and set(pointdeg.values())=={s}
    assert max(codeg.values())<=q
    chosen = set()
    for i,(x,y,z) in enumerate(pts):
        for a,b in [(0,0),(0,1)]:
            k=a,b,(y-a*x)%q,(z-b*x)%q,x
            assert k not in chosen and i in incidence[k]
            chosen.add(k)
    assert len(chosen)==2*s and 2*(s-q)>=s+1
    assert s*s+1<=2*s*(s-q)
    rng=Random(q)
    keys=list(incidence)
    for _ in range(trials):
        rng.shuffle(keys)
        nbranch=(len(keys)+2*s-1)//(2*s)
        assignment=[rng.randrange(nbranch+1) for i in pts]
        nj=Counter(assignment)
        total=0
        for branch in range(nbranch):
            cs=keys[2*s*branch:2*s*(branch+1)]
            ds=[sum(assignment[i]==branch for i in incidence[k]) for k in cs]
            L=len(cs); j=nj[branch]; e=sum(ds)
            assert sum(d*(d-1) for d in ds)<=q*j*(j-1)
            assert max(0,e-L)**2<=L*q*j*(j-1)
            total+=e
        assert max(0,total-q**5)**2<=2*q**10
    lower=s*s+1-q**5-isqrt(2*q**10)
    print(f'q={q}: points={s}, lines={q**5}, incidence={s*s}, exact sn={s+1}, integral width lower={lower}, upper={s*s+1}; {trials} partitions passed')

if __name__=='__main__':
    for q in (2,3,5,7): verify(q, 100)
