#!/usr/bin/env python3
"""Exact polynomial diagnostic for the double-parking/ternary-merge GF."""
from fractions import Fraction as Q
from math import comb,factorial
from collections import defaultdict
from itertools import permutations
import heapq

def mul(a,b,N):
 c=[Q(0)]*(N+1)
 for i,x in enumerate(a):
  for j,y in enumerate(b[:N-i+1]):c[i+j]+=x*y
 return c

def exact(q,N):
 # F'= (qF+xF') F^2
 F=[Q(1)]
 for n in range(N):
  G=[(q+i)*x for i,x in enumerate(F)]
  F.append(mul(mul(G,F,n),F,n)[n]/(n+1))
 G=[(q+i)*x for i,x in enumerate(F)]
 GF=mul(G,F,N)
 # log B(z,0) = sum (G_m z^(2m+1)+GF_m z^(2m+2)/2) * Beta(m+1,m+1)
 L=[Q(0)]*(N+1)
 for m in range(N):
  beta=Q(factorial(m)**2,factorial(2*m+1))
  if 2*m+1<=N:L[2*m+1]=G[m]*beta
  if 2*m+2<=N:L[2*m+2]=GF[m]*beta/2
 Z=[Q(1)]
 for n in range(1,N+1):Z.append(sum(k*L[k]*Z[n-k] for k in range(1,n+1))/n)
 return Z,F

def literal(n,q):
 ans=0
 for p in permutations(range(n)):
  H=[];k=0
  for v in p:
   k+=int(not H or v<H[0]);heapq.heappush(H,v);heapq.heappush(H,v);heapq.heappop(H)
  ans+=q**k
 return Q(ans,factorial(n))
if __name__=='__main__':
 for q in (Q(1,3),Q(1,2),Q(1),Q(2),Q(3)):
  Z,F=exact(q,8)
  for n in range(1,9):assert Z[n]==literal(n,q),(q,n,Z[n],literal(n,q))
  print('PASS q=',q,'Z=',','.join(map(str,Z)),flush=True)

# Exact independent cycle-product check beyond the literal permutation range.
for q in (Q(1,3),Q(1,2),Q(1),Q(2),Q(3)):
    Z,_=exact(q,30)
    W=[Q(0)]
    for r in range(1,31):
        w=q
        for j in range(1,(r-1)//2+1):
            w*=((r-2*j)*q+j)/Q(r-j)
        W.append(w)
    Z2=[Q(1)]
    for n in range(1,31):
        Z2.append(sum(W[j]*Z2[n-j] for j in range(1,n+1))/n)
    assert Z2==Z
print('PASS cycle product recurrence, five q, n<=30')
