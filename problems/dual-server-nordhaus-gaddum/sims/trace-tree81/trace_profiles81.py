#!/usr/bin/env python3
"""Enumerate all fixed-star no-gain trace patterns, modulo label/star/leaf symmetry.
A representative singleton leaf for each label is forced by the corresponding
singleton cut.  Choose the lex-first singleton leaf for each label and assign
labels in increasing order of the representatives.  Enumerate remaining traces.
"""
from itertools import combinations, permutations,product
import json,sys
from functools import lru_cache

def canonical(shape,masks,d):
 # Quotient label permutations; stars of equal size are interchangeable.
 # Within a star, order leaf masks.  Compare tuples of (size, sorted masks).
 groups=[];i=0
 for k in shape:groups.append(masks[i:i+k]);i+=k
 best=None
 for p in permutations(range(d)):
  cv=[0]*(1<<d)
  for x in range(1,1<<d):
   b=x&-x;cv[x]=cv[x-b]|1<<p[b.bit_length()-1]
  q=tuple(sorted(tuple(sorted(cv[x] for x in g)) for g in groups))
  # Python tuple lexical ordering already canonical including length.
  if best is None or q<best:best=q
 return best

def profiles(shape,d):
 c=len(shape);assert sum(shape)==8 and c==9-d
 star=[];groups=[];i=0
 for j,k in enumerate(shape):star.extend([j]*k);groups.append(range(i,i+k));i+=k
 allm=(1<<d)-1;out=[];cnt=[0,0,0];
 for reps in combinations(range(8),d):
  ms=[0]*8;used=[0]*c
  for a,v in enumerate(reps):ms[v]=1<<a;used[star[v]]|=1<<a
  rem=[v for v in range(8) if not ms[v]]
  def dfs(i):
   if i==len(rem):
    cnt[0]+=1
    # Every nontrivial cut must be obstructed by a star with an entirely
    # red leaf trace and an entirely blue leaf trace.
    for A in range(1,1<<(d-1)):
     B=allm^A
     if not any(any(not(ms[v]&B) for v in L) and any(not(ms[v]&A) for v in L) for L in groups):return
    cnt[1]+=1;out.append(tuple(ms));return
   v=rem[i];s=star[v];free=allm^used[s];m=free
   while m:
    if m&(m-1) or reps[m.bit_length()-1]<v:
     ms[v]=m;used[s]|=m;dfs(i+1);used[s]^=m
    m=(m-1)&free
   ms[v]=0
  dfs(0)
 # Fast quotient by star/leaf symmetry and canonical first singleton renaming;
 # then exact label quotient on remaining unique profiles.
 simple=set()
 for ms in out:
  a=tuple(sorted(tuple(sorted(ms[v] for v in L)) for L in groups))
  simple.add(a)
 # canonical with cached label maps to avoid recomputation
 trans=[]
 for p in permutations(range(d)):
  cv=[0]*(1<<d)
  for x in range(1,1<<d):
   b=x&-x;cv[x]=cv[x-b]|1<<p[b.bit_length()-1]
  trans.append(cv)
 def canon(a):return min(tuple(sorted(tuple(sorted(cv[x] for x in L)) for L in a)) for cv in trans)
 # Orbit deletion: instead of computing min every time, remove all equivalent profiles.
 seen=set();res=[]
 for a in sorted(simple):
  if a in seen:continue
  orbit={tuple(sorted(tuple(sorted(cv[x] for x in L)) for L in a)) for cv in trans}
  seen.update(orbit);z=min(orbit);res.append(z)
 res.sort();cnt[2]=len(res)
 # order groups by size to match input shape; within a group sorted masks.
 res=[tuple(x for L in sorted(a,key=lambda L:(len(L),L)) for x in L) for a in res]
 return cnt,res
if __name__=='__main__':
 d=int(sys.argv[1]);shape=tuple(map(int,sys.argv[2:]));cnt,res=profiles(shape,d)
 print(d,shape,cnt,file=sys.stderr);print(json.dumps(res,separators=(',',':')))
