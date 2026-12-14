#!/usr/bin/env python3
"""Exact replay of missing-saturation-edge bounds, no LP or float."""
from verify_anchor11 import *
import math
@lru_cache(None)
def losses(N,q):
 S={Z};X=(0,1,0,0)
 for v in range(N+1):
  for pp in partitions(v):
   if len(pp)>q:continue
   a=mul(X,X)
   for s in pp:a=mul(a,(1,s,0,0))
   S.add(a)
 return tuple(S)
@lru_cache(None)
def loss(N,q,z):return min(dot(z,a) for a in losses(N,q))
def verify_gap(path):
 D=json.load(open(path));r,m=D['r'],D['m'];B=D['z'];A=D['a'];T=[(f,ws) for f in range(m+1) for ws in partitions(m-f)]
 assert r>=m>=1 and r>=3 and len(T)==len(A)
 assert all(len(z)==4 and all(type(x)==int for x in z) for z in B)
 stats=Counter();worst=None
 for (f,ws),(b,i) in zip(T,A):
  assert type(b)==int and b>=1 and type(i)==int and 1<=abs(i)<=len(B)
  z=tuple(B[abs(i)-1]);d=b-1;h=yp(r-m+f)
  dual=[dot(z,mul(h,tuple(int(a==j) for a in range(4)))) for j in range(4)]+[0]
  c4=min(d,f*(r-m));c5=d-c4;c6=0
  if D.get("free",False):
   c5=min(c5,f*(m-1)+f*(m-f)+f*(f-1)//2);c6=d-c4-c5
  v=lower(m-f,ws,None,dual,i<0)+f*z[1]+c4*loss(r+m-4,r-3,z)+c5*loss(r+m-5,r-3,z)
  if c6:v+=c6*loss(r+m-6,r-3,z)
  assert v>0,(f,ws,b,v)
  stats[b]+=1;worst=v if worst is None else min(worst,v)
 print('PASS',r,m,'types',len(T),'directions',len(B),'lower bounds',dict(sorted(stats.items())),'minimum margin',worst)
 return dict(zip(T,(b for b,i in A)))
def verify_witness(path):
 D=json.load(open(path));h=D['h'];q=D['q'];m=D['m'];g=[29,-72,69,-30,5]
 a=[0]*(len(h)+4)
 for i,v in enumerate(h):
  for j,w in enumerate(g):a[i+j]+=v*w
 assert all(type(v)==int for v in h+q) and a==q and sum(h)==sum(q)==1 and all(v>=0 for v in q[1:])
 assert m==sum(i*v for i,v in enumerate(q))
 print('PASS explicit corona witness',2*m,'vertices; multiplicities',[(i,v) for i,v in enumerate(q) if i and v])
if __name__=='__main__':
 verify_gap(sys.argv[1])
 if len(sys.argv)>2:verify_witness(sys.argv[2])
