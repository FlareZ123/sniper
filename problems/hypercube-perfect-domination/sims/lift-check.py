#!/usr/bin/env python3
"""Exact small lifts and seeded larger-instance corroboration of syndrome lifting."""
from collections import Counter
from random import Random
from itertools import product

def component_masks(U,n):
    F={x:sum(1<<j for j in range(n) if x^(1<<j) in U) for x in U}
    fixed={x:((1<<n)-1)^F[x] for x in U}
    assert all(F[x]==F[x^(1<<j)] for x in U for j in range(n) if F[x]>>j&1)
    return fixed

def lift_test(U,n,k,full=True):
    t=1<<k;N=t*(n+1)-1;F=component_masks(U,n)
    table=[(x.bit_count()%2,syndrome(x,t)) for x in range(1<<t)] if t<=8 else None
    mask=(1<<t)-1
    def proj(x):
        y=0;s=[]
        for i in range(n):
            v=x&mask;x>>=t
            p,w=table[v] if table is not None else (v.bit_count()%2,syndrome(v,t))
            y|=p<<i;s.append(w)
        aux=0
        for a in range(1,t):
            if x>>(a-1)&1:aux^=a
        return y,s,aux
    def member(x):
        y,s,w=proj(x)
        if y not in F:return False
        for i in range(n):
            if F[y]>>i&1:w^=s[i]
        return w==0
    expected=len(U)*2**(N-n-k)
    if full:
        V={x for x in range(1<<N) if member(x)}
        assert len(V)==expected
        assert all(sum(x^(1<<i) in V for i in range(N))==1 for x in range(1<<N) if x not in V)
        olddeg=Counter(n-F[x].bit_count() for x in U)
        newdeg=Counter(sum(x^(1<<i) in V for i in range(N)) for x in V)
        assert newdeg=={t*d:a*2**(N-n-k) for d,a in olddeg.items()}
        return N,expected,newdeg
    rng=Random(35)
    for _ in range(4000):
        x=rng.randrange(1<<N)
        kx=sum(member(x^(1<<i)) for i in range(N))
        if member(x):
            y,_,_=proj(x);assert kx==t*(n-F[y].bit_count())
        else:assert kx==1
    return N,expected,'4000 sampled vertices'

def syndrome(x,t):
    s=0
    for a in range(t):
        if x>>a&1:s^=a
    return s

def felzenbaum():
    opts={j:[frozenset((x,x^(1<<j),x^15,x^15^(1<<j))) for x in range(16)] for j in range(4)}
    for e in product(*(set(opts[j]) for j in range(4))):
        if len(set.union(*(set(s) for s in e)))==16:break
    else:raise AssertionError('no matching')
    even=[x for x in range(16) if x.bit_count()%2==0 and x<(x^15)]
    return {(x<<4)|y for a,es in zip(even,e) for x in (a,a^15) for y in es}

if __name__=='__main__':
    for U,n,k in [({0},1,1),({0},1,2),({0,1},2,2),({0,7},3,1),({0,7,8,15},4,1),(felzenbaum(),8,1)]:
        assert all(sum(x^(1<<j) in U for j in range(n))==1 for x in range(1<<n) if x not in U)
        print('full',lift_test(U,n,k))
    from check import signed_subcubes
    U=signed_subcubes()
    for k in (1,2,3):print('large',lift_test(U,13,k,False))
