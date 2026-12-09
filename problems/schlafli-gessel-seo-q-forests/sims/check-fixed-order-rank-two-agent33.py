#!/usr/bin/env python3
"""Exact coefficient replay of the rank-two finite-order scaling, not used as a proof."""
from fractions import Fraction as F
from collections import defaultdict

def mul(a,b):
 c=defaultdict(F)
 for i,u in a.items():
  for j,v in b.items(): c[i+j]+=u*v
 return {i:v for i,v in c.items() if v}

def moment(q,k,n):
 a={0:F(1)}
 for j in range(1,n+1):a=mul(a,{0:F(1),2:q**j,k:q**(n+1)})
 return a

def test(q,k,r):
 fs=[{0:F(1)}]
 for j in range(k-1):fs.append(mul(fs[-1],{0:-q**j,1:F(1)}))
 h=[moment(q,k,n) for n in range(r+2*k-1)]
 A=[]; prod=F(1);p=1/q
 for j in range(k):
  if j:prod*=1-p**j
  A.append(q**(r*j+(3*j*j+j)//2)*prod)
 C=q**(r+2)*(q-1)*sum(d*c*q**(d-1) for d,c in fs[-1].items() if d)
 for i in range(k):
  for j in range(i,k):
   co=defaultdict(F)
   for d,c in mul(fs[i],fs[j]).items():
    for e,v in h[r+d].items():co[e]+=c*v
   assert all(v==0 for e,v in co.items() if e<i+j),(q,k,r,i,j,'negative powers')
   want=A[i] if i==j else C if (i,j)==(1,k-1) else F(0)
   assert co[i+j]==want,(q,k,r,i,j,co[i+j],want)
 return k*(k+1)//2

count=0
for q in map(F,['5/4','3/2','2','5','11']):
 for k in range(3,10):
  for r in (0,1,3):count+=test(q,k,r)
print('PASS',count,'exact scaled Gram entries')
