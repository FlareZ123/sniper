#!/usr/bin/env python3
"""Exact small binary checks of the rank-two threshold and affine barrier."""
from itertools import combinations_with_replacement
import numpy as np
from rectangular_determinant_parity_agent29 import matrices, good

def rank1_mask(d,r):
    n=2**(d*r)
    v=np.zeros(n,dtype=bool); v[0]=True
    for a in range(1,2**d):
        for b in range(1,2**r):
            v[sum(b<<(i*r) for i in range(d) if (a>>i)&1)]=True
    return v

def main():
    rng=np.random.default_rng(20261206)
    exhaustive=seeded=sharp=0
    for d,r in [(2,2),(2,3),(3,2)]:
        X=matrices(2,d,r); B=matrices(2,r,d); low=rank1_mask(d,r)
        masks=[good(X,b,2) for b in B]
        for ids in combinations_with_replacement(range(len(B)),d+r-3):
            v=~low
            for i in ids: v=v & masks[i]
            assert np.any(v),(d,r,ids)
            exhaustive+=1
    for d,r,trials in [(2,4,300),(4,2,300),(3,3,1000),(3,4,250),(4,3,250),(4,4,20)]:
        X=matrices(2,d,r); low=rank1_mask(d,r)
        for _ in range(trials):
            v=~low
            for j in range(d+r-3):
                b=rng.integers(2,size=(r,d),dtype=np.int64)
                v=v & good(X,b,2)
            assert np.any(v),(d,r)
            seeded+=1
    for d in range(2,6):
        for r in range(2,6):
            if d*r>16: continue
            X=matrices(2,d,r); v=np.ones(len(X),dtype=bool)
            for s in range(d+r-2):
                b=np.zeros((r,d),dtype=np.int64)
                for i in range(r-1):
                    for j in range(d):
                        b[i,j]=int(i+j==s)
                v &= good(X,b,2)
            assert np.array_equal(v,np.all(X[:,:,:r-1]==0,axis=(1,2)))
            assert np.all(rank1_mask(d,r)[v])
            sharp+=1
    X=matrices(2,3,3); B=X[[250,443,190]]; C=X[16]
    v=np.ones(len(X),dtype=bool)
    for b in B: v &= good(X,b,2,np.eye(3,dtype=np.int64)+b@C)
    actual=list(np.flatnonzero(v))
    assert actual==[1,2,4,7,8,16,32,56,64,73,128,146,256,292,448,511],actual
    assert np.all(rank1_mask(3,3)[v]) and not v[0]
    print('PASS:',exhaustive,'exhaustive rank-two families,',seeded,'seeded families,',sharp,'sharpness rectangles, affine counterexample')

if __name__=='__main__': main()
