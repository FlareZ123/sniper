#!/usr/bin/env python3
"""Exact diagnostics of nested residual-rank pair compensation."""
from clustered_dual_agent35 import add, neg, mul, shift, prod, G, Qint, taylor, det
from functools import lru_cache
from fractions import Fraction
from random import Random

@lru_cache(None)
def R(u,n,l):
 d=u-n
 if not 0<=d<=l<=n:return ()
 return shift(prod((G(u,n),G(n,l),*(Qint(h) for h in range(l-d+1,l+1)))),d*(d-1)//2)
@lru_cache(None)
def w(n,l):
 s=n-l
 return shift(prod(Qint(h) for m in (l,s) for h in range(1,m+1)),n*(n-1)//2+n*l+l*(l-1)//2)
def term(U,V,cols):
 return prod((det([[R(u,n,l) for n,l in cols] for u in U]),det([[R(v,n,l) for n,l in cols] for v in V]),*(w(n,l) for n,l in cols)))
def ratio_at_one(a,S,h,t,p,b,c,e):
 x=S+a
 r=Fraction(1)
 for i in range(1,h+1):r*=Fraction((S+i)*(x-p+i)*(t+2*a+i),(x+i)*(S-b+i)*(t+i))
 for j in range(1,a+1):r*=Fraction(e+j,c+j)
 return r

def main():
 rng=Random(350131);counts=[0,0,0]
 for _ in range(140):
  a=rng.randrange(1,4);S=rng.randrange(0,4);h=rng.randrange(1,5);t=rng.randrange(0,5)
  n=a+S+h+t;m=n+a;L=a+S+h;x=a+S;y=S+h
  p=rng.randrange(a);b=rng.randrange(S+1);c=rng.randrange(S+1);e=rng.randrange(S+1,S+h+1)
  if not (p<=b or t<=x-p):continue
  U=(n+p,m+b);V=(m+c,m+e)
  old=term(U,V,((n,L),(m,S)));new=term(U,V,((n,x),(m,y)))
  assert old and all(z<=0 for z in old) and new and all(z>=0 for z in new)
  diff=add(old,new)
  D=prod(Qint(j) for j in range(t+2*a+b+1,t+2*a+h+1)) if h>b else (1,)
  assert all(z>=0 for z in mul(D,diff)),(a,S,h,t,p,b,c,e)
  assert all(z>=0 for z in taylor(diff)),(a,S,h,t,p,b,c,e)
  counts[0]+=1
  if h>b:counts[1]+=1
 for n in range(4,10):
  for L in range(4,n+1):
   U=(n,n+2);V=(n+2,n+4)
   bad=term(U,V,((n,L),(n+1,1))); perm=term(U,V,((n,1),(n+1,L)))
   fixed=add(bad,perm)
   assert not perm and fixed and all(z<=0 for z in fixed)
   comp=term(U,V,((n,2),(n+1,L-1)))
   assert all(z>=0 for z in taylor(add(bad,comp)))
   counts[2]+=1
 assert ratio_at_one(8,0,7,14,7,0,0,1)==Fraction(18352,18525)
 print('PASS conditional pair compensation / requiring denominator removal / fixed-multiset obstruction plus compensation:',counts)
 print('Unrestricted endpoint swap fails at q=1 ratio 18352/18525 (a,S,h,t,p,b,c,e)=(8,0,7,14,7,0,0,1)')
if __name__=='__main__':main()
