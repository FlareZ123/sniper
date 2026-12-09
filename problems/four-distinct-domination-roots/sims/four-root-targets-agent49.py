#!/usr/bin/env python3
from math import comb
from itertools import product

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):c[i+j]+=u*v
 return c

def powp(a,k):
 b=[1]
 for _ in range(k):b=mul(b,a)
 return b

def record(label,gamma,fac):
 d=[0]*gamma+fac;n=len(d)-1
 L=comb(n,2)-d[n-2]
 R=n-L
 if not (1<=L and 2<=R<=9 and gamma<=R and 2*gamma<=n):return
 p3=sum(d[j]*comb(j,n-3)*(-1)**(j-n+3) for j in range(n-3,n+1))
 z=-p3
 S=[s for s in range(1,min(L,gamma,R)+1) if 5*(gamma-s)<=2*(R-s)]
 if not S:return
 print(f'{label} {n} {L} {gamma} {z} '+ ' '.join(map(str,d)))

for a,b,c in [(4,4,2),(4,5,3),(5,8,5),(5,9,8)]:
 for k in range(1,10):record(f'C-{a}-{b}-{c}-{k}',(a-3)*k,powp([c,b,a,1],k))
for A,b,c in [(2,1,1),(2,1,3),(2,1,5),(4,2,2),(6,2,2)]+[(A,3,3) for A in range(4,12,2)]:
 for l,k in product(range(1,20),repeat=2):
  gamma=(A-1)*l+(b-2)*k
  if gamma<=0 or gamma>9:continue
  record(f'M-{A}-{b}-{c}-{l}-{k}',gamma,mul(powp([A,1],l),powp([c,b,1],k)))
