"""Exact remaining small smaller-prime-order cases; no floating point."""
from math import comb,isqrt
P=[p for p in range(5,31) if all(p%d for d in range(2,isqrt(p)+1))]
N=0;good=[]
for d in P:
 for e in P:
  if d>=e: continue
  for k in range(e,(d*e-3)//2+1):
   l,r=divmod(k,d)
   a0=(-1)**l*comb(e-2,l)-(l+1)
   b0=(-1)**l*comb(e-2,l-1)+l
   assert a0%e==b0%e==0
   a,b=a0//e,b0//e
   for X in range(d):
    N+=1
    p=[sum((X-i*y)%d <= r-i for i in range(1,r+1)) for y in range(d)]
    t=d-2-r
    q=[sum((d-1-X-i*y)%d<=t-i for i in range(1,t+1)) for y in range(d)]
    w=[sum((k-i-(X-i*y)%d)//d+1 for i in range(e,k+1,e) if (X-i*y)%d<=k-i) for y in range(d)]
    if len(set(a*p[y]+b*q[y]+w[y] for y in range(d)))==1:
     good.append((d,e,k,X))
print('profiles',N,'survivors',len(good),good[:20]);assert N==38450 and not good
