#!/usr/bin/env python3
"""Exact diagnostics for the active valuation, cut bound and nested 3/1 compensation.
The proofs are analytic. This checks finite identities and enumerated edge cases.
"""
from itertools import combinations, permutations
from math import comb
from functools import lru_cache

def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    while len(z)>1 and z[-1]==0: z.pop()
    return tuple(z)
def scale(a,c): return tuple(c*x for x in a)
def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return tuple(z)
def shift(a,j): return (0,)*j+tuple(a)
def tay(a): return tuple(sum(a[i]*comb(i,k) for i in range(k,len(a))) for k in range(len(a)))
@lru_cache(None)
def gauss(n,k):
    if k<0 or k>n: return (0,)
    if k==0 or k==n: return (1,)
    return add(gauss(n-1,k),shift(gauss(n-1,k-1),n-k))

def wedge_checks():
    old=[(1,),(1,),(0,),(1,0,0,-1),(0,0,0,-1),(0,0,0,-1)]
    new=[(1,),(1,1),(0,1),(1,1,1),(0,1,1),(0,0,1)]
    forms=[tuple(int(i==j) for i in range(6)) for j in range(6)]
    forms += [(0,-1,0,1,0,0),(0,0,-1,0,1,0),(0,1,-1,0,0,0),
              (0,0,0,1,-1,0),(0,-1,1,1,-1,0),(0,0,0,0,0,0)]
    for f in forms:
        a=b=(0,)
        for c,x,y in zip(f,old,new): a=add(a,scale(x,c)); b=add(b,scale(y,c))
        ar,br=tay(a),tay(b)
        assert min(ar)>=0 or max(ar)<=0
        assert min(br)>=0
        for eps in (-1,1): assert min(tay(add(shift(b,1),scale(a,eps))))>=0
    for n in range(3,41):
        p=add(mul(gauss(n,2),gauss(n+1,2)),scale(shift(mul(gauss(n,3),gauss(n+1,1)),2),-1))
        assert min(p)>=0
    return len(forms),38

def active_checks(N=6):
    patterns=terms=cutchecks=optimal=0
    for m in range(1,N+1):
      for I in combinations(range(N),m):
       for J in combinations(range(N),m):
        f=[sum(i<=h for i in I)-sum(j<=h for j in J) for h in range(N)]
        delta=sum(map(abs,f)); common=set(I)&set(J); aligned={x for x in common if f[x]==0}
        p=m-len(common); c=len(common)-len(aligned); mu=delta+len(aligned)
        assert mu==m+delta-p-c and mu>=m
        V=sorted(set(I)|set(J)); best=10**9
        for P in permutations(J):
            v=sum(abs(i-j) if i!=j else int(i in aligned) for i,j in zip(I,P))
            assert v>=mu; best=min(best,v); terms+=1
            for x,y in zip(V,V[1:]):
                if f[x]: continue
                left=sum(i<=x<j for i,j in zip(I,P)); right=sum(j<=x<i for i,j in zip(I,P))
                assert left==right
                if left:
                    dx=2 if x in common else 1; dy=2 if y in common else 1
                    assert v-mu>=2*left*(y-x-1)+max(0,2*left-dx)+max(0,2*left-dy)
                    cutchecks+=1
                    if v==mu:
                        assert y==x+1 and x in aligned and y in aligned
                        assert P[I.index(x)]==y and P[I.index(y)]==x
            if v==mu: optimal+=1
        assert best==mu; patterns+=1
    return patterns,terms,cutchecks,optimal

if __name__=='__main__':
    print('PASS wedge forms, Gaussian weights:',wedge_checks())
    print('PASS active patterns, permutations, crossing bounds, optima:',active_checks())
