#!/usr/bin/env python3
"""Exact degree-partition capacity certificates for increments 23--26.
Only standard-library arithmetic is used. Import no optimizer.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from math import comb

# Bonuses scaled by the indicated positive integer; all other bonuses zero.
BONUSES = {
    23: (10000, {(4,13):131,(5,13):87,(6,13):56,(7,13):26,(9,5):687,(9,8):71,(9,9):47,(9,11):3,(10,5):110,(10,6):84}),
    24: (10000, {(3,10):3579,(5,13):107,(6,13):60,(7,13):29,(7,14):10,(8,3):5677,(9,8):74,(9,9):53,(9,12):6,(10,5):266,(10,6):114,(10,9):16,(10,11):4,(10,12):4,(11,6):41}),
    25: (100000, {(3,13):5925,(5,16):145,(6,16):100,(7,13):237,(7,16):62,(8,16):32,(9,13):32,(10,13):27,(11,3):8891,(11,11):24,(11,12):23,(11,13):18,(12,7):180,(12,9):30,(12,10):20,(13,5):389,(13,6):166,(13,7):86}),
    26: (100000, {(3,15):6275,(3,17):101,(5,11):5349,(5,14):347,(6,7):17128,(7,8):4569,(8,14):62,(8,16):20,(9,12):80,(9,13):1,(10,6):4604,(10,8):308,(10,12):58,(11,9):61,(11,12):21}),
}

def obstruction_profiles(d):
    for a in range(2,d):
        for b in range(1,d):
            if a*b+2*a+2*b+3>d-2: break
            for u in range(2,d):
                if a*b+2*a+b*u+u+1>d-2: break
                for v in range(2,d):
                    fixed=a*b+a*v+b*u
                    if fixed+u+v-1>d-2: break
                    for e in range(u+v-1,min(u*v,d-1-fixed)):
                        yield a,b,u,v,e

@lru_cache(None)
def partitions(n, cap):
    if n==0: return ((),)
    return tuple((k,)+p for k in range(min(n,cap),0,-1) for p in partitions(n-k,k))

@lru_cache(None)
def degree_parts(e,k,l):
    return tuple(p for p in partitions(e,e) if len(p)>=k and sum(p[:k-1])<=e-l)

@lru_cache(None)
def leaves(weights,budget):
    """Successful stopping prefixes; (confirmed, rejected) bit counts."""
    total=sum(weights)
    @lru_cache(None)
    def rec(i,yes,no):
        if total-yes<=budget: return Counter({(0,0):1})
        if no>budget or i==len(weights): return Counter()
        out=Counter({(x+1,y):c for (x,y),c in rec(i+1,yes+weights[i],no).items()})
        out.update({(x,y+1):c for (x,y),c in rec(i+1,yes,no+weights[i]).items()})
        return out
    return rec(0,0,0)

def anchor_sides(u,v,e):
    s=e-u-v+1
    k=u-s//(v-1); l=v-s//(u-1)
    assert min(k,l)>=1
    return (Counter([(v,0)]+[(e-u+1+h,1) for h in range(l)]),
            Counter([(u,0)]+[(e-v+1+h,1) for h in range(k)]))

def check(d,den,B):
    # Use integer-scaled capacities throughout.
    @lru_cache(None)
    def P(x,y):
        if x>d+1 or y>d+1: return 0
        return max(0,den*(d-x*(y+1)) if x else 0,B.get((x,y),0),P(x+1,y)+P(x,y+1))
    weights=[((x+1)*(y+2)-1,comb(x+y,x)) for x in range(d) for y in range(d)
             if (x+1)*(y+2)-1<=d]
    optimum=sum((d-w)*c for w,c in weights)
    n=sum(c for w,c in weights); cost=sum(w*c for w,c in weights)
    assert P(0,0)==den*optimum==den*(d*n-cost)
    def capacity(A,C,a,b):
        return sum(P(b+x+w,a-1+z+y)*m*k for (x,z),m in A.items() for (y,w),k in C.items())
    num=0; cases=0; min_slack=None
    for a,b,u,v,e in obstruction_profiles(d):
        num+=1
        need=den*(d-(a*b+a*v+b*u+e))
        if e==u+v-1:
            # Exact matching augmentation from prior proof.
            avail=sum(P(b+v+s,a-1+u+t)*comb(u+s-1,s)*comb(v+t-1,t)
                      for s in range(v) for t in range(u))
            assert avail>=need,(d,a,b,u,v,e,avail,need)
            cases+=1
            min_slack=avail-need if min_slack is None else min(min_slack,avail-need)
            continue
        As,Bs=anchor_sides(u,v,e)
        for cols in degree_parts(e,v,u):
            A=[leaves(cols,u-1)]
            if d>=26: A.extend([leaves(cols[::-1],u-1),As])
            for rows in degree_parts(e,u,v):
                C=[leaves(rows,v-1)]
                if d>=26: C.extend([leaves(rows[::-1],v-1),Bs])
                avail=max(capacity(aa,cc,a,b) for aa in A for cc in C)
                assert avail>=need,(d,a,b,u,v,e,rows,cols,avail,need)
                cases+=1
                min_slack=avail-need if min_slack is None else min(min_slack,avail-need)
    print(f'd={d}: {num} parameter tuples, {cases} partition pairs, min slack={F(min_slack,den)}, root={optimum}, n={n}, T(n)={cost}')

if __name__=='__main__':
    for d,(den,B) in BONUSES.items(): check(d,den,B)
