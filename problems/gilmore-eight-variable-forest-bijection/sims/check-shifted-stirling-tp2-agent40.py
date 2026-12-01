#!/usr/bin/env python3
"""Exact polynomial replay of the shifted diagonal-twist rectangle theorem."""
from collections import defaultdict
from math import comb

Z=(0,0,0) # u,v,x; z=1 by homogeneity
ONE={Z:1}

def add(a,b,sgn=1):
    c=defaultdict(int,a)
    for k,v in b.items(): c[k]+=sgn*v
    return {k:v for k,v in c.items() if v}

def mul(a,b):
    c=defaultdict(int)
    for (i,j,k),v in a.items():
        for (I,J,K),w in b.items(): c[i+I,j+J,k+K]+=v*w
    return dict(c)

def shiftpow(a,b,xpower=0):
    return {(i,j,xpower):comb(a,i)*comb(b,j) for i in range(a+1) for j in range(b+1)}

def pqinteger(n):
    out={}
    for j in range(n): out=add(out,shiftpow(n-1-j,j))
    return out

def D(a):
    c={}
    for (i,j,k),v in a.items():
        c=add(c,{(i+I,j+J,k+1):v*w for (I,J,_),w in shiftpow(k,k).items()})
    return c

def main(N=7):
    G=[ONE]; C=[ONE]
    for n in range(N):
        a=pqinteger(n)
        G.append(add(mul(a,G[-1]),D(G[-1])))
        C.append(mul(add(a,{(0,0,1):1}),C[-1]))
        direct={}
        for (i,j,k),v in C[-1].items():
            c=comb(k,2)
            direct=add(direct,{(i+I,j+J,k):v*w for (I,J,_),w in shiftpow(c,c).items()})
        assert direct==G[-1]
    checked=coeffs=0
    for a in range(N):
        for b in range(a+1,N):
            for t in range(1,N-b+1):
                delta=add(mul(G[a],G[b+t]),mul(G[b],G[a+t]),-1)
                assert all(v>=0 for v in delta.values()), (a,b,t)
                checked+=1; coeffs+=len(delta)
    print(f'PASS: N={N}, {checked} arbitrary-gap rectangles, {coeffs} nonzero exact coefficient checks')
if __name__=='__main__':
    main()
