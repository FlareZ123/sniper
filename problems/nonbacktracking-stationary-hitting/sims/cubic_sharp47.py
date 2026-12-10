from fractions import Fraction as F
import networkx as nx
from itertools import combinations
from collections import defaultdict, Counter
from functools import lru_cache

C=F(395,1512); L=F(2,3)-C

def bound(s,k):
 return (C+F(1,3))*s+L*(k-2)-1

def graphs(degrees, fixed=()):
 """All simple labelled graphs with the given degrees and fixed edges."""
 n=len(degrees); d=list(degrees); e=list(fixed)
 for i,j in e:
  d[i]-=1;d[j]-=1
 def go(v):
  while v<n and d[v]==0:v+=1
  if v==n:
   yield tuple(e);return
  if d[v]<0:return
  candidates=[j for j in range(v+1,n) if d[j]>0 and (v,j) not in fixed]
  if len(candidates)<d[v]:return
  dv=d[v]
  for w in combinations(candidates,dv):
   d[v]=0
   for j in w:d[j]-=1;e.append((v,j))
   if all(0<=d[j]<=sum(1 for i in range(v+1,n) if i!=j and d[i]>0) for j in range(v+1,n)):
    yield from go(v+1)
   for j in reversed(w):d[j]+=1;e.pop()
   d[v]=dv
 yield from go(0)


def inverse(a):
 n=len(a);M=[list(map(F,row))+[F(i==j) for j in range(n)] for i,row in enumerate(a)]
 for i in range(n):
  z=next(j for j in range(i,n) if M[j][i]);M[i],M[z]=M[z],M[i]
  p=M[i][i];M[i]=[x/p for x in M[i]]
  for j in range(n):
   if j==i:continue
   q=M[j][i]
   if q:M[j]=[x-q*y for x,y in zip(M[j],M[i])]
 return [row[n:] for row in M]


def all_j(G):
 """Sum over target-neighbor port cross products with root point source."""
 n=len(G);vals=[F(0)]*n
 for v in range(n):
  nodes=[u for u in G if u!=v];ix={u:i for i,u in enumerate(nodes)};ans=[]
  for t in (0,1):
   M=[[F(0)]*(n-1) for _ in range(n-1)]
   for a,b in G.edges():
    g=F(1,1+t*int(v in (a,b)))
    if a!=v:M[ix[a]][ix[a]]+=g
    if b!=v:M[ix[b]][ix[b]]+=g
    if a!=v and b!=v:M[ix[a]][ix[b]]-=g;M[ix[b]][ix[a]]-=g
   I=inverse(M);ans.append([[I[ix[u]][j]/(1+t) for j in range(n-1)] for u in G[v]])
  for r in nodes:
   vals[r]+=sum(x[ix[r]]*y[ix[r]] for x,y in zip(*ans))
 return vals


def main():
 for n,k in [(3,1),(4,2),(5,1),(6,2),(7,1),(9,1)]:
  groups=defaultdict(list);labelled=0;ok=0;maxj=F(0);witness=None;count=0;allmax=F(0)
  fixed=((0,1),(0,2)) if k==1 else ()
  for es in graphs([2]*k+[3]*(n-k),fixed):
   labelled+=1
   G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(es)
   assert sorted(dict(G.degree()).values())==[2]*k+[3]*(n-k)
   if not nx.is_connected(G) or list(nx.bridges(G)):continue
   ok+=1
   h=nx.weisfeiler_lehman_graph_hash(G)
   if any(nx.is_isomorphic(G,H) for H in groups[h]):continue
   groups[h].append(G);count+=1
   vals=all_j(G)
   a=max(vals[r] for r in G if G.degree(r)==2)
   allmax=max(allmax,max(vals))
   assert max(vals)<=bound(n,k)+F(1,21)
   if a>maxj:maxj=a;witness=(nx.to_graph6_bytes(G,header=False).decode().strip(), vals)
   assert a<=bound(n,k), (n,k,a,bound(n,k),witness)
   assert n==5 and k==1 or a<=bound(n,k)-F(n,500)
  print('s,k',n,k,'labelled',labelled,'bridgeless',ok,'isomorphism classes',count,'max',maxj,'all-roots max',allmax,'bound',bound(n,k),'witness',witness,flush=True)
if __name__=='__main__':main()
