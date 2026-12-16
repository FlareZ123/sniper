#!/usr/bin/env python3
"""Exact order-dependent high-z geometric envelope and rank-six low-z bound."""
from math import comb,lcm
from pathlib import Path
Q=4096
def polynomial(n,b):
 return [sum((b+n+1)+i*(k-i)-i*(i+1) for i in range(max(0,k-n),min(k,n)+1)) for k in range(2*n+1)]
def positive(a,depth=0):
 if min(a)>0:return True
 if a[0]<=0 or a[-1]<=0 or depth>=12:return False
 n=len(a)-1;left=[a[0]<<n];right=[a[-1]<<n];v=a[:]
 for k in range(1,n+1):
  v=[v[i]+v[i+1] for i in range(len(v)-1)]
  left.append(v[0]<<(n-k));right.append(v[-1]<<(n-k))
 return positive(left,depth+1) and positive(right[::-1],depth+1)
def cert(n,b):
 d=2*n;den=lcm(*(comb(d,k) for k in range(d+1)));a=[v*(den//comb(d,k)) for k,v in enumerate(polynomial(n,b))]
 return positive(a)
bs=[]
for n in range(49):
 lo,hi=0,200
 assert cert(n,hi)
 while lo<hi:
  m=(lo+hi)//2
  if cert(n,m):hi=m
  else:lo=m+1
 assert cert(n,hi);bs.append(hi)
B=[0]+[max(bs[:d]) for d in range(1,50)]
L=[0]+[max(z for z in range(Q) if 20*z*(Q-z)+45*z*z<4*d*(Q-z)**2) for d in range(1,50)]
H=[0]+[min(z for z in range(Q) if B[d]*(Q-z)**2<=Q*Q) for d in range(1,50)]
print('geometric B',B);print('low',L);print('high',H)
Path('axis.hpp').write_text('constexpr int LOW[50]={'+','.join(map(str,L))+'};\nconstexpr int HIGH[50]={'+','.join(map(str,H))+'};\n')
