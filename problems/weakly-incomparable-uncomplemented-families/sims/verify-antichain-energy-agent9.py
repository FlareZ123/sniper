#!/usr/bin/env python3
"""Exact positivity of (L-I)^*(L-I)+(L-I)(L-I)^*-I on Boolean chains."""
from math import comb
import sys

def gram(k):
    n=k+1
    b=[[comb(i,j) if j<=i else 0 for j in range(n)] for i in range(n)]
    g=b[k]
    H=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i,n):
            v=sum(g[t]*b[t][i]*b[t][j] for t in range(j+1,n))
            v+=sum(g[t]*b[k-t][k-i]*b[k-t][k-j] for t in range(i))
            if i==j:v-=g[i]
            H[i][j]=H[j][i]=v
    return H

def positive(H):
    # Symmetric fraction-free elimination: leading pivots are successive minors.
    n=len(H); p=1
    for i in range(n):
        q=H[i][i]
        if q<=0:return False,i,q
        for j in range(i+1,n):
            for k in range(j,n):
                x=q*H[j][k]-H[i][j]*H[i][k]
                y,z=divmod(x,p)
                assert z==0
                H[j][k]=H[k][j]=y
        p=q
    return True,n,p.bit_length()

if __name__=='__main__':
    maxk=int(sys.argv[1]) if len(sys.argv)>1 else 49
    assert gram(1)==[[0,0],[0,0]]
    print('k=1: zero matrix',flush=True)
    for k in range(3,maxk+1,2):
        ok,n,b=positive(gram(k));assert ok,(k,n,b)
        print(f'k={k}: {n} positive leading minors; det bit-length {b}',flush=True)
    print(f'PASS all odd k<= {maxk}',flush=True)
