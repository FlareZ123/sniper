#!/usr/bin/env python3
"""Exact scalar replay for order21-22-zero-common-agent115.md."""
from fractions import Fraction as F
from math import comb
from itertools import combinations

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def H(n,k,h):
 assert 0<=h<=n and 0<=k<=n
 return F(C(n-h,k),C(n,k))
def miss(n,k,h):return H(n,k//2,h)+H(n,(k+1)//2,h)-H(n,k,h)
def repair(x,m,B):
 count=0
 while x:
  assert 0<x<=m and B>=1
  x-=(x*min(m,B)+m-1)//m;m-=1;count+=1
 return count

def check_low():
 for n in (19,20):
  assert (n-4)//3<=5
  assert 3+(n-4)//3<=8
  assert 4+(n-5)//3<=9
  for d in (5,6):
   T=set(range(d));q=8-d;V=n-d-1
   splits=[set(s) for s in combinations(T,d//2) if d%2 or 0 in s]
   assert len(splits)==10
   for h in range(2,d+1):
    for z in combinations(T,h):
     z=set(z);f=sum(z<=a or z<=T-a for a in splits)
     assert f==4 if h==2 else f<=1
   for p in (1,2):
    good=[a for a in splits if all((0 in a)!=(j in a) for j in range(1,p+1))]
    assert len(good)==(6 if p==1 else 3)
   assert V//6<=q
   if V>=3*(q+1):assert F(V+3*(V-3*(q+1)),10)<q+1
   for p in range(3,d):
    if d==5 or p>=4:assert V//(p+1)<=q
    else:assert V<3+3*4 and V<3*(d-2+1)

def check_high():
 counts=[0,0,0];hard=[]
 for n in (19,20):
  for d in range(7,n):
   for lam in range(2,d):
    a=lam+repair(n-lam,n-lam,d-lam+1)
    b=min(F(k)+(n-d-1)*miss(d,k,lam)+(d-k)*miss(d-1,k,lam) if k<d
          else F(k)+(n-d-1)*miss(d,k,lam) for k in range(2,min(d,8)+1))
    c=min(F(k)+(n-k)*miss(n-1,k,d) for k in range(2,9))
    if a<=8:counts[0]+=1
    elif b<9:counts[1]+=1
    elif c<9:counts[2]+=1
    else:hard.append((n,d,lam,a,b,c))
 assert not hard,hard
 print('Exact high-degree cases:',sum(counts),'by greedy/reference/global:',counts)
if __name__=='__main__':
 check_low();check_high();print('PASS: residual triple-common scalar bounds')
