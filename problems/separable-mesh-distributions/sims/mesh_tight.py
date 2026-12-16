#!/usr/bin/env python3
"""Relevant typed interval automaton and exact evaluation pruning.

For bounded-mean patterns, the theorem shows that the exploration size has a
uniform exponential tail under uniform separable permutations. This checker
verifies the static critical-interval test and pruning identity, not tail fits.
"""
from collections import defaultdict
from itertools import product,permutations
from mesh_degree import Geometry
from mesh_profile import profile,decomp_profile
from mesh_dp import permutations as separables
import random,argparse

# Type -1=leaf, 0=direct, 1=skew. Tree represented by None or (e,L,R).
def typ(t):return -1 if t is None else t[0]
def leaves(t):return 1 if t is None else leaves(t[1])+leaves(t[2])
def trivial(e):return None if e==-1 else (e,None,None)
def decode(p):
    n=len(p)
    if n==1:return None
    for k in range(1,n):
        if set(p[:k])==set(range(k)):return (0,decode(p[:k]),decode(tuple(v-k for v in p[k:])))
        if set(p[:k])==set(range(n-k,n)):return (1,decode(tuple(v-(n-k) for v in p[:k])),decode(p[k:]))
    raise ValueError('not separable')
def encode(t):
    if t is None:return (0,)
    e,l,r=t;a,b=encode(l),encode(r)
    return (a+tuple(v+len(a) for v in b)) if e==0 else (tuple(v+len(b) for v in a)+b)

class Relevant:
    def __init__(self,tau,mask):
        G=Geometry(tau);self.G=G;self.mask=mask;self.root=G.root
        loops=G.loops(mask);N=G.n;T=[[(0,0,0)] for _ in range(2)]
        for q in range(1,N):
            if not G.accessible[q]:continue
            for e in (0,1):
                if loops[q]>>(2*e)&1:T[e].append((q,0,q))
                if loops[q]>>(2*e+1)&1:T[e].append((0,q,q))
            for e,j,h in G.splits[q]:T[e].append((j,h,q))
        R=defaultdict(list)
        for e in (0,1):
            for j,h,q in T[e]:
                for l,r in product((-1,1-e),(-1,0,1)):R[(q,e)].append(((j,l),(h,r)))
        acc={(q,-1) for q in range(N) if G.length[q]<=1}
        while True:
            new=acc|{q for q,rr in R.items() if any(j in acc and h in acc for j,h in rr)}
            if new==acc:break
            acc=new
        rr={q:[(j,h) for j,h in R[q] if j in acc and h in acc] for q in acc}
        use={(G.root,t) for t in (-1,0,1)}&acc
        while True:
            new=use|{u for q in use for pair in rr[q] for u in pair}
            if new==use:break
            use=new
        self.acc=acc;self.use=use;self.rules={q:rr[q] for q in use}
        self.critical={q for q,t in use if q and loops[q]==15}
    def prune(self,t,active=None):
        if active is None:active={self.root} if (self.root,typ(t)) in self.use else set()
        if not active:return trivial(typ(t)),0
        if t is None:return None,1
        e,l,r=t;L,R=set(),set();lt,rt=typ(l),typ(r)
        for q in active:
            for (j,a),(h,b) in self.rules[(q,e)]:
                if (a,b)==(lt,rt):
                    if j:L.add(j)
                    if h:R.add(h)
        l,nl=self.prune(l,L);r,nr=self.prune(r,R)
        return (e,l,r),1+nl+nr
    def check_subcritical(self):
        assert (not self.critical)==(self.G.pole(self.mask)<=0),(self.G.tau,self.mask,self.critical,self.G.pole(self.mask))

def check(trials,N):
    rng=random.Random(14141201);P=separables(N);candidates=[]
    for k in (1,2):
        for tau in permutations(range(k)):
            for m in range(1<<((k+1)**2)):candidates.append((tau,m))
    for _ in range(trials):
        k=rng.randrange(3,min(7,N)+1);tau=list(range(k));rng.shuffle(tau);candidates.append((tuple(tau),rng.randrange(1<<((k+1)**2))))
    checks=0;reduced=0
    for tau,m in candidates:
        rel=Relevant(tau,m);rel.check_subcritical();P0=profile(tau,m)
        for n in range(1,N+1):
            p=rng.choice(sorted(P[n]));t=decode(p);r,T=rel.prune(t);z=encode(r)
            assert decomp_profile(p,P0)[P0.root]==decomp_profile(z,P0)[P0.root],(tau,m,p,z,T)
            assert leaves(r)<=4*T+2,(r,T)
            checks+=1;reduced+=len(z)<len(p)
    print(len(candidates),'static critical-interval tests;',checks,'exact pruning comparisons;',reduced,'strict reductions')

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--check',type=int,default=300);p.add_argument('-n',type=int,default=7);a=p.parse_args();check(a.check,a.n)
