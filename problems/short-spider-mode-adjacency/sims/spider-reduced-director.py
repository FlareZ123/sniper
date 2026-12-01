#!/usr/bin/env python3
"""Exact scalar and coverage certificate for Director's sparse residual."""
from fractions import Fraction as Q
from math import comb, factorial

CAP = (0,49,45,41,38,34,30,27,23,23,19,16)
B = 74

def params(n,j):
    A = Q((j+1)*(n-j-1),(j+2)*(n-j))
    B = Q((j+2)*(n-j-2),(j+3)*(n-j-1))
    C = 1+Q(7,3)*A*B
    lam = (2-A-A*B)/2
    return A,B,C,lam

def bound(A,B,lam,b,d):
    z=2+(lam-d)/b
    assert z>=0
    T=sum(z**k/factorial(k) for k in range(13))
    return 4*b*b*B/(A*(1-B)*T)

# In a potential valley j>=2 and q>0. For N<10 every multiset
# is included in the residual, so no scalar checks are required.
one=two=0
worst1=worst2=Q(0)
for n in range(10,B+1):
    for j in range(max(2,3*(n+2)//11-1),(n-5)//2+1):
        A,B0,C,lam=params(n,j)
        b0=2*C/(j-1)
        v=bound(A,B0,lam,b0,Q(0))
        for a in range(1,n-j+1):
            if a<len(CAP) and n<=CAP[a]: continue
            # Bound squared, to avoid irrational sqrt and logarithms.
            w=v*v*Q(comb(n-a,j),comb(n,j))
            assert w<1,(n,j,a,w)
            one+=1;worst1=max(worst1,w)
        for r in range(3,n//2+1):
            if n<=(60 if r==3 else 56):continue
            delta=Q(1,2**r)
            w=bound(A,B0,lam,(1-delta)*b0,delta)
            assert w<1,(n,j,r,w)
            two+=1;worst2=max(worst2,w)

# Independent exact residual counting; partitions into parts >=3.
p=[1]+[0]*B
for l in range(3,B+1):
    for n in range(l,B+1): p[n]+=p[n-l]
n0=sum(p[n-2*r] for n in range(1,B+1) for r in range(n//2+1)
       if n<=(74 if r<=2 else 60 if r==3 else 56))
n1=sum(p[n-a-2*r] for a in range(1,len(CAP)) for n in range(a,CAP[a]+1)
       for r in range((n-a)//2+1))
assert (n0,n1,n0+n1)==(4253603,255974,4509577)
print(f'PASS one_checks={one} two_checks={two} residual={n0+n1}')
print(f'worst squared one bound={float(worst1):.12f}; worst two bound={float(worst2):.12f}')
