#!/usr/bin/env python3
"""Exact finite checks of the two terminal-template obstructions (no dependencies)."""
from math import comb

def P(n, edges):
    m=len(edges)
    r=m-n+1
    # All graphs evaluated below are connected.
    f=[0]*(r+1)
    for mask in range(1<<m):
        par=list(range(n))
        def find(a):
            while par[a]!=a:
                a=par[a]
            return a
        c=n
        for j,(u,v) in enumerate(edges):
            if mask>>j&1:
                a,b=find(u),find(v)
                if a!=b:
                    par[a]=b
                    c-=1
        k=mask.bit_count()
        f[k-n+c]+=(-1)**(m-k)
    return tuple(sum(f[j]*comb(j,i)*(-1)**(r+i) for j in range(i,r+1)) for i in range(r+1))

def close(t):
    n,E,l=t
    return P(n,E+[(l[i],l[i+1]) for i in range(0,6,2)])
def glue(t,u,swap):
    n,E,l=t
    m,F,k=u
    return P(n+m,E+[(a+n,b+n) for a,b in F]+[(l[i],k[i^swap]+n) for i in range(6)])
def triple(t):
    n,E,l=t
    return P(n+2,E+[(l[i],n+i//3) for i in range(6)])

T=(4,[(1,0),(2,3),(3,0)],(1,2,1,3,2,0))
U=(2,[(1,0)],(0,1,0,1,1,0))
assert close(T)==(0,2,3,1)
assert close(U)==(0,1,1,1)
assert glue(T,T,1)==(0,4,12,13,6,1)
assert glue(T,U,1)==(0,1,4,6,4,1)
assert glue(U,U,1)==(0,1,2,3,2,1)
W=(2,[(1,0)],(1,0,0,1,0,0))
assert triple(W)==(0,1,3,3,1)
assert glue(W,W,0)==(0,1,2,2,2,1)
print("All seven exact flow-polynomial checks passed.")
