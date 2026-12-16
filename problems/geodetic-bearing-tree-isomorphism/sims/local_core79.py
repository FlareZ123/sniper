#!/usr/bin/env python3
"""Finite local exclusions in arbitrary-order cubic geodetic graphs.
Usage: python3 local_core79.py R [DEPTH_CAP] [k3|triple|chain]
Only tied distances at most r+2 are used, not a diameter assumption.
No external packages, numerical tests, or randomization.
"""
from collections import deque, Counter
import sys
r=int(sys.argv[1]);GIRTH=2*r+1
D=r+2
DEPTH_CAP=int(sys.argv[2]) if len(sys.argv)>2 else 30
NMAX=4*r+3+DEPTH_CAP*(D-2)
assert GIRTH>=5 and GIRTH%2==1 and D>=2
def core(r):
 adj=[set() for _ in range(4)]
 def edge(u,v):adj[u].add(v);adj[v].add(u)
 for u,v,L in [(0,1,1),(1,2,r-1),(2,3,1),(0,2,r+1),(1,3,r+1),(0,3,r+2)]:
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
   else:continue
   needs.append((3-len(adj[x])+3-len(adj[y])+(3 if L==D else 0),L,x,y))
 if depth>=DEPTH_CAP:stats["capped"]+=1;return True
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
  stats['local_survivor']+=1;return True
 for ext in sorted(best):
  n=len(adj);N=max(n,1+max(max(e) for e in ext));adj.extend(set() for _ in range(N-n))
  for u,v in ext:assert v not in adj[u] and len(adj[u])<3 and len(adj[v])<3;adj[u].add(v);adj[v].add(u)
  if search(adj,stats,depth+1):return True
  for u,v in ext:adj[u].remove(v);adj[v].remove(u)
  del adj[n:]
 return False
if __name__=='__main__':
 import time
 mode=sys.argv[3] if len(sys.argv)>3 else 'k3'
 if mode=='k3':adj=core(r)
 else:
  assert r==2 and mode in ('triple','chain')
  if mode=='triple':edges=[(0,1),(0,2),(0,3),(1,4),(4,5),(5,2),(2,6),(6,7),(7,3),(1,8),(8,9),(9,3)]
  else:edges=[(i,(i+1)%5) for i in range(5)]+[(0,5),(5,6),(6,7),(7,1),(2,8),(8,9),(9,10),(10,3)]
  adj=[set() for _ in range(max(max(x) for x in edges)+1)]
  for u,v in edges:adj[u].add(v);adj[v].add(u)
 NMAX=len(adj)+DEPTH_CAP*(D-2)
 stats=Counter();t=time.time();found=search(adj,stats)
 print('mode',mode,'r',r,'found',found,dict(stats),'seconds',round(time.time()-t,3),flush=True)
 assert not found, 'local survivor or depth cap: exclusion NOT established'
