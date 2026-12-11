"""Close exact plain-C6 residual supports by forced-octahedron singleton splits.
All recorded certificates are exact integer Farkas certificates. The three
singleton branches exhaust each forced triple because a 2+2+2 complete
tripartite subgraph gives a nonzero octahedral 2-cycle over every field.
"""
from StrictSeedHighRank73 import intervals,matrix
from StrictSeedComponentRank73 import cert_matrix,check_matrix,IND
from StrictSeedSixRank25 import parse_line
from scipy.sparse import csr_matrix,vstack
from itertools import combinations
from collections import Counter
import numpy as np
import json,sys,argparse,time


def singleton_matrix(line,level,singletons):
 V,M,b=matrix(line,level);ix={x:i for i,x in enumerate(V)};rows=[];rhs=[]
 for s in sorted(singletons):
  rows.append({ix['n',s]:1});rhs.append(1)
  for x,i in ix.items():
   if x[0]!='e' or s not in x[1:]:continue
   t=x[2] if x[1]==s else x[1]
   rows.append({i:1} if t==s else {i:1,ix['n',t]:-1});rhs.append(0)
 rr=[];cc=[];dd=[]
 for i,d in enumerate(rows):
  for j,z in sorted(d.items()):rr.append(i);cc.append(j);dd.append(z)
 K=csr_matrix((dd,(rr,cc)),shape=(len(rows),len(V)))
 return V,vstack([M,K],format='csr'),np.r_[b,rhs]

def forced_triples(S):
 masks=[s for s in range(63) if S>>s&1]
 return [tr for tr in combinations(masks,3) if all(not IND[s&t] for s,t in combinations(tr,2))]

def close(line,flags=(),depth=0):
 S,A,*_=parse_line(line);assert S==A
 for L in (4,):
  _,M,b=singleton_matrix(line,L,flags);c,status=cert_matrix(M,b)
  if c is not None:return ['C',L,c]
 # A branch is useful only when no singleton has already been selected
 # from this triple. A complete cover by singleton alternatives suffices;
 # overlapping branches are harmless.
 for tr in forced_triples(S):
  if any(s in flags for s in tr):continue
  # Try the cheap level-4 inequalities before recursing further.
  cs=[]
  for s in tr:
   _,M,b=singleton_matrix(line,4,flags+(s,));c,status=cert_matrix(M,b)
   if c is None:break
   cs.append(['C',4,c])
  if len(cs)==3:return ['O',list(tr),cs]
 for L in (5,6):
  _,M,b=singleton_matrix(line,L,flags);c,status=cert_matrix(M,b)
  if c is not None:return ['C',L,c]
 if depth>=3:return ['OPEN']
 for tr in forced_triples(S):
  if any(s in flags for s in tr):continue
  cs=[close(line,flags+(s,),depth+1) for s in tr]
  if all(not has_open(c) for c in cs):return ['O',list(tr),cs]
 return ['OPEN']

def has_open(t):return t[0]=='OPEN' or (t[0]=='O' and any(has_open(c) for c in t[2]))

def replay(line,t,flags=()):
 S,A,*_=parse_line(line);assert S==A
 if t[0]=='C':
  _,M,b=singleton_matrix(line,t[1],flags);assert check_matrix(M,b,t[2]);return 1
 if t[0]=='O':
  tr=tuple(t[1]);assert tr in forced_triples(S) and len(t[2])==3
  return sum(replay(line,c,flags+(s,)) for s,c in zip(tr,t[2]))
 if t[0]=='OPEN':return 0
 raise ValueError(t[0])

def residuals(path):
 ret=Counter()
 for i,nn,counts,records in map(json.loads,open(path)):
  for r in records:
   if r[0]=='open':ret[tuple(r[1:3])]+=1
 return ret

def main():
 p=argparse.ArgumentParser();p.add_argument('--high',default='component-high.jsonl');p.add_argument('--out',default='component-octahedron.jsonl');p.add_argument('--verify',action='store_true');a=p.parse_args();R=residuals(a.high);seen={};count=0
 if a.verify:
  for S,A,trees in map(json.loads,open(a.out)):
   assert (S,A) in R and (S,A) not in seen;seen[S,A]=True;lines=intervals(S,A);assert len(lines)==len(trees)
   for line,t in zip(lines,trees):assert not has_open(t);count+=replay(line,t)
  assert set(seen)==set(R);print('EXACT OCTAHEDRON REPLAY',len(R),'distinct supports',sum(R.values()),'open occurrences',count,'certificates');return
 with open(a.out,'w',buffering=1) as out:
  for S,A in sorted(R):
   assert S==A,('nonexact open interval',S,A)
   lines=intervals(S,A);ts=[close(line) for line in lines]
   for line,t in zip(lines,ts):count+=replay(line,t)
   out.write(json.dumps([S,A,ts],separators=(',',':'))+'\n')
   print('support',S,'count',R[S,A],'open',any(has_open(t) for t in ts),'certificates',count,flush=True)
 print('COMPLETE',len(R),'distinct supports',sum(R.values()),'open occurrences',count,'certificates')
if __name__=='__main__':main()
