#!/usr/bin/env python3
"""Exact Laurent replay of the rank differential identity (no numeric roots)."""
from functools import lru_cache
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def U(m,x,s):
 if s<0:return 0
 if s==0:return 1
 if s==1:return x
 z=x*U(m,x,s-1)+(m+s-2)*U(m,x,s-2)
 assert z%s==0
 return z//s

def T(L,K,j,h):
 a=L+1-2*j;r=h-j;s=K-r
 if min(r,s)<0 or a+s<r:return 0
 if r==0:return C(K+2*j-1,K) if j else 0
 z=C(a+s-1,r-1)*(a*U(2*h,2*h,s)+2*j*U(2*h+2,2*h,s-1)+2*j*U(2*h+2,2*h,s-2))
 assert z%r==0
 return z//r

def mult(a,b):
 c={}
 for i,x in a.items():
  for j,y in b.items():c[i+j]=c.get(i+j,0)+x*y
 return c

def monomial(L,j):
 a=L+1-2*j;b=2*j
 return mult({a-2*k:C(a,k) for k in range(a+1)}, {b-2*k:(-1)**k*C(b,k) for k in range(b+1)})

cases=coeffs=0
for L in range(31):
 for K in range(1,21):
  for j in range(1 if L else 0,(L+1)//2+1):
   f=monomial(L,j)
   p={K-2*k:(-1)**k*C(K,k) for k in range(K+1)}
   Df=mult(p,{k:k*v for k,v in f.items()});F=mult(p,f)
   m=L+K+3
   left={k:U(m,k,K-1)*Df.get(k,0)+(L+1)*U(m,k,K-2)*F.get(k,0) for k in set(Df)|set(F)}
   right={}
   for h in range(max(j,1),(L+K+1)//2+1):
    z=T(L,K,j,h)
    for k,v in monomial(L+K,h).items():right[k]=right.get(k,0)+K*z*v
   assert all(left.get(k,0)==right.get(k,0) for k in set(left)|set(right)),(L,K,j,left,right)
   cases+=1;coeffs+=len(set(left)|set(right))
print(f'{cases} exact monomial transition identities; {coeffs} Laurent coefficients; passed')
