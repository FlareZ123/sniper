#!/usr/bin/env python3
"""Exact rectangular colength witnesses for all nonzero deficits >=j-1."""
from tangent_gap89 import rank_mod, multiply
import numpy as np


def witness(j,b,q,p):
    c=j-b; B=p-b
    f=np.zeros((1,p),dtype=np.int64); f[0,0]=1
    for i in range(c):
        g=np.zeros((2,p),dtype=np.int64); g[1,0]=1; g[0,1]=-i
        if i==0 and q<p: g[0,q]=-1
        f=multiply(f,g,p)
    f=f[:,:B]
    def mul_x(v):
        out=np.zeros_like(v);out[1:]=v[:-1]
        for i in range(c):out[i]=(out[i]-np.convolve(v[-1],f[i])[:B])%p
        return out
    v=np.zeros((c,B),dtype=np.int64);v[0,0]=1
    for _ in range(p):v=mul_x(v)
    rows=[]
    for _ in range(c):
        for k in range(B):
            if not v[:,:B-k].any():break
            w=np.zeros_like(v);w[:,k:]=v[:,:B-k];rows.append(w.ravel())
        v=mul_x(v)
    deficit=c*(p-B)+(rank_mod(rows,p) if rows else 0)
    return deficit


def run():
    checks=0
    for p in (2,3,5,7,11,13,17,19,23,31,43):
        for j in range(2,(2*p-2 if p<=17 else 15)+1):
            got=set()
            for b in range(max(1,j-p+1),j//2+1):
                c=j-b
                for q in range(2,max(2,c-b)+1):
                    d=witness(j,b,q,p)
                    assert d==b*c+max(c-b-q,0),(p,j,b,q,d)
                    got.add(d);checks+=1
            lo=max(1,j-p+1)*(j-max(1,j-p+1))
            assert got==set(range(lo,j*j//4+1)),(p,j,got)
    print('rectangular witnesses PASS:',checks,'exact matrix checks')

if __name__=='__main__':run()
