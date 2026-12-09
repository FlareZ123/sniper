#!/usr/bin/env python3
"""Exact finite checks for Section 7 of rank-pair-newton-agent21.md."""
import itertools,math
from fractions import Fraction
from functools import lru_cache
D=7
@lru_cache(None)
def Fval(n,q,B):
    return math.prod(q**h*(1+B*(q**h-1)) for h in range(n))
count=0
for n,z,q,B in itertools.product(range(8),range(7),(2,3,5),(0,1,2,Fraction(1,2))):
    a=1+B*(q**z-1)
    assert Fval(n+z,q,B)==Fval(z,q,B)*q**(z*n+n*(n-1)//2)*math.prod(a+B*q**z*(q**h-1) for h in range(n))
    count+=1
print(count,'exact shift evaluations pass',flush=True)
def add(a,b,m=1):
    a=a.copy()
    for k,v in b.items():a[k]=a.get(k,0)+m*v
    return a
def mul(a,b):
    c={}
    for (i,j),v in a.items():
        for (k,l),w in b.items():
            if j+l<=D:c[i+k,j+l]=c.get((i+k,j+l),0)+v*w
    return c
@lru_cache(None)
def F(n):
    if n==0:return {(0,0):1}
    h=n-1
    q={(0,k):math.comb(h,k) for k in range(min(D,h)+1)}
    a={(0,0):1,**{(1,k):math.comb(h,k) for k in range(1,min(D,h)+1)}}
    return mul(F(n-1),mul(q,a))
@lru_cache(None)
def det(n,g,h):
    a,b=g+1,h+1
    return {k:Fraction(v,a*b) for k,v in add(mul(F(n),F(n+a+b)),mul(F(n+a),F(n+b)),-1).items()}
count=0
for aa,bb,cc in itertools.product(range(4),repeat=3):
    z={}
    for i,j,k in itertools.product(range(aa+1),range(bb+1),range(cc+1)):
        z=add(z,det(i,j,k),(-1)**(aa+bb+cc-i-j-k)*math.comb(aa,i)*math.comb(bb,j)*math.comb(cc,k))
    assert all(v>=0 for v in z.values()),(aa,bb,cc)
    count+=1
print(count,'order-two exact divided Newton checks through r^7 pass')
