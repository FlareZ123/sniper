#!/usr/bin/env python3
"""Exact symbolic integer coefficient checks of Agent86 shuffle-overlap identity.
All other-word sign patterns in the stated bounds; no external packages.
"""
from collections import Counter
from itertools import product, combinations
import argparse

def words(n):
    return product((0, 1), repeat=n)

def sign(s):
    return (-1)**sum(s)

def clean(c):
    return {k:v for k,v in c.items() if v}

def desc(n,k,r,s,places):
    a,b=0,0
    prev=None
    out=[]
    for i in range(n):
        special=i in places
        if i:
            if special and prev:
                out.append(s[a-1])
            elif special:
                out.append(1)
            elif prev:
                out.append(0)
            else:
                out.append(r[b-1])
        a+=special
        b+=not special
        prev=special
    assert a==k and b==n-k
    return tuple(out)

def lin_mixed(n,k,r,contiguous=True):
    c=Counter()
    placements=[set(range(j,j+k)) for j in range(n-k+1)] if contiguous else map(set,combinations(range(n),k))
    for p in placements:
        for s in words(k-1):
            c[desc(n,k,r,s,p)]+=sign(s)
    return clean(c)

def quad_mixed(n,k,r,contiguous=True):
    c=Counter()
    m=2*n-1
    placements=[set(range(j,j+k)) for j in range(m-k+1)] if contiguous else map(set,combinations(range(m),k))
    for p in placements:
        for s in words(k-1):
            d=desc(m,k,r,s,p)
            c[tuple(sorted((d[:n-1],d[n-1:])))]+=sign(s)
    return clean(c)

def addprod(c,p,q,scalar=1):
    for a,x in p.items():
        for b,y in q.items():
            c[tuple(sorted((a,b)))]+=scalar*x*y

def e(n,k,r,a):
    P=r[:n-a-1]
    return {P+(1,)+s:sign(s) for s in words(a-1)}

def f(n,k,r,a):
    Q=r[n-a:]
    return {s+(0,)+Q:sign(s) for s in words(k-a)}

def A(u):
    return {u+(0,):1,u+(1,):-1}

def B(v):
    return {(0,)+v:1,(1,)+v:-1}

def identity(n,k,r):
    """RHS prior to applying length-n linear mixed cancellations."""
    c=Counter()
    cr=(r[n-k-1],)+r[n-k:]
    cl=r[:n-1]
    addprod(c,{cr:1},lin_mixed(n,k,r[:n-k-1]))
    addprod(c,{cl:1},lin_mixed(n,k,r[-(n-k-1):] if n-k>1 else ()))
    addprod(c,A(r[:n-2]),f(n,k,r,1),-(r[n-2]==0))
    for a in range(2,k):
        addprod(c,e(n,k,r,a),f(n,k,r,a))
    addprod(c,B(r[n-k:]),e(n,k,r,k),r[n-k-1]==1)
    return clean(c)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=7)
    p.add_argument('--full-n',type=int,default=5)
    args=p.parse_args()
    total=0
    for n in range(4,args.max_n+1):
        for k in range(2,n):
            if n<=args.full_n:
                for r in words(n-k-1):
                    assert lin_mixed(n,k,r)==lin_mixed(n,k,r,False),(n,k,r)
            cases=0
            for r in words(2*n-k-2):
                q=quad_mixed(n,k,r)
                assert q==identity(n,k,r),(n,k,r,q,identity(n,k,r))
                if n<=args.full_n:
                    assert q==quad_mixed(n,k,r,False),(n,k,r)
                cases+=1
            total+=cases
            print(f'n={n} k={k}: {cases} symbolic identities PASS',flush=True)
    print(f'{total} total quadratic identities PASS')

if __name__=='__main__':
    main()
