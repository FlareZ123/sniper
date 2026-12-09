#!/usr/bin/env python3
"""Finite 2-adic polynomial Hensel construction for even d>=4.
All coefficient calculations use exact integers, reduction after each operation.
"""
from math import comb
from collections import defaultdict

def add(a,b,m):
 c=dict(a)
 for i,v in b.items():
  c[i]=(c.get(i,0)+v)%m
  if not c[i]: del c[i]
 return c

def mul(a,b,m):
 c=defaultdict(int)
 for i,v in a.items():
  for j,w in b.items(): c[i+j]=(c[i+j]+v*w)%m
 return {i:v for i,v in c.items() if v}

def powpoly(a,n,m):
 b={0:1}
 while n:
  if n&1:b=mul(b,a,m)
  n//=2
  if n:a=mul(a,a,m)
 return b

def evalpoly(c,a,m):
 b={}
 for j in range(len(c)-1,-1,-1):
  b=mul(b,a,m)
  if c[j]%m:b=add(b,{0:c[j]%m},m)
 return b

def v2(n): return (n&-n).bit_length()-1

def build(d,E):
 assert d>=4 and d%2==0 and E>=1
 h=v2(d); q=2**E; norm=2**(h+1)
 C=[0]+[comb(d,j)*2**j//norm for j in range(1,d+1)]
 assert all(comb(d,j)*2**j%norm==0 for j in range(1,d+1))
 assert [j for j,c in enumerate(C) if c%2]==[1,2]
 V={1:1}; target={1:1,2:1}
 for r in range(1,max(1,E-h-1)):
  m=2**(r+1)
  err=add(target,{j:-c for j,c in evalpoly(C,V,m).items()},m)
  assert all(v%2**r==0 for v in err.values())
  V=add(V,err,m)
  assert evalpoly(C,V,m)==target
  assert V.get(0,0)==0 and V.get(1,0)%2==1
 U={0:1,**{j:2*c%q for j,c in V.items() if 2*c%q}}
 expect={0:1,**({1:norm%q,2:norm%q} if norm%q else {})}
 assert powpoly(U,d,q)==expect,(d,E,U)
 assert U.get(1,0)%4==2 if E>=2 else True
 return U

def example(d,E):
 U=build(d,E); q=2**E; u=2*max(U)+d+1;a=u-1;M=d*a
 G={u-2*j:c for j,c in U.items()}
 # Full polynomial power was checked in build. Its shifts 0,2,4 are killed by X^M.
 assert d*u-4>=M
 assert (d-1)*a+u-2==M-1
 B=(E+d-1)//d
 c=(E-2)//B if E>=2 else 0
 if E>=2:
  assert c<=d-1 and c*B+1<E
  assert (2**(c*B)*G[u-2])%q!=0
  assert d+c==d+(E-1+B-1)//B-1
 return u,M,G,c

if __name__=='__main__':
 count=0
 for d in [4,6,8,10,12,16,24,32,48,64]:
  for E in range(2,13):
   example(d,E);count+=1
 print('checked',count,'(d,E) polynomial identities and optimal one-axis margins')
 u,M,G,c=example(4,6)
 print('d4 E6:', 'u',u,'M',M,'G',sorted(G.items()),'c',c)
