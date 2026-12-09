#!/usr/bin/env python3
"""Closed normalized subfield-star counts through dimension 9; exact replay.
Uses syndrome buckets of triples and quadruples as independent checks of W6/W8/E9.
"""
from itertools import combinations
from collections import defaultdict
from math import comb,gcd
from yoshiara_cycle_spectrum_agent6 import gf_mul,irreducible_mod

def choose(n,k):return comb(n,k) if 0<=k<=n else 0

def formulas(r):
 Q=1<<r
 if Q<6:return 0,0,0,{d:choose(Q-2,d-2) for d in range(3,Q+1)}
 k6,k8=(4,8) if r%2 else (6,22)
 W6,rem=divmod(Q**4+k6*Q**2*(Q-1)-Q-15*Q*(Q-1)**2,720);assert rem==0
 E=Q+63*Q*(Q-1)+210*Q*(Q-1)*(Q-2)+105*Q*(Q-1)*(Q-2)*(Q-3)
 W8,rem=divmod(Q**6+k8*Q**3*(Q-1)-E-20160*(Q-4)*W6,40320);assert rem==0
 if r%2:E9=Q*(Q-1)*choose((Q-2)//6,3)
 else:
  z=(-1)**(r//2)*(1<<(r//2));c=(Q-2-2*z)//6;d=(Q-2+z)//6
  E9=Q*(Q-1)//3*(choose(c,3)+2*choose(d,3))
 D={6:W6,7:W6*(Q-6),8:W6*choose(Q-6,2)+W8,9:W6*choose(Q-6,3)+W8*(Q-8)-2*E9}
 M={d:choose(Q-2,d-2) for d in range(3,min(5,Q)+1)}
 for d,v in D.items():
  if d<=Q:
   dep,rem=divmod(v*d*(d-1),Q*(Q-1));assert rem==0
   M[d]=choose(Q-2,d-2)-dep
 return W6,W8,E9,M

def verify(r,m):
 assert gcd(r,m)==1
 Q=1<<r;P=irreducible_mod(r)
 def pw(t,k):
  x=1
  while k:
   if k&1:x=gf_mul(x,t,r,P)
   k>>=1;t=gf_mul(t,t,r,P)
  return x
 C=[t|(pw(t,(1<<m)+1)<<r) for t in range(Q)]
 def buckets(d):
  B=defaultdict(list)
  for S in combinations(range(Q),d):
   z=mask=0
   for t in S:z^=C[t];mask|=1<<t
   B[z].append(mask)
  return B
 B=buckets(3);assert all((x&y)==0 for S in B.values() for x,y in combinations(S,2))
 W6=sum(choose(len(S),2) for S in B.values())//10
 E9=sum(choose(len(S),3) for S in B.values())
 B=buckets(4);W8=sum(not(x&y) for S in B.values()for x,y in combinations(S,2))//35
 expected=formulas(r);assert (W6,W8,E9)==expected[:3]
 if Q<=16:
  M={}
  for d in range(3,min(9,Q)+1):
   cnt=0
   for A in combinations(range(2,Q),d-2):
    basis={};ok=True
    for t in (0,1,*A):
     x=1|(C[t]<<1)
     while x:
      j=x.bit_length()-1
      if j in basis:x^=basis[j]
      else:basis[j]=x;break
     if not x:ok=False;break
    cnt+=ok
   M[d]=cnt
  assert M==expected[3]
 print('r,m',r,m,'W6,W8,E9',W6,W8,E9,'M',expected[3])

if __name__=='__main__':
 for r in (3,4,5):
  for m in range(1,r):
   if gcd(r,m)==1:verify(r,m)
 print('PASS: independent exact checks of moments and small ranks')
