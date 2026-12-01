#!/usr/bin/env python3
"""Exact tests of the rank-four obstruction and the all-digraph envelope."""
from itertools import combinations, product
from math import comb

def test_family(m):
    n=2*m
    # Enumerate support subsets up to size four and all positive magnitudes.
    c=[0]*(n+1)
    for k in range(5):
        for S in combinations(range(n),k):
            for x in product((1,2),repeat=k):
                if sum(x)<=4 and not any(
                    x[i]==x[j]==2 and S[i]<m<=S[j]
                    for i in range(k) for j in range(i+1,k)
                ): c[k]+=1
    assert c[:5]==[1,2*n,4*comb(n,2)-m*m,4*comb(n,3),comb(n,4)]
    v=[0]+[1]*m+[-1]*m
    H=[[0]*(n+1) for _ in range(n+1)]
    H[0][0]=n*(n-1)
    for i in range(1,n+1):
        H[0][i]=H[i][0]=2*(n-1)
        for j in range(1,n+1):
            if i!=j: H[i][j]=4 if (i<=m)==(j<=m) else 3
    assert [sum(a*b for a,b in zip(row,v)) for row in H]==[(m-4)*x for x in v]
    assert H[0][0]>0 and m-4>0

def gamma(n,edges):
    counts=[1]+[0]*(n//2)
    for k in range(1,n//2+1):
        pairs=set()
        for E in combinations(edges,k):
            s=frozenset(a for a,b in E)
            t=frozenset(b for a,b in E)
            if len(s)==len(t)==k and not s&t: pairs.add((s,t))
        counts[k]=len(pairs)
    return counts

def test_digraphs(n):
    E=[(i,j) for i in range(n) for j in range(n) if i!=j]
    checked=0
    for b in range(1<<len(E)):
        g=gamma(n,[e for i,e in enumerate(E) if b>>i&1])
        r=max(k for k,a in enumerate(g) if a)
        if r:
            for k in range(1,r+1):
                assert g[k]*r**k<=comb(r,k)*g[1]**k
        checked+=1
    return checked

if __name__=="__main__":
    for m in range(5,13): test_family(m)
    print("PASS rank-four Hessians m=5..12")
    print("PASS digraphs",test_digraphs(4))
