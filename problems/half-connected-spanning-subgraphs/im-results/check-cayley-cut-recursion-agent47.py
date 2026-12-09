#!/usr/bin/env python3
"""Integer/rational certificate. Requires numpy only for exact small bitmask cut counts."""
from fractions import Fraction as F
from itertools import combinations, permutations
from functools import lru_cache
from math import comb
import numpy as np

@lru_cache(None)
def canonical_extras(l):
    extra=[g for g in range(1,16) if g.bit_count()>1]; seen=set();out=[]
    P=list(permutations(range(4)))
    for G in combinations(extra,l):
        if G in seen:continue
        out.append(G)
        for p in P:
            seen.add(tuple(sorted(sum(((g>>i)&1)<<p[i] for i in range(4)) for g in G)))
    assert len(out)==[1,3,7][l]
    return out

@lru_cache(None)
def cutsize(G):
    masks=np.arange(65536,dtype=np.uint32);c=np.zeros(65536,dtype=np.int16)
    for g in G:
        for a in range(16):
            b=a^g
            if a<b:c+=((masks>>a)^(masks>>b))&1
    return list(map(int,c))

@lru_cache(None)
def exact5(t,l,r):
    # Rank-four graph with l extras, two copies joined by r parallel matchings.
    out=F(0)
    for ex in canonical_extras(l):
        G=(1,2,4,8)+ex
        m=len(G)*8
        a=[1<<(t*(m-c)) for c in cutsize(G)]
        for b in range(16):
            h=1<<b
            for j in range(0,65536,2*h):
                for i in range(j,j+h):
                    x,y=a[i],a[i+h];a[i]=x+y;a[i+h]=x-y
        z=1<<(r*t);a0=z+1;a1=z-1
        lam=[a0**(16-k)*a1**k for k in range(17)]
        ans=F(sum(x*x*lam[i.bit_count()] for i,x in enumerate(a)),1<<(17+t*(2*m+16*r)))
        out=max(out,ans)
    return out

@lru_cache(None)
def bound(d,l,t):
    assert d>=5 and 0<=l<=2
    if d==5:
        return max(exact5(t,l+1-r,r) for r in range(1,min(2,l+1)+1))
    return max(product_bound(d-1,l+1-r,t,r) for r in range(1,min(2,l+1)+1))

def product_bound(d,l,t,r):
    n=1<<d;D=d+l;p=F(1,1<<(r*t));a=F(1,1<<(D*t))
    W=2*(bound(d,l,t)-1); W2=2*(bound(d,l,2*t)-1)
    X=W-2*n*a;Y=W2-2*n*a*a
    assert X>=0 and Y>=0
    z=1+p**n+2*n*a*(p+p**(n-1))+X*(p*p+p**(n-2))
    z+=a*a*(n*(1+p**n)+n*(n-1)*(p*p+p**(n-2)))
    z+=a*X*max(k*p**(k-1)+(n-k)*p**(k+1)+(n-k)*p**(n-k-1)+k*p**(n-k+1) for k in range(2,n//2+1))
    z+=min(Y*sum(comb(n,j)*p**j for j in range(s+1))+X*X*p**(s+1) for s in range(0,6))/2
    return z

if __name__=='__main__':
    expected=[1330831,1358115,1389457,1436204]
    for d,threshold in zip(range(5,9),expected):
        z=bound(d,2,1)
        assert z<F(3,2) and z<=F(threshold,10**6)
        upper=(10**6*z.numerator+z.denominator-1)//z.denominator
        print(d,'upper millionths Z',upper,'lower millionths R',2000000-upper,flush=True)
