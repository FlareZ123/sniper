#!/usr/bin/env python3
"""Exact low-rank relaxation and additive cutoff for arbitrary weighted rows."""
from itertools import product
from math import comb
from random import Random

def expand(h,g,cap):
    return tuple(min(cap,sum(h[i]*comb(g,j-i) for i in range(j+1) if j-i<=g)) for j in range(len(h)))

def vectors(h,target,weights,exact=False,budget=None):
    def go(j,left,num,x):
        if j==len(h):
            if not exact or left==0: yield tuple(x),left,num
            return
        cap=min(h[j],left//weights[j])
        if budget is not None: cap=min(cap,budget-num)
        for a in range(cap+1): yield from go(j+1,left-a*weights[j],num+a,x+[a])
    yield from go(0,target,0,[])

def relaxation(rows,d):
    # rows map depth to integer demands in rank-d units (including marker)
    cap=sum(rows.values()); l=0
    states={(1,)+(0,)*d:0}
    for k,c in sorted(rows.items()):
        new={}; weights=[2**(d-j) for j in range(d+1)]
        for h,cost in states.items():
            a=expand(h,k-l,cap)
            for x,left,num in vectors(a,c,weights,exact=k<d+1):
                b=tuple(min(cap-c,v-u) for u,v in zip(x,a))
                z=cost+num+2*left
                new[b]=min(new.get(b,z),z)
        states=new;l=k;cap-=c
    return min(states.values(),default=None)

def actual(rows,d,r,budget):
    assert r>=d
    l=0;states={(0,(1,)+(0,)*r)}
    weights=[2**(r-j) for j in range(r+1)]
    for k,c in sorted(rows.items()):
        new=set()
        for used,h in states:
            cap=budget-used; a=expand(h,k-l,cap)
            for x,left,num in vectors(a,c*2**(r-d),weights,True,cap):
                b=tuple(min(cap-num,v-u) for u,v in zip(x,a))
                new.add((used+num,b))
        states=new;l=k
    return min((used for used,h in states),default=None)

def main():
    rng=Random(2612142);tests=0;feasible=0
    for K in range(1,5):
        for p in product(*(range(k+1) for k in range(1,K+1))):
            if not p[-1]: continue
            rows={k:v for k,v in enumerate(p,1) if v};n=sum(rows.values());C=0;D=0
            for k,v in rows.items(): C+=v;D=max(D,C-k)
            rows[K+1]=2
            assert relaxation(rows,1)==n+D+1
            tests+=1
    for _ in range(250):
        d=rng.randint(0,3);K=rng.randint(2,5)
        rows={}
        for k in range(1,K):
            for j in range(k+1):
                if j<=d: rows[k]=rows.get(k,0)+rng.randrange(2)*2**(d-j)
        rows={k:c for k,c in rows.items() if c};rows[K]=2**d
        full=actual(rows,d,max(K,d),sum(2**k for k in rows))
        R=relaxation(rows,d)
        if full is not None:
            feasible+=1; assert R is not None and R<=full
        if R is not None:
            for s in range(3):
                z=actual(rows,d,d+1+s,R+s)
                assert (z is not None)==(full is not None and full<=R+s)
                if z is not None: assert z==full
        else: assert full is None
    # Effective rank below source rank: two rank-3 source coins at depth 4.
    rows={4:1,12:4};R=relaxation(rows,2)
    assert R==2 and actual(rows,2,3,R)==2
    print('one-b relaxation matches overload bound:',tests)
    print('arbitrary mixed rows:',250,'feasible:',feasible,'exact surplus comparisons pass')
    print('effective-rank carry example passes')
if __name__=='__main__':main()
