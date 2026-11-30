"""Exact closure census for column graphs with small covers.

The closed graph has an edge precisely when the two columns are never
jointly in a size-k independent set. Saturating any graph this way
preserves the size-k independent sets and only relaxes the allowed
constrained-pair graph. This file enumerates every closed graph modulo
the permutations of the fixed size-t cover and equal A-neighbourhoods.
"""
from itertools import permutations,combinations
from pathlib import Path
import runpy
from scipy.optimize import linprog
from fractions import Fraction as Q
import numpy as np
import sys,time

_helpers=runpy.run_path(str(Path(__file__).with_name('high-cover-graph-lp.py')))
model,check=_helpers['model'],_helpers['check']

def closed_reps(k,t):
 assert k>t and t<=4
 ts=list(combinations(range(t),2));B=1<<t
 pp=[tuple(sum(1<<p[j] for j in range(t) if x>>j&1) for x in range(B)) for p in permutations(range(t))]
 # F is the collection of feasible subsets of the fixed cover B,
 # always including the empty set.
 for f in range(1,1<<B,2):
  S=[s for s in range(B) if f>>s&1]
  autos=[];ok=True
  for p in pp:
   v=sum(1<<p[s] for s in S)
   if v<f:ok=False;break
   if v==f:autos.append(p)
  if not ok:continue
  e=sum(1<<i for i,(u,v) in enumerate(ts) if not any(s>>u&1 and s>>v&1 for s in S))
  ind=[s for s in range(B) if not any(e>>i&1 and s>>u&1 and s>>v&1 for i,(u,v) in enumerate(ts))]
  absent=sum(1<<j for j in range(t) if not any(s>>j&1 for s in S))
  types=[a for a in range(B) if a==sum(1<<j for j in range(t) if not any(s>>j&1 and not(s&a) for s in S))]
  assert absent in types
  types.remove(absent);hits={a:[i for i,s in enumerate(S) if a&s] for a in types}
  assert all(hits[a] for a in types)
  types.sort(key=lambda a:(min(S[i].bit_count() for i in hits[a]),-len(hits[a]),a))
  bad=[s for s in ind if not f>>s&1]
  cap=[s.bit_count() for s in S];c=[0]*B
  def dfs(i,left):
   if i==len(types):
    c[absent]=left
    if any(sum(c[a] for a in range(B) if a&s)<=s.bit_count() for s in bad):return
    cc=tuple(c)
    for p in autos:
     c2=[0]*B
     for a,v in enumerate(c):c2[p[a]]=v
     if tuple(c2)<cc:return
    yield cc,e
    return
   a=types[i];hs=hits[a];mx=min(left,*(cap[j] for j in hs))
   for v in range(mx+1):
    c[a]=v
    for j in hs:cap[j]-=v
    yield from dfs(i+1,left-v)
    for j in hs:cap[j]+=v
   c[a]=0
  yield from dfs(0,k)

def target(n):
 d,r=divmod(n,3)
 return Q(2*d-1,2) if r==0 else Q(3*d*(2*d-1),6*d-2) if r==1 else Q(3*d*(2*d+1),6*d+2)

def weighted_model(k,t,c,e):
 obj,E,b,A,d=model(k,t,c,e);n=k+t
 H=sum(x==-(k-1) for x in obj);sizes=list(range(k,2*t,-1))+[2*t]
 for q in range(max(2*t+1,2*n//3+1),k+1):
  a0=np.zeros(len(obj));a0[:H]=2*k-n-1
  for i,s in enumerate(sizes[1:]):a0[H+i]=2*s-n-1 if s>=q else -(s-1)
  A=np.vstack([A,a0]);d=np.append(d,0)
 return obj,E,b,A,d

def run(k,t,weighted=False):
 s=time.time();best=Q(0);bad=[];num=0;T=target(k+t)
 for c,e in closed_reps(k,t):
  obj,E,b,A,d=(weighted_model if weighted else model)(k,t,c,e)
  r=linprog(obj,A_ub=A,b_ub=d,A_eq=E,b_eq=b,bounds=(0,None),method='highs');assert r.success
  v=check(obj,E,b,A,d,r)
  if v>best:best=v;print('best',best,c,e,'at',num,'elapsed',time.time()-s,flush=True)
  if v>T:bad.append((c,e,v))
  num+=1
 print('DONE',k,t,num,len(bad),best,T,time.time()-s,flush=True)
 return num,bad,best
if __name__=='__main__':
 assert __debug__
 k,t=map(int,sys.argv[1:3]);weighted=len(sys.argv)>3
 num,bad,best=run(k,t,weighted)
 # For width 16 the sole exceptional graph is treated separately.
 if (k,t)==(12,4) and weighted:
  assert bad==[((0,)*15+(12,),63,Q(367,76))]
  c,e,_=bad[0];obj,E,b,A,d=weighted_model(k,t,c,e)
  # If no size-11 row occurs, the first lower row-class count is zero.
  a=np.zeros(len(obj));a[sum(x==-(k-1) for x in obj)]=1
  E=np.vstack([E,a]);b=np.append(b,0)
  r=linprog(obj,A_ub=A,b_ub=d,A_eq=E,b_eq=b,bounds=(0,None),method='highs');assert r.success
  assert check(obj,E,b,A,d,r)==Q(143,30)
  print('Exceptional case with no size-11 row passes.')
 else:assert not bad
