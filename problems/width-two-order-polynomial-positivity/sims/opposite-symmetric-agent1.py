#!/usr/bin/env python3
"""Exact B=1 Gram formula, general Rodrigues reduction, symmetric phase law."""
from fractions import Fraction as F
from math import comb,prod,factorial
from functools import lru_cache
from random import Random
@lru_cache(maxsize=16384)
def R(x,n): return prod(range(x,x+n))
def ff(x,n): return prod(range(x-n+1,x+1))
def beta(a,b): return F(factorial(a-1)*factorial(b-1),factorial(a+b-1))
def E(d,m,k,S,B):
 return sum(F((-1)**j*comb(d+m,j)*comb(k+j,j-d)*R(S,k)*R(B,j),R(S+B,k+j)) for j in range(d,d+m+1))
def E_rod(d,m,k,S,B):
 return F((-1)**d,factorial(m)*beta(S,B))*sum((-1)**j*comb(m,j)*ff(B-1,j)*R(S+j,m-j)*beta(d+m+B-j,S+k+j) for j in range(min(m,B-1)+1))
def J(C,q,j=0):
 return [F(0)]+[(-1)**a*comb(C,a)*sum(F(R(q+1,r)*ff(r,j),factorial(r)) for r in range(j,a)) for a in range(1,C+1)]
def integral_product(f,g,a,b):
 return sum(x*y*beta(a+i+j,b) for i,x in enumerate(f) for j,y in enumerate(g))
def gram(p,q,B,A,C,k):
 S=p+q+2;L=S+B
 singles=comb(k+A+C-1,C-1)*F(R(q+1,k+A)*R(L-q-1,C),R(L,k+A+C))+comb(k+A+C-1,A-1)*F(R(p+1,k+C)*R(L-p-1,A),R(L,k+A+C))
 mixed=sum(F((-1)**j*comb(B-1,j),R(S,j))*sum(comb(j,ell)*integral_product(J(C,q,ell),J(A,p,j-ell),B-j,S+k+j) for ell in range(j+1)) for j in range(min(B-1,A+C-2)+1))/beta(S,B)
 return (singles+mixed)/(L-1)
def dirichlet(p,q,B,A,C,k):
 L=B+p+q+2; M=A+C+k; T=0
 for i in range(k+1):
  for r in range(C+1):
   for s in range(A+1):
    f=comb(i+C-1,C-1)*comb(k-i+A-1,A-1)*(-1)**(r+s)*comb(C,r)*comb(A,s)*comb(k+r+s,i+r)
    T+=f*R(q+1,i+r)*R(p+1,k-i+s)*R(L+k+r+s,A+C-r-s)
 return F(T,(L-1)*R(L,M))
def phase_poly(A,B,z):
 H=F(0)
 for r in range(A):
  for s in range(A):
   n=r+s
   H+=F(comb(A,r+1)*comb(A,s+1)*comb(n,r),2**n)*sum(F((-1)**(n+d)*comb(n+2,d+2)*R(B+2,d),factorial(d))*z**d for d in range(n+1))
 return H
def half_rising(n,start): return F(prod(2*j+start for j in range(n)),2**n)
def diagonal_phase(A,B,z):
 return A*sum(half_rising(A-1-j,1)*half_rising(j,3)*F(R(B+2,2*j),factorial(A-1-j)*factorial(j)*R(3,2*j))*z**(2*j) for j in range(A))
r=Random(139722)
for i in range(500):
 d,m,k,S,B=r.randrange(1,10),r.randrange(10),r.randrange(15),r.randrange(2,20),r.randrange(1,8)
 assert E(d,m,k,S,B)==E_rod(d,m,k,S,B)
print('500 exact Rodrigues identities passed')
for i in range(500):
 p,q,B,A,C,k=r.randrange(10),r.randrange(10),r.randrange(1,7),r.randrange(1,7),r.randrange(1,7),r.randrange(12)
 assert gram(p,q,B,A,C,k)==dirichlet(p,q,B,A,C,k),(p,q,B,A,C,k)
 assert gram(p,p,1,C,C,k)>0
 assert gram(C-1,A-1,1,A,C,k)>0
print('500 exact general Gram/Rodrigues comparisons and 1000 B=1 positive diagnostics passed')
for i in range(200):
 A,B=r.randrange(1,12),r.randrange(1,9);z=F(r.randrange(1,20),20)
 assert phase_poly(A,B,z)==diagonal_phase(A,B,z)>0
print('200 exact diagonal phase identities passed')
