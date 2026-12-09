#!/usr/bin/env python3
"""Exact rank-transfer minor census; finite check, not an all-order proof."""
from math import comb
from itertools import combinations
from fractions import Fraction

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def T(L,K,j,h):
 a=L+1-2*j;r=h-j;s=K-r
 if min(r,s)<0 or a+s<r:return 0
 if r==0:return C(K+2*j-1,K) if j else 0
 z=C(a+s-1,r-1)*(h*a+j*s)*C(2*h+s-1,s)
 assert z%(r*h)==0
 return z//(r*h)

def det(a):
 a=[list(map(Fraction,r)) for r in a];d=Fraction(1)
 for i in range(len(a)):
  if a[i][i]==0:
   k=next((k for k in range(i+1,len(a)) if a[k][i]),None)
   if k is None:return 0
   a[i],a[k]=a[k],a[i];d=-d
  p=a[i][i];d*=p
  for k in range(i+1,len(a)):
   c=a[k][i]/p
   for j in range(i+1,len(a)):a[k][j]-=c*a[i][j]
 return d

if __name__=='__main__':
 cnt=0
 for L in range(1,21):
  for K in range(1,16):
   v=(L+1)//2;w=(L+K+1)//2
   a=[[T(L,K,j,h) for j in range(1,v+1)] for h in range(1,w+1)]
   for k in range(2,min(4,v)+1):
    for rs in combinations(range(w),k):
     for cs in combinations(range(v),k):
      if not all(a[r][c] for r,c in zip(rs,cs)):continue
      m=[[a[r][c] for c in cs] for r in rs]
      d=det(m);cnt+=1
      assert d>=0,(L,K,rs,cs,m,d)
  print('L',L,'count',cnt,flush=True)
 assert cnt==9563993
