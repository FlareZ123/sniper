#!/usr/bin/env python3
"""Literal count-envelope checks for the unequal-order counterfamily (Agent75).
The analytic proof handles all P,Q>4g-2, P=Q=1 mod g, all common multiples L.
This program independently enumerates signed-slack alignments up to E0 and
all target residues and augmentation tuples at E0, testing minimal envelopes.
"""
from itertools import product
from math import lcm
import argparse


def verify(g,P,Q):
    assert g>=2 and P>4*g-2 and Q>4*g-2 and P%g==Q%g==1
    L=lcm(P,Q); d=g*L; A=L//Q; B=L//P
    u=(0,B,B*(P-1),(g-1)*L)
    v=(A*(Q-1),(g-1)*L,0,A)
    beta=(g*A-1,g*B-1,g*B-1,g*A-1)
    E0=sum(beta)+1
    def F(s,t): return tuple(s*a+t*b for a,b in zip(u,v))
    def add(a,b): return tuple(x+y for x,y in zip(a,b))
    def residue(a): return tuple(x%d for x in a)
    def le(a,b): return all(x<=y for x,y in zip(a,b))
    # Enumerate literal reduced residue representatives, independently of label formulas.
    G={}
    for s in range(g*P):
      for t in range(g*Q):
        if s<P or t<Q:
            G.setdefault(residue(F(s,t)),[]).append((s,t))
    assert len(G)==g*P*Q
    assert max(s+t for H in G.values() for s,t in H)==(g-1)*max(P,Q)+P+Q-2
    def label(w):
        # A coset canonical representative can be obtained from the two invariant
        # labels and total degree modulo d, rather than a whole-group scan.
        return ((w[0]-(Q-1)*w[3])%(g*Q), (w[2]-(P-1)*w[1])%(g*P))
    # Signed slacks in scaled coordinates; any actual socle has these gcd residues.
    # For equal weighted total, the two labels characterize the G-coset.
    classes=[{} for _ in range(4)]
    weights=(A,B,B,A); offset=2*A+2*B-3
    for hit in range(4):
      ranges=[]
      for i,w in enumerate(weights):
        if i==hit: ranges.append((-1,)); continue
        hi=(E0-offset+weights[hit])//w
        ranges.append(range(g-1,hi+1,g) if i in (0,2) else range(hi+1))
      for W in product(*ranges):
        E=offset+sum(a*b for a,b in zip(weights,W))
        if E>E0: continue
        key=(E,label(W))
        classes[hit].setdefault(key,[]).append(W)
    common=set(classes[0]).intersection(*(set(c) for c in classes[1:]))
    assert len(common)==1 and next(iter(common))[0]==E0, (g,P,Q,common)
    key=next(iter(common)); slacks=[c[key] for c in classes]
    assert all(len(s)==1 for s in slacks)
    W=[s[0] for s in slacks]
    deltas=[tuple(weights[i]*(w[i]-(g-1)) for i in range(4)) for w in W]
    # Directly enumerate each target residue and every normalized augmentation tuple.
    actual=set()
    for rho,ordinary in G.items():
        targets=[residue(tuple(r-x for r,x in zip(rho,delta))) for delta in deltas]
        for H in product(*(G[t] for t in targets)):
            req=[add(F(*h),delta) for h,delta in zip(H,deltas)]
            env=tuple(max(a[i] for a in req) for i in range(4))
            if any(x<0 for x in env) or any(le(F(*h),env) for h in ordinary): continue
            assert all(residue(a)==rho for a in req)
            # Defect E0 ordinary slack is uniquely beta; augmentations give
            # products by pure corrections, and persistence requires two misses.
            assert all(sum(x>y for x,y in zip(F(*h),env))>=2 for h in ordinary)
            actual.add(env)
    expected=set()
    DA=(d,(g-1)*d,0,0); DB=(0,0,d,(g-1)*d)
    for z in range(1,g):
      for e,f in product(range(g),repeat=2):
        i=P-g+e;j=Q-g+f
        U=F(i+z*P,j);V=F(i,j+(g-z)*Q)
        env=(V[0]-DA[0],V[1]-DA[1],U[2]-DB[2],U[3]-DB[3])
        expected.add(env)
        assert sum(env)==d*(i+j+z*P+(g-z)*Q-1-2*g)
    assert actual==expected, (g,P,Q,len(actual),len(expected),actual^expected)
    K=min(sum(BB)//d for BB in actual)
    assert K==2*max(P,Q)+g*min(P,Q)-4*g-1
    print(f'g={g} P={P} Q={Q} d={d} R={(g-1)*max(P,Q)+P+Q-2} E0={E0} K={K} envelopes={len(actual)} PASS')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('triples',nargs='*',help='g,P,Q');a=p.parse_args()
    triples=[tuple(map(int,t.split(','))) for t in a.triples] or [(2,9,7),(2,7,9),(2,11,7),(2,13,9),(2,25,7),(3,13,16),(3,22,13),(4,17,21),(4,33,17),(5,21,26),(5,41,21)]
    for t in triples: verify(*t)
