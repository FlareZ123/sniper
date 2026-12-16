#!/usr/bin/env python3
"""Independent exact search for small-diameter cubic geodetic graphs.
Usage: python3 bounded_geodetic79.py GIRTH DIAMETER [CASE]
For girth >=7 and D=(g+3)/2 use mandatory even-cycle skeletons.
Otherwise start from a girth cycle. The excluded even length is g+1.
No external packages, numerical tests, or randomization.
"""
from collections import deque, Counter
from itertools import combinations
import sys

GIRTH=int(sys.argv[1])
D=int(sys.argv[2])
NMAX=3*2**D-2
assert GIRTH>=5 and GIRTH%2==1 and D>=2

def representatives(s):
 def cd(a,b):return min((a-b)%(2*s),(b-a)%(2*s))
 candidates=[]
 for u,v in combinations(range(2*s),2):
  delta=cd(u,v)
  for L in ((s-3,s-1) if delta==s else (s-2,) if delta==s-1 else ()):
   mask=frozenset(i for i in range(s) if min(cd(i,u)+L+cd(i+s,v),cd(i,v)+L+cd(i+s,u))<=s-1)
   candidates.append((u,v,L,mask))
 reps=set()
 # Exhaustive disjoint covers. The least uncovered pair determines the
 # next path, avoiding permutations of the same family.
 def rec(covered,ends,chords):
  if len(covered)==s:
   reps.add(min(tuple(sorted((min((e*u+t)%(2*s),(e*v+t)%(2*s)),max((e*u+t)%(2*s),(e*v+t)%(2*s)),L) for u,v,L in chords)) for e in (-1,1) for t in range(2*s)))
   return
  x=min(set(range(s))-covered)
  for u,v,L,mask in candidates:
   if x in mask and not (mask&covered) and u not in ends and v not in ends:rec(covered|mask,ends|{u,v},chords+[(u,v,L)])
 rec(frozenset(),frozenset(),[])
 return sorted(reps)

def graph(cycle,chords):
 adj=[set() for _ in range(cycle)]
 def edge(u,v):adj[u].add(v);adj[v].add(u)
 for i in range(cycle):edge(i,(i+1)%cycle)
 for u,v,L in chords:
  for j in range(L-1):
   w=len(adj);adj.append(set());edge(u,w);u=w
  edge(u,v)
 return adj

def layer_dist(adj,x):
 n=len(adj);d=[NMAX+1]*n;cnt=[0]*n;d[x]=0;cnt[x]=1;q=deque([x])
 while q:
  u=q.popleft()
  if d[u]>=D:continue
  for v in adj[u]:
   if d[v]==NMAX+1:d[v]=d[u]+1;q.append(v)
   if d[v]==d[u]+1:cnt[v]=min(2,cnt[v]+cnt[u])
 return d,cnt

def allowed(adj,u,v):
 if u==v or len(adj[u])==3 or len(adj[v])==3 or v in adj[u]:return False
 def prohibited(w,used,L):
  if w==v:return L<GIRTH-1 or L==GIRTH
  if L==GIRTH:return False
  return any(prohibited(z,used|{z},L+1) for z in adj[w] if z not in used)
 return not prohibited(u,{u},0)

def witnesses(adj,x,y,L,cap):
 result=set();added=[]
 def walk(u,seen,left):
  if u==y:
   if added:result.add(tuple(sorted(tuple(sorted(e)) for e in added)))
   return
  if left==0:return
  if left==1:
   if y in adj[u]:walk(y,seen|{y},0)
   elif allowed(adj,u,y):
    added.append((u,y));walk(y,seen|{y},0);added.pop()
   return
  for v in sorted(adj[u]-seen):
   walk(v,seen|{v},left-1)
   if len(result)>=cap:return
  if len(adj[u])==3:return
  for v in range(len(adj)):
   if v in seen or not allowed(adj,u,v):continue
   adj[u].add(v);adj[v].add(u);added.append((u,v))
   walk(v,seen|{v},left-1)
   added.pop();adj[u].remove(v);adj[v].remove(u)
   if len(result)>=cap:return
  if len(adj)<NMAX:
   v=len(adj);adj.append({u});adj[u].add(v);added.append((u,v))
   walk(v,seen|{v},left-1)
   added.pop();adj[u].remove(v);adj.pop()
 walk(x,{x},L)
 return None if len(result)>=cap else result

def search(adj,stats,depth=0):
 stats['nodes']+=1
 if stats['nodes']%10000==0:print('progress',dict(stats),flush=True)
 stats['maxn']=max(stats['maxn'],len(adj));stats['maxdepth']=max(stats['maxdepth'],depth)
 needs=[]
 for x in range(len(adj)):
  d,c=layer_dist(adj,x)
  for y in range(x+1,len(adj)):
   if d[y]<=(GIRTH+1)//2 and c[y]>1:stats['short_tie']+=1;return False
   if d[y]<=D and c[y]>1:L=d[y]-1
   elif d[y]>D:L=D
   else:continue
   needs.append((3-len(adj[x])+3-len(adj[y])+(3 if L==D else 0),L,x,y))
 if needs:
  best=None;cap=500
  for k,(_,L,x,y) in enumerate(sorted(needs)):
   ext=witnesses(adj,x,y,L,cap);stats['queries']+=1
   if ext is not None:
    if not ext:stats['no_witness']+=1;return False
    if best is None or len(ext)<len(best):best=ext;cap=len(ext)
    if cap==1:break
   if best is not None and k>=11:break
  if best is None:
   _,L,x,y=min(needs);best=witnesses(adj,x,y,L,10**18);assert best is not None
 else:
  u=next((u for u in range(len(adj)) if len(adj[u])<3),None)
  if u is None:stats['complete']+=1;return True
  best={((u,v),) for v in range(len(adj)) if allowed(adj,u,v)}
  if len(adj)<NMAX:best.add(((u,len(adj)),))
  if not best:stats['no_degree']+=1;return False
 for ext in sorted(best):
  n=len(adj);N=max(n,1+max(max(e) for e in ext));adj.extend(set() for _ in range(N-n))
  for u,v in ext:assert v not in adj[u] and len(adj[u])<3 and len(adj[v])<3;adj[u].add(v);adj[v].add(u)
  if search(adj,stats,depth+1):return True
  for u,v in ext:adj[u].remove(v);adj[v].remove(u)
  del adj[n:]
 return False

if __name__=='__main__':
 import time
 if GIRTH>=7 and D==(GIRTH+3)//2:
  cycle=GIRTH+3;reps=representatives(cycle//2)
 else:cycle=GIRTH;reps=[()]
 print('cycle',cycle,'representatives',reps,flush=True)
 for i,rep in enumerate(reps):
  if len(sys.argv)>3 and i!=int(sys.argv[3]):continue
  stats=Counter();t=time.time();found=search(graph(cycle,rep),stats)
  print('case',i,'found',found,dict(stats),'seconds',round(time.time()-t,3),flush=True)
  assert not found
