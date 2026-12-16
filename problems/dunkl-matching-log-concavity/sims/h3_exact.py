import networkx as nx,random
from fractions import Fraction
from itertools import combinations
from math import comb
from collections import Counter
def mask(n,edges):
 return tuple(tuple(sorted(e)) for e in edges)
def matching_rows(n,es,k):
 adj=[0]*n
 for a,b in es:adj[a]|=1<<b;adj[b]|=1<<a
 def go(avail,k,poly):
  if k==0:yield poly;return
  if avail.bit_count()<2*k:return
  u=(avail&-avail).bit_length()-1;avail^=1<<u
  yield from go(avail,k,poly)
  vs=adj[u]&avail
  while vs:
   v=vs&-vs;vs^=v
   q={m|1<<u:c for m,c in poly.items()};q.update({m|v:-c for m,c in poly.items()})
   yield from go(avail^v,k-1,q)
 yield from go((1<<n)-1,k,{0:1})
def rank(n,g,k):
 B={}
 for row in matching_rows(n,g,k):
  row={j:Fraction(v) for j,v in row.items()}
  for i,b in B.items():
   x=row.get(i,0)
   if x:
    for j,y in b.items():
     z=row.get(j,0)-x*y
     if z:row[j]=z
     else:row.pop(j,None)
  if row:
   i=min(row);x=1/row[i];B[i]={j:x*y for j,y in row.items()}
 return len(B)
def parameters(G):
 r=len(G)-nx.number_connected_components(G);blocks=list(nx.biconnected_components(G)); c=Counter(v for b in blocks for v in b); c={v:z-1 for v,z in c.items()}
 t=sum(len(b)>=3 for b in blocks);d=t+sum(comb(v+1,2) for v in c.values())
 W=sum(sum(c[v] for v in b) for b in blocks if len(b)==3)+2*sum(comb(v+1,3) for v in c.values())+sum(c[u]*c[v] for b in blocks if len(b)==2 for u,v in [tuple(b)])
 e=2*sum(len(b)>=5 for b in blocks)
 bad=[b for b in blocks if len(b)==3 and all(c[v]>0 for v in b)]
 return r,d,W,e,blocks,c,bad
def forest(G):
 r,d,W,e,blocks,c,bad=parameters(G);F=nx.Graph();nextid=max(G.nodes,default=-1)+1
 def new():
  nonlocal nextid
  v=nextid;nextid+=1;return v
 for b in blocks:
  L=sorted(b,key=lambda v:c[v],reverse=True)
  if len(b)==2:F.add_edge(*L);continue
  if len(b)==3:
   if b in bad:
    u,v,w=L;F.add_edge(u,v);F.add_edge(w,new())
   else:
    u,v,w=L;assert c[w]==0;F.add_edge(u,w);F.add_edge(v,w)
   continue
  u,v,*rem=L;F.add_edge(u,v);x=new();F.add_edge(rem[0],x);F.add_edge(rem[1],x)
  for w in rem[2:]:F.add_edge(w,new())
 assert nx.is_forest(F) and F.number_of_edges()==r
 L=nx.line_graph(F);dp=L.number_of_edges();Wp=sum(comb(z,2) for u,z in L.degree())-sum(nx.triangles(L).values())//3
 assert dp==d-len(bad),(d,dp,len(bad))
 assert W<=Wp+2*len(bad),(W,Wp,bad)
 if r>=8 or (r==7 and bad) or (r==6 and dp>=4) or not bad:
  assert (r-2)*(dp*(r*(r-1)+2*dp))>=3*r*(r-1)*Wp
  assert (r-2)*(d*(r*(r-1)+2*d))>=3*r*(r-1)*W
 return r,d,W,e
def check(G,exact=True):
 r,d,W,e=forest(G) if G.number_of_edges() else (0,0,0,0)
 h2=comb(r,2)-d if r>=2 else 0
 h3=max(0,comb(r,3)-d*(r-2)+W-e) if r>=3 else 0
 if exact and len(G)>=3:
  g=mask(len(G),list(G.edges));h2act=rank(len(G),g,2);h3act=rank(len(G),g,3)
  assert h2==h2act,(G.edges,h2,h2act)
  assert h3>=h3act,(G.edges,h3,h3act,r,d,W,e)
 if r>=3:assert 2*(r-2)*h2*h2>=3*r*(r-1)*h3,(G.edges,r,d,W,e,h2,h3)
if __name__=='__main__':
 for i,G in enumerate(nx.graph_atlas_g()):check(G)
 print('atlas pass',i+1,flush=True)
 rng=random.Random(104);N=10000
 for i in range(N):
  G=nx.Graph();G.add_node(0);n=rng.randint(3,60)
  while len(G)<n:
   v=rng.randrange(len(G));ell=min(n-len(G)+1,rng.choice([2,2,2,3,3,4,5,6,7,8]));S=[v]+list(range(len(G),len(G)+ell-1));G.add_edges_from(combinations(S,2))
  check(G,False)
 print('random block graphs pass',N,flush=True)
