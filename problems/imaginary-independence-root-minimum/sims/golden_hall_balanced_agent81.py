#!/usr/bin/env python3
from itertools import product
from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def F(k,e):
 if not k:return 1
 l=max(j for j in range(1,k+1) if C(j,2)<=e);a=e-C(l,2)
 return 2**l+2**a-1+k-l

@lru_cache(None)
def topmax(q,r,M):
 if q==0:return 1 if M==0 else 0
 best=0
 if q<r:
  for k in range(q+1):
   B=(q-k)*r+k*(k+1)//2
   if 2*q-k<=M<=B:best=max(best,F(k,min(C(k,2),B-M)))
  return best
 assert q==r
 n=q
 if n<=M<=n*(n+1)//2:best=F(n,n*(n+1)//2-M)
 for k in range(1,n):
  s=n-k;B=k*(k+1)//2+s*(k+1)+s*s
  for d in range(k):
   if 2*n-d<=M<=B-(s+1)*d:
    e=min(C(k-1,2),B-M-(s+1)*d)
    best=max(best,F(k-1,e)+F(d,min(e,C(d,2))))
 return best

def topmin(q,r,M):
 if q<r:return 2**max(0,2*q-M)
 d=M-q
 if d==0:return 2**q
 if d==1:return 3*2**(q-2)
 return 2**max(1,q-d+1)

def check(n):
 opts=[[a for a in range(1<<n) if a>>i&1] for i in range(n)]
 mn={};mx={}
 for rows in product(*opts):
  N=[0]*(1<<n);T=0
  for S in range(1<<n):
   if S:
    b=S&-S;N[S]=N[S^b]|rows[b.bit_length()-1]
   T+=N[S].bit_count()==S.bit_count()
  M=sum(x.bit_count() for x in rows)
  mn[M]=min(mn.get(M,1<<n),T);mx[M]=max(mx.get(M,0),T)
 for M in range(n,n*n+1):
  assert (mn[M],mx[M])==(topmin(n,n,M),topmax(n,n,M)),(n,M,mn[M],mx[M],topmin(n,n,M),topmax(n,n,M))
 print('balanced',n,'matrices',2**(n*(n-1)),'PASS',flush=True)
if __name__=='__main__':
 for n in range(1,6):check(n)
