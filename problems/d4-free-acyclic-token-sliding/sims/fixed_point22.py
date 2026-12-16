#!/usr/bin/env python3
"""Explicit terminal fixed points for cyclic-tournament local wraps.
Run alongside regional_review22.py. Compares every fixed-point result with
iteration and the literal oracle's strong criterion; not needed by proof.
"""
from regional_review22 import Core, comps
from itertools import combinations
import argparse, random

def d0(C,A,l):
    return max(C.block(A[-1]),C.block(A[-2])+1,C.block(l)+C.r+1)

def successor(C,A,l,s):
    d=d0(C,A,l)
    if d>C.block(s)+C.r:return None
    h=C.start(d-C.r)
    u=tuple(max(x,h+i) for i,x in enumerate(A[:-1]))
    y=max(l,C.start(C.block(u[-1])-C.r))
    return (y,*u)

def fixed_tuple(C,k,l,d):
    h=C.start(d-C.r)
    y=max(l,C.start(C.block(h+k-2)-C.r))
    return (y,*range(h,h+k-1))

def fixed_donors(C,k,l,s):
    dmin=C.block(l)+C.r+1
    D=C.block(s)+C.r
    return [d for d in range(dmin,D+1)
            if d==dmin or (k>=3 and C.start(d-1)<=C.start(d-C.r)+k-3)]

def terminal(C,A,l,s):
    d=d0(C,A,l)
    if d>C.block(s)+C.r:return None
    ds=fixed_donors(C,len(A),l,s)
    e=max(t for t in ds if t<=d)
    return fixed_tuple(C,len(A),l,e)

def iterate(C,A,l,s):
    B=successor(C,A,l,s)
    if B is None:return None
    while True:
        D=successor(C,B,l,s)
        assert D is not None
        if D==B:return D
        assert all(x<=y for x,y in zip(D,B)),(C.c,A,l,s,B,D)
        B=D

def local(C,A,B,l,s):
    if all(x<=y for x,y in zip(A,B)):return True
    T=terminal(C,A,l,s)
    return T is not None and all(x<=y for x,y in zip(T,B))

def strong(C,k):
    if k<=1:return True
    if k>max(C.R(x)-x+1 for x in range(C.n)):return False
    data=C.regional_data(k)
    if not data:return True
    for l,s,H,L,E,X in data:
        if len(data)==1 and local(C,H,L,l,s):return True
        if E is None or X is None:return False
        if not local(C,H,X,l,s) or not local(C,E,L,l,s):return False
    return True

def verify(C,k,full):
    nchecked=0
    for l,s,H,L,E,X in C.regional_data(k):
        ds=fixed_donors(C,k,l,s)
        for d in range(C.block(l)+C.r+1,C.block(s)+C.r+1):
            T=fixed_tuple(C,k,l,d)
            assert l<=T[0]<=s and T[-1]<=C.R(T[0]) and all(x<y for x,y in zip(T,T[1:]))
            assert (successor(C,T,l,s)==T)==(d in ds)
        if full:
            cand=( (x,*u) for x in range(l,s+1) for u in combinations(range(x+1,C.R(x)+1),k-1) )
        else:
            cand=(z for z in (H,L,E,X) if z is not None)
        for A in cand:
            U=terminal(C,A,l,s);V=iterate(C,A,l,s)
            assert U==V,(C.c,k,l,s,A,U,V)
            nchecked+=1
    assert strong(C,k)==C.linear_criterion(k),(C.c,k)
    return nchecked

def main():
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=12);p.add_argument('--full-maxn',type=int,default=10);p.add_argument('--random',type=int,default=3000);a=p.parse_args()
    count=nt=0
    for n in range(3,a.maxn+1):
        for q in range(3,n+1,2):
            for c in comps(n,q):
                C=Core(c)
                for k in range(2,max(C.R(x)-x+1 for x in range(n))+1):
                    if not C.bounds(k):continue
                    nt+=verify(C,k,n<=a.full_maxn);count+=1
        print(n,count,nt,flush=True)
    rng=random.Random(222)
    for _ in range(a.random):
        q=rng.randrange(1,16)*2+1;c=tuple(rng.randrange(1,13) for _ in range(q));C=Core(c)
        k=rng.choice([C.R(x)-x+1 for x in range(C.n)]);nt+=verify(C,k,False);count+=1
    print('PASS',count,'barrier instances;',nt,'terminal fixed-point comparisons')
if __name__=='__main__':main()
