#!/usr/bin/env python3
"""Check every generic model from the exact core-extension census.
No sampling of large primes. The proof reduces a planar model to the
integer quotient by the rational span of all kernel vectors in K(B-B).
"""
from collections import Counter,defaultdict
from math import isqrt
import sys

def layers(p,D,t):return sum(min(p,1+i//10*(D-1)) for i in range(t))

def valid(m,D):return all(layers(263,D,t)<=t*t for t in range(1,m+9))
maxm={D:max(m for m in range(12,26) if valid(m,D)) for D in range(25,38,2)}
assert maxm=={25:25,27:25,29:23,31:17,33:14,35:13,37:12}
cnt=Counter();span=defaultdict(int);detmax=defaultdict(int);npts=0
for line in open(sys.argv[1]):
 a=list(map(int,line.split()));k=a[0];assert k in (1,2) and len(a)==37
 B=list(zip(a[1::3],a[2::3],a[3::3]));assert len(set(B))==12
 L={(x-u,y-v,z-w) for x,y,z in B for u,v,w in B};D=len(L);assert D in range(23,38,2);cnt[k,D]+=1
 if k==1:
  assert all(y==z==0 for x,y,z in B)
  d=max(x for x,y,z in B)-min(x for x,y,z in B);span[D]=max(span[D],d)
  if D!=23:assert maxm[D]*(d-10)+20<=260
  continue
 assert D in (33,35,37) and all(z==0 for x,y,z in B)
 K=4 if D==37 else 5
 L={(x,y) for x,y,z in L};V={(0,0)}
 for _ in range(K):V={(x+u,y+v) for x,y in V for u,v in L}
 npts+=len(V);assert max(max(abs(x),abs(y)) for x,y in V)<263
 ds={abs(x*v-y*u) for x,y in V for u,v in V};detmax[D]=max(detmax[D],max(ds))
 for d in ds:
  if d==0:continue
  # No possible p>257 divides a nonzero determinant.
  for p in range(263,d+1):
   if d%p==0:assert any(p%i==0 for i in range(2,isqrt(p)+1)),(D,B,d,p)
assert cnt=={(1,23):1,(1,25):7,(1,27):44,(1,29):203,(1,31):793,(1,33):2684,(1,35):8170,(1,37):22776,(2,33):1,(2,35):2,(2,37):13}
assert span=={23:11,25:13,27:15,29:17,31:19,33:22,35:26,37:30}
assert detmax=={33:250,35:300,37:192}
print('model counts',sorted(cnt.items()),'span',dict(span),'m',maxm,'det',dict(detmax),'lattice checks',npts)
