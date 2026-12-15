#!/usr/bin/env python3
"""Exact finite part of the class-constant nonflat exclusion theorem."""
from fractions import Fraction as F
from math import isqrt, sqrt

D=10**12
def slo(x):
    x=F(x)
    return F(isqrt(x.numerator*D*D//x.denominator),D)
def shi(x): return slo(x)+F(1,D)

def witness(M,N):
    # Only proposes a rational point; no numerical root assertion is used.
    l,h=1.0,sqrt(N/M)
    for _ in range(60):
        t=(l+h)/2
        diff=(M-1)*sqrt(2/M)*t+(sqrt(N)-sqrt(M))*sqrt(1+t*t)-(N-1)*sqrt(2/N)
        if diff<0:l=t
        else:h=t
    return F(round((l+h)/2*10**9),10**9)

def upper(M,N,t):
    a=t*t
    den=slo(M)*t+slo(N)
    left=((M-1)*shi(F(2,M))*t+shi(N*(a+1)))/den
    right=(shi(M*(a+1))+(N-1)*shi(F(2,N)))/den
    return max(F(1),left,right)

def flat_lower(m,n,t):
    a=t*t
    den=shi(2*(m*a+n))
    left=((m-1)*slo(F(2,m))*t+slo(n*(a+1)))/den
    right=(slo(m*(a+1))+(n-1)*slo(F(2,n)))/den
    return min(left,right)

count=0
min_margin=None
worst=None
for r in range(5,159,2):
    m=(r-1)//2;n=m+1
    lower=flat_lower(m,n,witness(m,n))
    for M in range(1,r):
        N=r-M
        if N<=2*M:continue
        hi=upper(M,N,witness(M,N))
        assert hi<lower,(r,M,N,hi,lower)
        margin=lower-hi
        if min_margin is None or margin<min_margin:
            min_margin=margin;worst=(r,M,N)
        count+=1
# sum floor((r-1)/3) over the indicated odd r
assert count==sum((r-1)//3 for r in range(5,159,2))
assert min_margin>F(1,4000)
print("PASS: exact strongly imbalanced partition checks",count,
      "min margin exceeds 1/4000, worst",worst)
