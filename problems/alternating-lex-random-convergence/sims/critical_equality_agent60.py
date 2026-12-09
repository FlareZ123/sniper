#!/usr/bin/env python3
"""Finite diagnostics for equality support classification. No finite step in proof."""
from itertools import permutations
from collections import Counter
from critical_exact_agent60 import Model

def core(k):
    # Coordinates: leading P, a_1,...,a_(k-1), b.
    cols=[]
    for j in range(1,k):
        pref=(1,)*(j-1)+(0,)
        n=k+1-j
        cols.extend((pref+(0,)*n,pref+(1,)*n,pref+(0,)+(1,)*(n-1)))
    cols.extend((1,)*(k-1)+(x,y) for x in range(2) for y in range(2))
    assert len(set(cols)) == 3*k+1
    return cols

def trace(S,pi):
    out=[pi]
    while True:
        C=sorted(S,key=lambda c:tuple(c[i] for i in pi))
        sigma=tuple(sorted(pi,key=lambda i:tuple(c[i] for c in C)))
        if pi==sigma: return out
        out.append(sigma); pi=sigma

def embed(L,k,a):
    m=L-k
    order=tuple(range(m)) + tuple(a) + (m,)
    cells=set(core(k))
    S=0
    for c in range(1<<L):
        bits=tuple(c>>i&1 for i in order)
        if any(bits[:m-1]) or bits[m-1:] in cells:
            S |= 1<<c
    return S

def minimal_supports(L):
    M=Model(L); out={k:set() for k in range(2,L)}
    def visit(path,last,S,constraints):
        d=len(path)-1
        k=d+1
        if k in out and M.N-S.bit_count()==2**(k+1)-3*k-1:
            out[k].add(S)
        pi=path[-1]
        for tail in permutations(pi[last+1:]):
            sig=pi[:last+1]+tail
            if sig==pi:continue
            j=next(i for i,(x,y) in enumerate(zip(pi,sig)) if x!=y)
            c=constraints+M.transition(pi,sig)
            s=M.close(S,c)
            if s is not None:visit(path+(sig,),j,s,c)
    visit((M.identity,),-1,M.full,())
    return out

if __name__=='__main__':
    import math
    for k in range(2,9):
        S=core(k); yes=0
        for q in permutations(range(1,k+1)):
            path=trace(S,(0,)+q)
            good=len(path)==k
            assert good==(q[0]==k),(k,q,path)
            yes+=good
        assert yes==math.factorial(k-1)
        print('canonical k',k,'all initial orders',math.factorial(k),'maximal',yes,flush=True)
    for L in range(3,7):
        out=minimal_supports(L)
        for k,actual in out.items():
            expected={embed(L,k,a) for a in permutations(range(L-k+1,L))}
            assert expected<=actual,(L,k,len(actual),len(expected))
            if k>=4:assert actual==expected,(L,k,len(actual),len(expected))
            print('cube L',L,'k',k,'equality supports',len(actual),'canonical',len(expected),flush=True)
