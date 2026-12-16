"""Exact rotation-compatible graph algebra search (standard library only).
Rows are graph endomorphisms. At each DFS, impose column adjacency and
row[f_a(b)] pointwise adjacent to f_a o f_b. Pruning uses only necessary
conditions; a full assignment is checked against every ordered triple.
"""
import json,time,sys,functools,os
from itertools import product

def solve(G,verbose=True,limit=0):
 n=G['n'];E={tuple(e) for e in G['edges']};A=[[int((min(i,j),max(i,j)) in E) for j in range(n)] for i in range(n)]
 order=sorted(range(n),key=lambda i:-sum(A[i]));f=[-1]*n;endo=[]
 def rec(k):
  if k==n:endo.append(tuple(f));return
  x=order[k]
  for y in range(n):
   if all(f[i]<0 or not A[x][i] or A[y][f[i]] for i in range(n)):
    f[x]=y;rec(k+1);f[x]=-1
 rec(0);M=len(endo)
 autos=[f for f in endo if len(set(f))==n]
 if len(autos)==M:
  if verbose:print(G.get('mask',G.get('g6','graph')),n,M,'CORE',flush=True)
  return None,0
 idx={f:i for i,f in enumerate(endo)}
 out=[[0]*n for _ in range(n)]
 for i,f in enumerate(endo):
  for x,y in enumerate(f):out[x][y]|=1<<i
 am=[[sum(out[x][y] for y in range(n) if A[v][y]) for v in range(n)] for x in range(n)]
 allmask=(1<<M)-1
 def adjmap(f):
  z=allmask
  for x,y in enumerate(f):
   z&=am[x][y]
   if not z:break
  return z
 adj=[adjmap(f) for f in endo]
 @functools.lru_cache(maxsize=200000)
 def ca(i,j):return adj[idx[tuple(endo[i][endo[j][x]] for x in range(n))]]
 D=[sum(1<<i for i,f in enumerate(endo) if f[a]!=a and ca(i,i)) for a in range(n)]
 def bits(x):
  while x:
   t=x&-x;yield t.bit_length()-1;x^=t
 def prune_base(d):
  while True:
   old=tuple(d)
   if any(x==0 for x in d):return False
   for a in range(n):
    z=0
    for f in bits(d[a]):
     if ca(f,f)&d[endo[f][a]]:z|=1<<f
    d[a]=z
    if not z:return False
    for b in range(n):
     if A[a][b]:
      z=0
      for f in bits(d[a]):
       if adj[f]&d[b]:z|=1<<f
      d[a]=z
      if not z:return False
   if tuple(d)==old:return True
 nodes=0;prunes=0;t=time.monotonic()
 def prop(d):
  nonlocal prunes
  while True:
   if any(x==0 for x in d):prunes+=1;return None
   old=tuple(d)
   sing=[(a,x.bit_length()-1) for a,x in enumerate(d) if x&(x-1)==0]
   for a,f in sing:
    for b in range(n):
     if A[a][b]:d[b]&=adj[f]
     if not d[b]:prunes+=1;return None
     c=endo[f][b];allowed=0
     for g in bits(d[b]):
      h=ca(f,g)
      if c==b:
       if h>>g&1:allowed|=1<<g
      elif c==a:
       if h>>f&1:allowed|=1<<g
      elif h&d[c]:allowed|=1<<g
     d[b]&=allowed
     if d[b] and d[b]&(d[b]-1)==0:d[c]&=ca(f,d[b].bit_length()-1)
     allowed=0
     for g in bits(d[b]):
      c=endo[g][a];h=ca(g,f)
      if c==b:
       if h>>g&1:allowed|=1<<g
      elif c==a:
       if h>>f&1:allowed|=1<<g
      elif h&d[c]:allowed|=1<<g
     d[b]&=allowed
     if d[b] and d[b]&(d[b]-1)==0:
      g=d[b].bit_length()-1;d[endo[g][a]]&=ca(g,f)
   if tuple(d)==old:return d
 def dfs(d):
  nonlocal nodes
  nodes+=1
  if limit and nodes%1024==0 and time.monotonic()-t>limit:raise TimeoutError
  d=prop(d)
  if d is None:return None
  un=[a for a in range(n) if d[a]&(d[a]-1)]
  if not un:
   fs=[x.bit_length()-1 for x in d];table=[endo[f] for f in fs]
   assert all(A[table[i][j]][table[i][k]] and A[table[j][i]][table[k][i]] for i,j,k in product(range(n),repeat=3) if A[j][k])
   assert all(A[table[table[i][j]][k]][table[i][table[j][k]]] for i,j,k in product(range(n),repeat=3))
   return table
  a=min(un,key=lambda a:(d[a].bit_count(),-sum(A[a])))
  for f in bits(d[a]):
   nd=d.copy();nd[a]=1<<f;r=dfs(nd)
   if r is not None:return r
  return None
 try:
  if not prune_base(D):r=None
  else:
   a=min(range(n),key=lambda a:(D[a].bit_count(),-sum(A[a])))
   orbit_seen=set();r=None
   for f in bits(D[a]):
    if f in orbit_seen:continue
    for p in autos:
     if p[a]!=a:continue
     inv=[p.index(x) for x in range(n)]
     orbit_seen.add(idx[tuple(p[endo[f][inv[x]]] for x in range(n))])
    d=D.copy();d[a]=1<<f;r=dfs(d)
    if r is not None:break
 except TimeoutError:
  if verbose:print(G.get('mask',G.get('g6','graph')),n,M,'UNKNOWN','nodes',nodes,'seconds',round(time.monotonic()-t,3),flush=True)
  return 'unknown',nodes
 if verbose:print(G.get('mask',G.get('g6','graph')),n,M,'SAT' if r else 'UNSAT','nodes',nodes,'prunes',prunes,'seconds',round(time.monotonic()-t,3),flush=True)
 if r:print('TABLE',r,flush=True)
 return r,nodes
if __name__=='__main__':
 graphs=json.load(open(sys.argv[1]));shard=int(sys.argv[2]) if len(sys.argv)>2 else 0;shards=int(sys.argv[3]) if len(sys.argv)>3 else 1;limit=int(sys.argv[4]) if len(sys.argv)>4 else 0
 count={'core_or_unsat':0,'sat':0,'unknown':0};start=time.monotonic()
 for G in graphs[shard::shards]:
  r,_=solve(G,limit=limit)
  count['unknown' if r=='unknown' else 'sat' if r else 'core_or_unsat']+=1
  if r and r!='unknown':break
 print('SUMMARY',shard,shards,count,'seconds',round(time.monotonic()-start,3),flush=True)
