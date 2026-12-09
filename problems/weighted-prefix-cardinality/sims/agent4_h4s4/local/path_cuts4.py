"""Grouped guarded-residual path cuts, exact for integer code selections."""
from global_tail import data,reduce_pair,HIT,DEAD,residual_graph
from collections import defaultdict
from itertools import combinations
from heapq import heappush,heappop
class PathCuts:
 def __init__(self,base,V,m=2):
  self.base=[w for w in base if 'a' in w];self.V=V;self.m=m;self.n=len(V);W=self.base+V;nb=len(self.base);self.W=W;self.nb=nb
  self.D=list(map(data,W));self.slots=[(l%m,g) for l,g,r in self.D]
  sigs=defaultdict(list)
  for i,(l,g,r) in enumerate(self.D):sigs[l%m,g,r].append(i)
  self.groups=[];self.gids={}
  def gid(L):
   L=tuple(sorted(set(L)));assert L and len({self.slots[i] for i in L})==1
   key=() if any(i<nb for i in L) else tuple(i-nb for i in L)
   if key not in self.gids:self.gids[key]=len(self.groups);self.groups.append(key)
   return self.gids[key]
  starts,adj=residual_graph(W,m);self.states=sorted(adj);self.idx={s:i for i,s in enumerate(self.states)};self.hit=len(self.states);self.idx[HIT]=self.hit
  self.edges=[];self.rev=[[] for _ in range(self.hit+1)]
  for u,ed in adj.items():
   groups=defaultdict(list)
   for i,t in ed:
    if u==t:continue
    groups[t,self.slots[i]].append(i)
   for (t,slot),L in groups.items():
    g=gid(L);a,b=self.idx[u],self.idx[t];self.edges.append((a,b,g));self.rev[b].append((a,g))
  self.starts=[];seen=set();classes=list(sigs.items())
  for ((p,g,r),L),((q,h,s),M) in combinations(classes,2):
   if p!=q or g==h:continue
   t=reduce_pair(g,r,h,s)
   if t is DEAD:continue
   a,b=gid(L),gid(M);key=(self.idx[t],tuple(sorted((a,b))))
   if key not in seen:seen.add(key);self.starts.append(key)
  groups=defaultdict(list)
  for i,j,t in starts:
   if i<nb and j<nb:
    key=(self.idx[t],())
    if key not in seen:seen.add(key);self.starts.append(key)
   elif i<nb<=j:groups[i,t,self.slots[j]].append(j)
   elif j<nb<=i:groups[j,t,self.slots[i]].append(i)
  for (i,t,sl),L in groups.items():
   key=(self.idx[t],(gid(L),))
   if key not in seen:seen.add(key);self.starts.append(key)
  self.rev=tuple(tuple(L) for L in self.rev)
 def separate(self,x,limit=120):
  n=self.n;gs=self.groups
  mass=[sum(float(x[i]) for i in G) if G else 1. for G in gs];weights=[max(0.,1-v) for v in mass]
  dist=[2.]*(self.hit+1);nxt=[None]*(self.hit+1);dist[self.hit]=0.;Q=[(0.,self.hit)]
  while Q:
   d,v=heappop(Q)
   if d!=dist[v]:continue
   if d>=1-1e-8:break
   for u,g in self.rev[v]:
    dd=d+weights[g]
    if dd<dist[u]-1e-10:dist[u]=dd;nxt[u]=(v,g);heappush(Q,(dd,u))
  seen=set();out=[]
  for u,G in self.starts:
   if sum(weights[g] for g in G)+dist[u]>=1-1e-7:continue
   gg=list(G);path=[u];v=u
   while v!=self.hit:
    v,g=nxt[v];gg.append(g);path.append(v)
   r=[0]*n;b=-1
   for g in gg:
    if gs[g]:
     b+=1
     for i in gs[g]:r[i]+=1
   assert b>=0
   z=sum(a*float(t) for a,t in zip(r,x))-b;key=tuple(r),b
   if z>1e-7 and key not in seen:seen.add(key);out.append((z,r,b,('path',u,G,path,gg)))
  out.sort(key=lambda t:-t[0]);return [(r,b,t) for z,r,b,t in out[:limit]]
 def check(self,r,b,tag):
  _,u,G,path,gg=tag;G=tuple(G);assert (u,G) in self.starts and path[0]==u and path[-1]==self.hit
  assert len(gg)==len(G)+len(path)-1 and tuple(gg[:len(G)])==G
  E=set(self.edges)
  for a,c,g in zip(path,path[1:],gg[len(G):]):assert (a,c,g) in E
  rr=[0]*self.n;bb=-1
  for g in gg:
   H=self.groups[g]
   if H:
    bb+=1
    for i in H:rr[i]+=1
  assert tuple(rr)==tuple(r) and bb==b and b>=0
  return True
