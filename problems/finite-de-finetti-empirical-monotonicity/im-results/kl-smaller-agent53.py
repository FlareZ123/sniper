#!/usr/bin/env python3
"""Exact rational certificate: binary KL nonmonotonicity at k=93,N=94."""
from fractions import Fraction as F
from math import comb

N=94
k=n=N-1
half=[10000000,133,222,109,343,0,340,248,0,323,350,0,160,429,208,0,
      243,445,97,44,485,41,244,310,187,169,135,397,237,154,144,120,638,
      12,110,246,318,225,318,0,302,305,158,322,190,113,278,300]
w=half+half[-2::-1]
s=sum(w)
assert len(w)==N+1 and min(w)>=0 and s==20020004
p=[w[j]*(N-j)+w[j+1]*(j+1) for j in range(k+1)]
q=[comb(k,j)*sum((w[a]*a*(a-1)**j*(N-a)**(k-j) if a else 0)
   +(w[a]*(N-a)*a**j*(n-a)**(k-j) if a<N else 0)
   for a in range(N+1)) for j in range(k+1)]
r=[comb(k,j)*sum(w[a]*a**j*(N-a)**(k-j) for a in range(N+1))
   for j in range(k+1)]
assert min(p)>0 and min(q)>0 and min(r)>0
assert sum(p)==s*N and sum(q)==s*N*n**k and sum(r)==s*N**k
S=10**30
total=0
for pj,qj,rj in zip(p,q,r):
    x=F(rj*N*n**k,qj*N**k)-1
    assert x>-1
    U=x-x*x/2+x*x*x/3
    c=-((-S*U.numerator)//U.denominator)
    assert F(c,S)>=U
    total+=pj*c
assert total==-2916699016160384179546972158
assert total<0
print('Exact upper bound:',F(total,S*s*N))
print('PASS: strict KL increase at k=93, N=94')
