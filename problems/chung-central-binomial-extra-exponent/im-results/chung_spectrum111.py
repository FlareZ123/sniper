#!/usr/bin/env python3
"""Exact diagnostics for the low-block spectrum extension (not its analytic proof)."""
from itertools import product
from math import gcd


def digits(n,q):
    ds=[]
    while n:
        ds.append(n%q); n//=q
    return ds or [0]


def borrows(n,k,q):
    # Number of outgoing borrows in n-k, computed literally.
    b=tot=0
    while n or k:
        b=int(n%q < k%q+b); tot+=b; n//=q; k//=q
    assert b==0
    return tot


# Exhaustively check the necessary sparse-window classification for all small indices.
covered=0; cases=0
for q,L,B in product([2,3,5],[2,3,4,5,6,9,10,12,15],[0,1,2]):
    if L%q: continue
    H=len(digits(L-1,q)); K=q**B
    a=H+B+1
    highs=[(a,1)]
    if q**(a+B+1) <= 15000:
        highs.append((a+B+1,q-1))
    n=L+sum(w*q**j for j,w in highs)
    if n>100000: continue
    cases+=1
    for k in range(1,n):
        if k%q==0 or borrows(n-1,k-1,q)>B: continue
        x=k-1; t=x%q**H+1
        assert 1<=t<L and t%q
        cs=[(x//q**(j-B))%(q*K) for j,w in highs]
        assert all(0<=c<=w*K for c,(_,w) in zip(cs,highs))
        assert sum(c%K!=0 for c in cs)<=B
        assert k==t+sum(c*q**(j-B) for c,(j,_) in zip(cs,highs))
        covered+=1
print('exhaustive isolated-low classifications:',cases,'cases,',covered,'eligible indices')

# Verify carried plateau and exact designated borrow count including e=0,1,2,
# for arbitrary low prefixes. Modular CRT/BGK steps are analytic, not sampled.
checks=0
for q,L0,e in product([2,3,5,7],[1,2,3,5,11],[0,1,2,3,4,5]):
    L=2*q*L0; B=max(0,e-1)
    D=max(B+3,len(digits(L,q))+2); T=q**D
    U=sum(T**j for j in range(q)); h=e+q-2
    Q=sum(T**j for j in range(h+1)); W=U*Q; V=U-L
    assert V>0 and V%2 and gcd(V,q)==1
    a=len(digits(L,q))+B+2
    b=a+D*(q+1)+B+2
    n=L+U*q**a+W*q**b
    k=1+q**a+Q*q**b
    assert n+V==U*k
    assert borrows(n-1,k-1,q)==e
    # Every proper nonempty subset of U has intermediate carried digits
    # at each plateau, or an impossible nonintegral coefficient.
    if e:
        K=q**B
        for mask in range(1,2**q-1):
            c=mask.bit_count(); A=sum(T**j for j in range(q) if mask>>j&1)
            v=K*A*Q
            for i in range(q-1,h+1):
                assert v//T**i%T==K*c
                assert K*c%q or 0<K*c//q<K
    checks+=1
print('exact carry and proper-subset plateau diagnostics:',checks,'cases')
