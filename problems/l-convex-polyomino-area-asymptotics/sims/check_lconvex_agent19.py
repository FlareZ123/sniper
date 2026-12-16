#!/usr/bin/env python3
"""Finite exact diagnostics for L-convex area q-product identities."""
from collections import defaultdict
N=40

def add(a,b,m=1):
 c=defaultdict(int,a)
 for k,v in b.items():c[k]+=m*v
 return {k:v for k,v in c.items() if v}
def shift(a,r,k):return {(x+r,y+k):v for (x,y),v in a.items() if x+y+r+k<=N}
def mul(a,b):
 c=defaultdict(int)
 for (x,y),v in a.items():
  for (r,k),w in b.items():
   if x+y+r+k<=N:c[x+r,y+k]+=v*w
 return {k:v for k,v in c.items() if v}
def geom(q,z,p=1):
 return {(i*q,i*z):(i+1 if p==2 else 1) for i in range(N//(q+z)+1)}
one={(0,0):1}
part=[one]
for k in range(1,N+1):part.append(mul(part[-1],geom(k,0)))
# Direct f recurrence, f[-1]=f[0]=1, f[k]=2f[k-1]-(1-q^k)^2f[k-2].
prev=one;cur=one;G=one.copy();A=one.copy()
for k in range(1,N+1):
 g=mul(cur,part[k]);G=add(G,shift(g,0,k));A=add(A,shift(mul(g,part[k-1]),k,0))
 nxt=add(add(cur,cur),add(add(prev,shift(prev,k,0),-2),shift(prev,2*k,0)),-1)
 prev,cur=cur,nxt
H=one.copy();R={}
for j in range(N):
 w=geom(j,1,2)
 r=shift(mul(H,w),2*j,2)
 new=mul(mul(H,w),{(0,0):1,(2*j+1,2):1})
 diff=add(new,H,-1)
 assert all(v>=0 for v in add(diff,r,-1).values())
 assert all(v>=0 for v in add(shift(diff,j,1),r,-1).values())
 R=add(R,r);H=new
assert add(G,G)==add(add(one,H),add(R,shift(R,1,0),-1),-1)
def T(a):
 res={}
 for (r,k),v in a.items():
  if k:res=add(res,shift(part[k-1],r+k,0),v)
 return res
B=T(H);D=T(R)
assert add(A,A)==add(add(one,one),add(B,add(D,shift(D,1,0),-1),-1))
def diagonal(a):
 res=defaultdict(int)
 for (r,k),v in a.items():res[r+k,0]+=v
 return dict(res)
P=mul(diagonal(H),part[N]);assert all(v>=0 for v in add(P,B,-1).values())
# Explicit positive upper bound: p(q)+(1-q)P/(1+q^3)
U=one.copy()
for k in range(1,N+1):
 for _ in range(2 if k==1 else 3):U=mul(U,geom(k,0))
for j in range(5,N+1,2):U=mul(U,{(0,0):1,(j,0):1})
assert all(v>=0 for v in add(add(part[N],U),add(P,B,-1),-1).values())
vals=[A.get((n,0),0)for n in range(N+1)]
oeis=[1,1,2,6,15,35,76,156,310,590,1098,1984,3515,6094,10398,17434,28837,47038,75820,120794,190479,297365,460056,705576,1073473,1620680,2429352,3616580,5349359,7863564,11491946,16700534,24140606,34716813,49682700,70766326,100343410]
assert vals[:len(oeis)]==oeis
print('Exact identities and positive product inequalities PASS through q-degree',N)
print('First area coefficients:',vals[:15])
