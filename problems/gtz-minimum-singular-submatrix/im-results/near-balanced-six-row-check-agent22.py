#!/usr/bin/env python3
"""Exact finite certificate for near-balanced six-row rank-three GTZ.
Only standard-library integer/rational operations; no floating point or solver.
"""
from itertools import combinations, permutations, product
from fractions import Fraction as Q
from math import prod, isqrt, ceil, floor

D = Q(3,500)              # maximum diagonal magnitude of S
B = (Q(2,3)-D)/(1+D)     # normalized spectral threshold
T = Q(121,250)             # large-entry magnitude threshold
U = Q(57,1000)             # tiny-entry magnitude threshold
S = 10**9                  # outward-rounded grid for squared magnitudes
assert Q(1,2)<B<1 and 0<U<T<1
assert T**3 > B*(1-B)/2
assert 5*T*T>1
assert T*T+2*U*U < B*B
assert all(sum(x*x for x in xyz)-2*prod(xyz)/B < B*B
           for xyz in product((U,T),repeat=3))
assert all((x*S).denominator==1 for x in (T*T,U*U))
BIG,SMALL=int(T*T*S),int(U*U*S)
LOW_SUM=floor(B*B*S)
ALPHA=LOW_SUM-BIG-SMALL
BETA=LOW_SUM-2*SMALL
rmin=(1-D)/(1+D)
rmax=1/(1+D)**2
ROWMIN=floor(rmin*S)
ROWMAX=ceil(rmax*S)
MAX_EDGE=ceil((2+Q(5,2)*rmax-Q(1,2)*rmin-6*B*B)*S/2)
DELTA=ceil((D/(1+D)+D**3/(1+D)**3)*S)
MAX_PROD=ceil((B*(1-B)/2)**2*S**3)
assert 0<SMALL<ALPHA<BIG<BETA<MAX_EDGE<S
E=list(combinations(range(6),2))
V=list(combinations(range(6),3))
TR=[tuple(E.index(e) for e in combinations(v,2)) for v in V]
TC=[V.index(tuple(i for i in range(6) if i not in v)) for v in V]
TM=[sum(1<<i for i in t) for t in TR]
INC=[[i for i,e in enumerate(E) if v in e] for v in range(6)]
DM=[sum(1<<i for i in row) for row in INC]
ALL=(1<<15)-1
PERMS=[[E.index(tuple(sorted((p[u],p[v])))) for u,v in E]
       for p in permutations(range(6))]

def patterns():
    seen=set()
    for large in range(1<<15):
        if large in seen: continue
        if any(large&m==m for m in TM): continue
        if any((large&m).bit_count()>4 for m in DM): continue
        for p in PERMS:
            seen.add(sum(1<<p[i] for i in range(15) if large>>i&1))
        non=ALL^large
        small_triangles=[m for m in TM if not large&m]
        tiny=non
        while True:
            if (all((tiny&m).bit_count()==1 for m in small_triangles)
                    and all((tiny&m).bit_count()<=2 for m in DM)):
                force=0; force_large=0
                for m in small_triangles: force |= m&~tiny
                for m in TM:
                    if (m&tiny).bit_count()==2: force_large |= m&large
                lo=[BETA if force_large>>i&1 else BIG if large>>i&1 else
                    ALPHA if force>>i&1 else 0 if tiny>>i&1 else SMALL
                    for i in range(15)]
                hi=[MAX_EDGE if large>>i&1 else SMALL if tiny>>i&1 else BIG
                    for i in range(15)]
                yield large,tiny,lo,hi
            if not tiny: break
            tiny=(tiny-1)&non

def eliminate(lo,hi):
    lo=lo[:]; hi=hi[:]
    def tighten(e,a,b):
        lo[e]=max(lo[e],a); hi[e]=min(hi[e],b)
        return lo[e]<=hi[e]
    def sum_bound(es,a,b):
        ls=sum(lo[e] for e in es); hs=sum(hi[e] for e in es)
        if ls>b or hs<a: return False
        for e in es:
            if not tighten(e,a-hs+hi[e],b-ls+lo[e]): return False
        return True
    def product_bound(es,a,b):
        if prod(lo[e] for e in es)>b or prod(hi[e] for e in es)<a: return False
        for e in es:
            H=prod(hi[f] for f in es if f!=e)
            L=prod(lo[f] for f in es if f!=e)
            if H==0 and a>0: return False
            # Variables are real, not grid integers: round both bounds OUTWARD.
            x=a//H if H else 0
            y=(b+L-1)//L if L else S
            if not tighten(e,x,y): return False
        return True
    for step in range(30):
        old=(tuple(lo),tuple(hi))
        for row in INC:
            if not sum_bound(row,ROWMIN,ROWMAX): return True
        for t,c in zip(TR,TC):
            # p/S is a lower bound for the product of entry magnitudes.
            p=isqrt(prod(lo[e] for e in t)//S)
            if not sum_bound(t,LOW_SUM+floor(2*p/B),S-2*p): return True
            ct=TR[c]
            plo=max(0,isqrt(prod(lo[e] for e in ct)//S)-DELTA)
            phi=isqrt(prod(hi[e] for e in ct)//S)+1+DELTA
            a=S*plo*plo
            b=min(MAX_PROD,S*phi*phi)
            if not product_bound(t,a,b): return True
        if old==(tuple(lo),tuple(hi)): break
    return False

if __name__=='__main__':
    count=0
    for large,tiny,lo,hi in patterns():
        count+=1
        assert eliminate(lo,hi),(large,tiny,lo,hi)
    assert count==519,count
    print('519 threshold patterns eliminated by exact outward-rounded bounds')
    print('near-balanced projection: some 3-by-3 principal block exceeds 1/6 I')
