#!/usr/bin/env python3
"""Finite diagnostics of the exact conductor masks; not a rank proof."""
from itertools import product
from math import gcd

def spectrum(p,a,q,r):
    E=p**a
    T=min(E+q*r-1,E*q+r-1)
    levels=list(product(range(a+1),range(2),range(2)))
    n=len(levels)
    index={x:i for i,x in enumerate(levels)}
    costs=[(1 if i==0 else (p-1)*p**(i-1))*(q-1 if j else 1)*(r-1 if k else 1) for i,j,k in levels]
    def sums(i,j):
        return range(i+1) if i==j else (max(i,j),)
    cover=[[sum(1<<index[z] for z in product(*(sums(u,v) for u,v in zip(x,y))))
            for y in levels] for x in levels]
    full=(1<<n)-1
    hits=set()
    for mask in range(1,1<<n):
        ids=[i for i in range(n) if mask>>i&1]
        weight=sum(costs[i] for i in ids)
        if weight>T:
            continue
        union=0
        for i,j in product(ids,repeat=2):
            union|=cover[i][j]
        if union==full:
            hits.add((weight,frozenset(levels[i] for i in ids)))
    # These examples also satisfy the stronger cover-only classification.
    if E>r:
        standard={(i,0,0) for i in range(a+1)}|{(0,j,k) for j,k in product(range(2),repeat=2)}
    else:
        standard={(i,j,0) for i,j in product(range(a+1),range(2))}|{(0,0,1)}
    expected={frozenset(standard)}
    if p==3 and E<r and r==q+2:
        expected.add(frozenset({(0,0,0),(1,1,0),(1,0,1)}|{(i,j,0) for i,j in product(range(2,a+1),range(2))}))
    if q==3 and abs(E-r)==2:
        expected.add(frozenset({(0,0,0),(0,1,1)}|{(i,1,0) for i in range(1,a+1)}))
    exact={(T,s) for s in expected}|{(T-1,s-{(0,0,0)}) for s in expected}
    assert hits==exact,(p,a,q,r,T,hits^exact)
    return T,len(hits)

def main():
    cases=[(3,2,5,7),(3,2,11,13),(3,2,5,11),(5,2,3,23),(5,2,3,29),
           (7,2,3,47),(5,2,7,11),(3,3,29,31),(3,3,5,29)]
    total=0
    for case in cases:
        T,n=spectrum(*case)
        total+=n
        print(case,T,n)
    # Check the exact integer congruence underlying (2), not a root search.
    checks=0
    for N in range(3,80,2):
        for r in (5,7,11,13,17,19,23,29,31):
            if gcd(N,r)>1:
                continue
            for k in range(N+1):
                left=(2*N-r*N+r)*(2-r)*N
                right=2*(N-r*k)*((r-1)*N-r*k)
                assert (left-right)%r==6*N*N%r!=0
                checks+=1
    print("PASS",len(cases),"cover examples,",total,"masks,",checks,"integer congruence checks")

if __name__=="__main__":
    main()
