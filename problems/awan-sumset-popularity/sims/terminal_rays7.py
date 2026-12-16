"""Exact deterministic-sample diagnostic for shortest-chart terminal ray theorem.
No dependency beyond Python standard library. Run: python terminal_rays7.py k h trials.
Sampling is a test, not the proof.
"""
from collections import Counter
from itertools import combinations
from math import gcd
from random import Random

def sample(k,h,trials,seed=711):
 rng=Random(seed)
 for i in range(trials):
  u=tuple(rng.randint(-h,h)for _ in range(k-1));u+=(-sum(u),)
  v=tuple(rng.randint(-h,h)for _ in range(k-1));v+=(-sum(v),)
  if i%2:
   m=rng.choice([2,3,4,5]);u=tuple(x//m for x in u[:-1]);u+=(-sum(u),)
   v=tuple(x//m for x in v[:-1]);v+=(-sum(v),)
  if max(weight(u),weight(v))>h:continue
  dets=[abs(u[a]*v[b]-u[b]*v[a])for a,b in combinations(range(k),2)]
  if 0 in dets or gcd(*dets)!=1:continue
  D=max(dets)
  if any(all(u[l]*v[m]==u[m]*v[l]for l,m in combinations([t for t in range(k) if t not in (a,b)],2))for a,b in combinations(range(k),2)):continue
  R=2*h*max(map(abs,v))//D;S=2*h*max(map(abs,u))//D
  if (2*R+1)*(2*S+1)>10000:continue
  ds=[]
  for a in range(-R,R+1):
   for b in range(-S,S+1):
    if (a>0 or a==0 and b>0) and gcd(a,b)==1:
     d=tuple(a*x+b*y for x,y in zip(u,v))
     if weight(d)<=h:ds.append((a,b,d))
  if len(ds)<2 or any(0 in d for a,b,d in ds):continue
  yield u,v,ds

def det(p,q):return p[0]*q[1]-p[1]*q[0]
def add(p,q):return p[0]+q[0],p[1]+q[1]
def neg(p):return -p[0],-p[1]
def weight(d):return sum(max(0,x) for x in d)
def check(k,h,trials):
 stats=Counter();N=0
 for u,v,ds in sample(k,h,trials):
  if any(len({abs(d[j])for a,b,d in ds})!=len(ds)for j in range(k)):continue
  dirs=sorted(ds,key=lambda t:(weight(t[2]),sum(x*x for x in t[2]),t[:2]))
  a,b,_=dirs[0];c,e,_=next(t for t in dirs if det((a,b),t[:2]));U=(a,b);V=(c,e);D=det(U,V);assert abs(D)==1
  full={(p,q):d for p,q,d in ds};full.update({neg(p):tuple(-x for x in d)for p,d in list(full.items())})
  for i in range(k):
   M={p:tuple(max(0,x)for x in d)for p,d in full.items()if d[i]<0}
   M={p:c for p,c in M.items()if not any(p!=q and all(x<=y for x,y in zip(e,c))for q,e in M.items())}
   P=set(M)|{neg(p)for p in M};assert U in P and V in P
   C={(det(p,V)//D,det(U,p)//D)for p in P}
   R=max(abs(x)for x,y in C);S=max(abs(y)for x,y in C)
   z=lambda p:full[(p[0]*a+p[1]*c,p[0]*b+p[1]*e)]
   visited={(1,0),(0,1),(-1,0)}
   def walk(p,q):
    r=add(p,q)
    if r not in C:return 0
    visited.add(r);l=walk(p,r)+walk(r,q)
    if l:return l
    assert sum(x*y<0 for x,y in zip(z(p),z(q)))>=2,(u,v,i,p,q)
    return 1
   l=walk((1,0),(0,1))+walk((0,1),(-1,0));assert l<=k//2
   assert visited=={p for p in C if p[1]>=0};assert len(M)<=2+l*(R+S)
   stats[l]+=1
  N+=1
 print(k,h,N,stats,flush=True)
if __name__=='__main__':
 import sys;check(*map(int,sys.argv[1:]))
