#!/usr/bin/env python3
"""Exact regression checks for the arbitrary-gap upper-strip LC proof.
The theorem is analytic; these tests check reversal, normalization, Schur
factorization, and finite-difference identities rather than replace proof.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import comb, factorial, prod
from random import Random

def energy_polynomial(A,B,weighted=False,cap=None):
 r=len(A); n=[a+b for a,b in zip(A,B)]; S=sum(n)
 top=sum(a*b for a,b in zip(A,B)); out={}
 for p in permutations(range(r)):
  E=top-sum(a*B[j] for a,j in zip(A,p))
  if cap is not None and E>cap:continue
  sign=(-1)**sum(p[i]>p[j] for i in range(r) for j in range(i+1,r))
  w=Q(1)
  if weighted:
   w=Q(prod(factorial(x) for x in n),prod(factorial(a+B[j]) for a,j in zip(A,p)))
   assert w>=1
  out[E]=out.get(E,Q(0))+sign*w
 return out,S

def reversal(A,B,weighted=False,cap=None):
 m=A[0]+B[0];cap=m-1 if cap is None else cap
 assert cap<m
 P,S=energy_polynomial(A,B,weighted,cap)
 return [sum(c*comb(S+k-j-1,k-j) for j,c in P.items() if j<=k) for k in range(cap+1)]

def check_strip(v):
 assert min(v)>0
 for k in range(1,len(v)-1):assert v[k]**2>v[k-1]*v[k+1],(k,v[k-1:k+2])

def R(n,k,j):
 return Q(0) if j>k else Q(comb(n+k-j-1,k-j),comb(n+k-1,k))

def check_differences():
 count=0
 for n in range(3,30):
  for k in range(1,20):
   for j in range(1,k+2):
    a=Q(j*(n-1),(n+k)*(n+k-j))
    assert R(n,k+1,j)-R(n,k,j)==a*R(n,k,j-1)
    if j>=2:
     upper=Q(j*(j-1),(n+k)*(n+k-1))*R(n,k-1,j-2)
     assert R(n,k+1,j)-2*R(n,k,j)+R(n,k-1,j)<=upper
    count+=1
 return count

def check_schur_quotient(A,B):
 P,_=energy_polynomial(A,B)
 q=[P.get(j,Q(0)) for j in range(max(P)+1)]
 for i in range(len(B)):
  for j in range(i+1,len(B)):
   g=B[j]-B[i]
   v=[]
   for k,x in enumerate(q):v.append(x+(v[k-g] if k>=g else 0))
   assert all(x==0 for x in v[-g:])
   q=v[:-g]
 assert q[0]==1 and min(q)>=0

def main():
 rng=Random(131208);cases=0
 for r in range(2,7):
  for z in range(30):
   m=rng.randrange(3,30);a=rng.randrange(m+1);b=m-a
   A=[a];B=[b]
   for _ in range(r-1):A.append(A[-1]+rng.randrange(1,6));B.append(B[-1]+rng.randrange(1,6))
   check_schur_quotient(A,B)
   check_strip(reversal(A,B));check_strip(reversal(A,B,True));cases+=1
 # Large m: check a representative triple near each end and center without
 # materializing all coefficients. Exact factorial ratios, no floats.
 for r in range(2,6):
  for z in range(5):
   m=1024+z;A=[m//2];B=[m-m//2]
   for _ in range(r-1):A.append(A[-1]+rng.randrange(1,8));B.append(B[-1]+rng.randrange(1,8))
   P,S=energy_polynomial(A,B,True,m-1)
   for k in [1,47,48,m//2,m-2]:
    v=[sum(c*comb(S+j-e-1,j-e) for e,c in P.items() if e<=j) for j in [k-1,k,k+1]]
    check_strip(v)
   cases+=1
 print('Exact difference identities:',check_differences())
 print('Arbitrary-gap test cases:',cases)
if __name__=='__main__':main()
