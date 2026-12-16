#!/usr/bin/env python3
"""Exact rational certificate for the arithmetic symmetric-modulus p=2 bound."""
from fractions import Fraction as F
from math import comb

LAM=F(109519,100000)
X=F(856173,1000000)
Y=1/(4*X)
A2=F(40027,1000000)
A6=F(2163,1000000)
assert X>0 and Y>0 and X*Y==F(1,4) and A2>=0 and A6>=0
P={-1:Y,0:F(1),1:X-LAM,2:A2,6:A6}
N=max(P)-min(P)
# Chebyshev polynomials T_k(cos(theta))=cos(k theta), ascending coefficients.
T=[[F(1)],[F(0),F(1)]]
for j in range(2,N+1):
    z=[F(0)]+[2*a for a in T[-1]]
    for i,a in enumerate(T[-2]): z[i]-=a
    T.append(z)
# Q(z)=LAM^2-|P(exp(i theta))|^2, z=cos theta.
Q=[LAM**2-sum(a*a for a in P.values())]+[F(0)]*N
for i,a in P.items():
    for j,b in P.items():
        if j>i:
            for k,c in enumerate(T[j-i]): Q[k]-=2*a*b*c

def bernstein(l,r):
    # First substitute z=l+(r-l)t, then convert power basis to Bernstein basis.
    a=[sum(Q[j]*comb(j,k)*l**(j-k)*(r-l)**k for j in range(k,N+1)) for k in range(N+1)]
    return [sum(a[k]*F(comb(i,k),comb(N,k)) for k in range(i+1)) for i in range(N+1)]

stack=[(F(-1),F(1),0)]; leaves=0; depth=0; margin=None
while stack:
    l,r,d=stack.pop(); b=bernstein(l,r)
    if min(b)>0:
        leaves+=1; depth=max(depth,d); margin=min(b) if margin is None else min(margin,min(b)); continue
    assert d<20, 'certificate failed'
    m=(l+r)/2; stack.extend([(l,m,d+1),(m,r,d+1)])
assert margin is not None and margin>0
print('PASS: lambda=',LAM,'leaves=',leaves,'depth=',depth,'margin=',margin)
