#!/usr/bin/env python3
"""Exact sparse projective trace polynomial and cyclic rank regression."""
from collections import defaultdict

def mul(A,B,p):
    C=defaultdict(int)
    for i,a in A.items():
        for j,b in B.items():
            C[i+j]=(C[i+j]+a*b)%p
    return {i:a for i,a in C.items() if a}

def power(A,k,p):
    B={0:1}
    while k:
        if k&1:B=mul(A,B,p)
        k//=2
        if k:A=mul(A,A,p)
    return B

def rem(A,B,p):
    A=A.copy()
    d=max(B); inv=pow(B[d],-1,p)
    while A and max(A)>=d:
        m=max(A); c=A[m]*inv%p
        for i,b in B.items():
            j=i+m-d
            a=(A.get(j,0)-c*b)%p
            if a:A[j]=a
            else:A.pop(j,None)
    return A

def gcd_degree(A,B,p):
    while B:A,B=B,rem(A,B,p)
    return max(A)

for p,q,L in [(2,2,2),(2,2,3),(2,2,4),(2,2,5),(2,4,2),(2,4,3),
              (2,4,4),(2,8,2),(2,8,3),(3,3,2),(3,3,3),(3,3,4),
              (3,9,2),(3,9,3),(5,5,2),(5,5,3),(7,7,3)]:
    N=q**(L+1)-1; n=N//(q-1); r=(q**L-1)//(q-1)
    T={q**i:1 for i in range(L+1)}
    P=power(T,q-1,p)
    assert all(0<e<N and e%(q-1)==0 for e in P)
    F={0:1,**{e//(q-1):(-a)%p for e,a in P.items()}}
    S=set(F)-{0}; D={0}
    for l in range(1,L+1):
        D={(a+b)%n for a in D for b in S}
        assert 0 not in D, (p,q,L,l)
    # A circulant over F_p is multiplication by F in F_p[Z]/(Z^n-1).
    # Its nullity is degree gcd(F,Z^n-1), by elementary polynomial division.
    actual=n-gcd_degree({n:1,0:p-1},F,p)
    assert actual==r,(p,q,L,actual,r)
    print(f"p={p} q={q} L={L} n={n} rank={actual} support={len(S)} PASS")
print("PASS all projective trace regressions")
