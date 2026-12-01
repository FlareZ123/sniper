#!/usr/bin/env python3
"""Exact small-instance regression for the principal higher-gap theorem."""
from itertools import permutations, combinations
from collections import defaultdict
from math import factorial

def insert(p,j,x):
    q=tuple(y+(y>=x) for y in p)
    return q[:j]+(x,)+q[j:]

def formula(p,r):
    m=len(p)
    H=[max(0,m+1-r-x)+max(0,x-r) for x in p]
    for k in range(m-1):
        a,b=p[k:k+2]
        if a-b==r:
            A=sum(b<x<a for x in p[:k]); B=r-1-A
            H[k+1]+=r*(k+1)-2*A-1
            H[k]+=r*(m-k-1)-2*B-1
    return H

def rank(w):
    return tuple(sum(y<x for y in w)+1 for x in w)

def main():
    canonical=small=large=0
    for m in range(3,8):
        for p in permutations(range(1,m+1)):
            shadow={insert(p,j,x) for j in range(m+1) for x in range(1,m+2)}
            can=[insert(p,j,x) for j in range(m+1) for x in range(1,m+2)
                 if j==0 or x not in (p[j-1],p[j-1]+1)]
            assert len(can)==len(set(can))==m*m+1 and set(can)==shadow
            canonical+=1
            for r in range(1,m):
                if any(a-b>r for a,b in zip(p,p[1:])): continue
                H=[0]*m
                for q in shadow:
                    for i,(a,b) in enumerate(zip(q,q[1:])):
                        H[i]+=a-b>r
                assert H==formula(p,r),(p,r,H,formula(p,r))
                assert (len(set(H))==1)==(r==1 and p==tuple(range(1,m+1)))
                small+=1
    for n in range(4,9):
        for m in range(3,n):
            H=defaultdict(lambda:[0]*(n-1));inds=list(combinations(range(n),m))
            for w in permutations(range(2,n)):
                for i in range(n-1):
                    q=w[:i]+(n,1)+w[i:]
                    for p in {rank(tuple(q[j] for j in js)) for js in inds}:
                        H[p][i]+=1
            assert len(H)==factorial(m)
            for p,h in H.items():
                assert len(set(h))>1,(n,m,p,h)
                large+=1
    print('canonical shadows:',canonical,'exact marginal formulas:',small,
          'large-threshold nonsymmetry witnesses:',large)
if __name__=='__main__':main()
