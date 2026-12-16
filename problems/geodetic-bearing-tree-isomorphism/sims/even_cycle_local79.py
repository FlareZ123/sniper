#!/usr/bin/env python3
"""Finite local forcing for (g+3)-cycles. Run python3 even_cycle_local79.py R 30.
Uses the exact simple-path extension generator of local_core79.py.
For R=2 classify every leaf relative to the marked original 8-cycle;
for R=3,4 reject a repeated (r-1)-path in two girth cycles.
A depth-cap leaf is never an exclusion. No bound on final host order.
"""
from collections import Counter
from itertools import combinations
import local_core79 as L
import sys
r=L.r; g=L.GIRTH; D=L.D; s=r+2

def skeletons(s):
 n=2*s
 def dist(a,b):return min((a-b)%n,(b-a)%n)
 cand=[]
 for u,v in combinations(range(n),2):
  delta=dist(u,v)
  for l in ([s-1,s-3] if delta==s else [s-2] if delta==s-1 else []):
   mask=sum(1<<i for i in range(s) if min(dist(i,u)+l+dist(i+s,v),dist(i,v)+l+dist(i+s,u))<=s-1)
   cand.append((u,v,l,mask))
 out=set()
 def rec(mask,used,arr):
  if mask==(1<<s)-1:
   out.add(min(tuple(sorted((min((e*u+t)%n,(e*v+t)%n),max((e*u+t)%n,(e*v+t)%n),l) for u,v,l in arr)) for t in range(n) for e in [-1,1]));return
  x=next(i for i in range(s) if not mask>>i&1)
  for u,v,l,c in cand:
   if c>>x&1 and not c&mask and not used&((1<<u)|(1<<v)):
    rec(mask|c,used|(1<<u)|(1<<v),arr+[(u,v,l)])
 rec(0,0,[])
 return sorted(out)

def graph(s,arr):
 n=2*s;adj=[set() for _ in range(n)]
 def edge(u,v):adj[u].add(v);adj[v].add(u)
 for i in range(n):edge(i,(i+1)%n)
 for u,v,l in arr:
  for _ in range(l-1):
   w=len(adj);adj.append(set());edge(u,w);u=w
  edge(u,v)
 return adj

def no_double(adj):
 seen=set()
 def walk(path):
  u=path[-1];x=path[0]
  if len(path)==g:
   if x not in adj[u] or path[1]>u:return True
   for i in range(g):
    p=tuple(path[(i+j)%g] for j in range(r));p=min(p,p[::-1])
    if p in seen:return False
    seen.add(p)
   return True
  return all(walk(path+[v]) for v in adj[u] if v>x and v not in path)
 return all(walk([x]) for x in range(len(adj)))

# Test isomorphism fixing the marked cycle up to its dihedral group;
# only fresh vertices require backtracking. The maps preserve all edges.
def marked_iso(a,b):
 n=len(a)
 if n!=len(b):return False
 def extend(f,used):
  if len(f)==n:return True
  u=len(f)
  for v in range(8,n):
   if v not in used and len(a[u])==len(b[v]) and all((j in a[u])==(f[j] in b[v]) for j in range(u)):
    if extend(f+[v],used|{v}):return True
  return False
 for e in [-1,1]:
  for t in range(8):
   f=[(e*u+t)%8 for u in range(8)]
   if all(len(a[u])==len(b[f[u]]) for u in range(8)) and all((v in a[u])==(f[v] in b[f[u]]) for u in range(8) for v in range(8)):
    if extend(f,set(f)):return True
 return False

C8=tuple((i,(i+1)%8) for i in range(8))
extras=[[(0,4),(2,8),(8,9),(9,6)],[(0,8),(3,8),(1,9),(9,10),(5,10),(2,11),(11,12),(6,12),(8,13),(13,14),(10,14),(12,14)],[(0,8),(8,3),(1,9),(9,6)]]
def from_edges(edges):
 a=[set() for _ in range(max(max(x) for x in edges)+1)]
 for u,v in edges:a[u].add(v);a[v].add(u)
 return a
reps=[from_edges(C8+tuple(e)) for e in extras]

def search(adj,stats,depth=0):
 stats['nodes']+=1;stats['maxn']=max(stats['maxn'],len(adj));stats['maxdepth']=max(stats['maxdepth'],depth)
 if stats['nodes']%1000==0:print('progress',dict(stats),flush=True)
 if r>=3 and not no_double(adj):stats['double']+=1;return
 needs=[]
 for x in range(len(adj)):
  d,c=L.layer_dist(adj,x)
  for y in range(x+1,len(adj)):
   if d[y]<=(g+1)//2 and c[y]>1:stats['short_tie']+=1;return
   if d[y]<=D and c[y]>1:needs.append((3-len(adj[x])+3-len(adj[y]),d[y]-1,x,y))
 if depth>=L.DEPTH_CAP:stats['cap']+=1;return
 if not needs:
  if r==2:
   hits=[i for i,b in enumerate(reps) if marked_iso(adj,b)]
   assert len(hits)==1,(hits,adj)
   stats['type'+str(hits[0])]+=1
  else:stats['survivor']+=1
  return
 best=None;cap=500
 for k,(_,l,x,y) in enumerate(sorted(needs)):
  ext=L.witnesses(adj,x,y,l,cap)
  if ext is not None:
   if not ext:stats['no_witness']+=1;return
   if best is None or len(ext)<len(best):best=ext;cap=len(ext)
   if cap==1:break
  if best is not None and k>=11:break
 if best is None:
  _,l,x,y=min(needs);best=L.witnesses(adj,x,y,l,10**18);assert best is not None
 for ext in sorted(best):
  n=len(adj);N=max(n,1+max(max(e) for e in ext));adj.extend(set() for _ in range(N-n))
  for u,v in ext:assert v not in adj[u] and len(adj[u])<3 and len(adj[v])<3;adj[u].add(v);adj[v].add(u)
  search(adj,stats,depth+1)
  for u,v in ext:adj[u].remove(v);adj[v].remove(u)
  del adj[n:]

if __name__=='__main__':
 import time
 assert r in [2,3,4]
 sk=[()] if r==2 else skeletons(s)
 for i,a in enumerate(sk):
  if len(sys.argv)>3 and i!=int(sys.argv[3]):continue
  adj=graph(s,a);L.NMAX=len(adj)+L.DEPTH_CAP*(D-2);stats=Counter();t=time.time();search(adj,stats)
  print('R',r,'case',i,'seed',a,'stats',dict(stats),'seconds',round(time.time()-t,3),flush=True)
  assert not stats['cap'] and not stats['survivor']
  if r==2:assert all(stats['type'+str(k)]>0 for k in range(3))
