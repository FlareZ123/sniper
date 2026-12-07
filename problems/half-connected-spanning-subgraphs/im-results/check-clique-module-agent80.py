#!/usr/bin/env python3
"""Exact and modular checks for the marked clique signature theorem."""
from math import comb
from functools import lru_cache

def connected(N,p=None):
    a=[(pow(2,k*(k-1)//2,p) if p else 2**(k*(k-1)//2)) for k in range(N+1)]
    c=[0]*(N+1)
    for k in range(1,N+1):
        c[k]=a[k]-sum(comb(k-1,j-1)*c[j]*a[k-j] for j in range(1,k))
        if p: c[k]%=p
    return c

def signature(n,sizes,c,p=None):
    @lru_cache(None)
    def go(t,i):
        if i==len(sizes): return int(t==0)
        z=sum(comb(t,j)*c[sizes[i]+j]*go(t-j,i+1) for j in range(t+1))
        return z%p if p else z
    return go(n-sum(sizes),0)

def parts(r):
    if r==0:
        yield (); return
    for p in parts(r-1):
        for i in range(len(p)):
            yield p[:i]+(p[i]|1<<(r-1),)+p[i+1:]
        yield p+(1<<(r-1),)

def typ(p): return tuple(sorted(x.bit_count() for x in p))

def joined(pi,sigma,r):
    v=1
    while True:
        w=v
        for b in pi+sigma:
            if b&v: v|=b
        if v==w: return v==(1<<r)-1

if __name__=='__main__':
    c=connected(7)
    print('K1,...,K7 connected counts:', c[1:])
    for r in range(1,5):
        d={t:signature(7,t,c) for t in {typ(pi) for pi in parts(r)}}
        print('r=',r,'exact signature',sorted(d.items()))
        if r<=3: assert all(x%7==0 for x in d.values())
        else:
            for s in parts(r):
                total=sum(d[typ(pi)] for pi in parts(r) if joined(pi,s,r))%7
                assert total==(3 if typ(s) in ((4,),(2,2)) else 0)
    c=connected(73,7)
    for r in range(1,5):
        for n in range(7,74,6):
            for t in {typ(pi) for pi in parts(r)}:
                assert signature(n,t,c,7)==signature(7,t,c,7)
    assert all((6*pow(1,k,7)+3*pow(2,k,7)+6*pow(4,k,7))%7==pow(2,k*(k-1)//2,7) for k in range(6))
    print('period-six and four-port join residue checks passed')
