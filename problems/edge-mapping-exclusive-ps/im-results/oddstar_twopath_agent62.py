#!/usr/bin/env python3
"""Necessary paired models for D4, two tight type-A incoming sources.
Used at k1 with tight type A hub and k2 with P_h=0. Bad leaves b,w are
in K5 groups at the hub. Four endpoint slots are exhausted by marks.
"""
from collections import Counter
from itertools import combinations,combinations_with_replacement,permutations
from oddstar_tight3_agent62 import CNF
from functools import lru_cache

def label(i,q):return -1 if i<q else (i-q)//5

def pathwords(caps,cliqueR=True,external=(False,False)):
 labs=tuple(sorted(caps));cnt=Counter()
 def dfs(p,gs,zero):
  # Reversal symmetry applied only when both endpoint types are identical.
  if external[0]!=external[1] or tuple(p)<=tuple(reversed(p)):yield tuple(p)
  for j in labs:
   if cnt[j]>=caps[j] or (j==p[-1] and (j!=-1 or cliqueR)):continue
   # External endpoint can evade distance-two coherence; handled by relaxed enumeration separately.
   if j>=0 and j not in gs and len(gs)>=2:continue
   zz=zero
   if len(p)>=2:
    k=p[-2]
    if j>=0 and k>=0 and j!=k:continue
    if k==-1 and j>=0 and zero:continue
    if k>=0 and j==-1:zz=True
   cnt[j]+=1;p.append(j);yield from dfs(p,gs|({j} if j>=0 else set()),zz);p.pop();cnt[j]-=1
 for j in labs:
  if not caps[j]:continue
  cnt[j]+=1;yield from dfs([j],{j} if j>=0 else set(),False);cnt[j]-=1

def cyclecovers(rem,used,cliqueR):
 # Untouched K5--K5 full pairs were discarded. Every positive K5 remainder >=3.
 if any(0<r<3 for j,r in rem.items() if j>=0):return
 labs=[j for j in sorted(rem) if j>=0 and rem[j]]
 def dfs(ls,r,cs):
  if not ls:
   if r==0:yield tuple(cs)
   elif not cliqueR and r>=5:yield tuple(cs)+((-1,)*r,)
   return
  j=ls[0];a=rem[j];rest=ls[1:]
  if r>=a:yield from dfs(rest,r-a,cs+[(j,-1)*a])
  for k in rest:
   if rem[k]!=a or (j not in used and k not in used):continue
   yield from dfs([x for x in rest if x!=k],r,cs+[(j,k)*a])
 yield from dfs(labs,rem[-1],[])

def cyc_norm(c):
 return min(tuple(c[i:]+c[:i]) for i in range(len(c)))

def canonical(paths,cycles,same,g):
 # Fixed hole labels 0 and (0 or 1), exchange all remaining K5s.
 fixed=1 if same else 2
 best=None
 for perm in permutations(range(fixed,g)):
  d=dict(zip(range(fixed,g),perm));d.update({-1:-1,**{i:i for i in range(fixed)}})
  ps=[tuple(d[x] for x in p) for p in paths];ps=tuple(sorted(min(p,p[::-1]) for p in ps))
  cs=tuple(sorted(cyc_norm(tuple(d[x] for x in c)) for c in cycles))
  t=ps,cs
  if best is None or t<best:best=t
 return best

def patterns(q,g,same):
 # q4 or q8, g parity determined by t odd and q+k=5 or 10.
 caps={-1:q,**{j:5-(1 if j==0 else 0)-(1 if j==(0 if same else 1) else 0) for j in range(g)}}
 cliqueR=q==4
 words=list(pathwords(caps,cliqueR))
 # Each path with its visitation counts; prefilter pair compatibility.
 ws=[(p,tuple(p.count(j) for j in caps)) for p in words]
 ca=tuple(caps.values());labs=tuple(caps);seen=set()
 for i,(p,c1) in enumerate(ws):
  for p2,c2 in ws[i:]:
   rr=tuple(a-b-c for a,b,c in zip(ca,c1,c2))
   if any(x<0 for x in rr) or any(0<x<3 for x in rr[1:]):continue
   rem=dict(zip(labs,rr));used=set(p)|set(p2)|{0,0 if same else 1}
   for cs in cyclecovers(rem,used,cliqueR):
    can=canonical((p,p2),cs,same,g)
    if can in seen:continue
    seen.add(can);yield can
