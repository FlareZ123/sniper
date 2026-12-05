#!/usr/bin/env python3
"""Exact synchronous occupancy DP, plus literal subset checks, for n=r*k+d>r*k.
No floating point and no external packages. Tests do not assume corner formulas.
"""
from itertools import combinations
from math import comb
from functools import lru_cache

@lru_cache(None)
def types(k,r):
    if r==1:
        return ((k,),)
    return tuple((a,)+b for a in range(k+1) for b in types(k-a,r-1))

def spread(k,r,d,burned):
    cap=(k,)*(r-1)+(k+d,)
    partial={(0,)*r}
    for _ in range(r-1):
        partial={tuple(x+y for x,y in zip(p,a))
                 for p in partial for a in burned
                 if all(x+y<=z for x,y,z in zip(p,a,cap))}
    return burned|{tuple(c-x-y for c,x,y in zip(cap,p,u))
                   for p in partial for u in types(d,r)
                   if all(x+y<=c for c,x,y in zip(cap,p,u))}

def formula(k,r,d):
    if k==1:return 1
    q=r-1; a=0; H=0
    while 2*a+1<k:
        prev=a; a=q*a+d; H+=1
    a=prev
    for h in range(1,min(q,k//(a+1))+1):
        if not any(h*max(0,k-a-1-j*a)+(j-h)*max(0,k-j*a)<=(q-j)*a+d
                   for j in range(h,q+1)):
            return 2*H+1
    return 2*H

def solve(k,r,d):
    B={tuple(k if i==j else 0 for i in range(r)) for j in range(r-1)}
    target=set(types(k,r)); t=0
    while B!=target:
        C=spread(k,r,d,B)
        assert C!=B,(k,r,d,t)
        t+=1; B=C
    return t

def literal(k,r,d):
    n=r*k+d
    verts={sum(1<<i for i in c) for c in combinations(range(n),k)}
    B={((1<<k)-1)<<(k*j) for j in range(r-1)}
    t=0
    while B!=verts:
        old=tuple(sorted(B)); unions=set()
        def visit(j,left,u):
            if left==0:
                unions.add(u);return
            for i in range(j,len(old)-left+1):
                v=old[i]
                if v&u==0:visit(i+1,left-1,v|u)
        visit(0,r-1,0)
        C=B.copy()
        for u in unions:
            rem=[i for i in range(n) if not ((u>>i)&1)]
            C.update(sum(1<<i for i in c) for c in combinations(rem,k))
        assert C!=B,(k,r,d,t)
        t+=1;B=C
    return t,len(verts)

if __name__=='__main__':
    N=0;V=0
    for r,K in ((2,40),(3,35),(4,15),(5,5),(6,3)):
        for k in range(1,K+1):
            for d in (1,2,3,4,5,8,11):
                a=solve(k,r,d);b=formula(k,r,d)
                assert a==b,(k,r,d,a,b)
                if r==3 and k>1:
                    H=0;z=0
                    while 2*z+1<k: prev=z;z=2*z+d;H+=1
                    assert a==2*H+(k>3*prev+1+d//2)
                if r==2:assert a==1+(k-1+d-1)//d
                N+=1;V+=comb(k+r-1,r-1)
        print('type DP PASS r=',r,'cumulative cases=',N,flush=True)
    L=0;NV=0
    for r in range(2,5):
        for k in range(1,4):
            for d in range(1,4):
                if r*k+d>12:continue
                t,v=literal(k,r,d)
                assert t==formula(k,r,d),(k,r,d,t,formula(k,r,d))
                L+=1;NV+=v
    print('PASS type cases=',N,'total type counts=',V,'literal cases=',L,'literal vertices=',NV)
