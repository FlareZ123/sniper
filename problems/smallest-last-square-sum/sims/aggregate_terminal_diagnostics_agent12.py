"""Independent graph diagnostics for aggregate_terminal_agent12.py."""
from fractions import Fraction as Q
from functools import lru_cache
import random
import networkx as nx
from aggregate_terminal_agent12 import C, BETA, f, R, W, stops, regular, J7debt

def cactus(G):
 return all(len(B)==2 or all(G.subgraph(B).degree(v)==2 for v in B) for B in nx.biconnected_components(G))
def special(G):
 return len(G) in (5,6) and G.number_of_edges()==len(G)+1 and cactus(G) and sum(1 for v,d in G.degree() if d==2)==4

def check(G):
 G=nx.convert_node_labels_to_integers(G);n=len(G);full=(1<<n)-1
 rows=[sum(1<<j for j in G[i]) for i in range(n)]
 def verts(S):
  while S:
   b=S&-S;yield b.bit_length()-1;S^=b
 @lru_cache(None)
 def edges(S):return sum((rows[i]&S).bit_count() for i in verts(S))//2
 @lru_cache(None)
 def loads(S):
  if not S:return (Q(0),)*n
  best=Q(n+1);W=0;T=S
  while T:
   l=Q(edges(S)-edges(S^T),T.bit_count())
   if l<best:best=l;W=T
   elif l==best:W|=T
   T=(T-1)&S
  l=list(loads(S^W))
  for i in verts(W):l[i]=best
  return tuple(l)
 @lru_cache(None)
 def psi(S):
  H=G.subgraph(list(verts(S)))
  cc=sum(cactus(H.subgraph(K)) and not special(H.subgraph(K)) for K in nx.connected_components(H))
  return sum(f(l) for l in loads(S))+BETA*cc
 @lru_cache(None)
 def exact(S):
  if not S:return 0,0
  ds={v:(rows[v]&S).bit_count() for v in verts(S)};d=min(ds.values())
  return min(j*j+exact(S^(1<<v))[0] for v,j in ds.items()),d*d+max(exact(S^(1<<v))[1] for v,j in ds.items() if j==d)
 def prune(S):
  l=0
  while True:
   v=next((v for v in verts(S) if (rows[v]&S).bit_count()<2),None)
   if v is None:return S,l
   assert (rows[v]&S).bit_count()==1
   S^=1<<v;l+=1
 O,D=exact(full);assert C*D<=O,(G.edges(),O,D)
 checks=[0,0,0,0,0]
 for S in range(1,full+1):
  H=G.subgraph(list(verts(S)));ds=dict(H.degree());d=min(ds.values());n0=len(H)
  if d<2 or not nx.is_connected(H):continue
  if d==2 and (all(j==d for j in ds.values()) or special(H)):
   assert psi(S)>=C*exact(S)[1];checks[4]+=1;continue
  if len(set(ds.values()))==1 and (n0==d+1 or (d,n0) in stops):
   debit=max(0,C*W(d)-(d+1)*f(Q(d,2)))
   assert psi(S)+debit>=C*exact(S)[1];checks[4]+=1;continue
  def test(T,cost,k,allow=0,extra=0):
   reserve=sum(R(loads(S)[i])-R(loads(T)[i]) for i in verts(T))
   val=psi(S)-psi(T)-reserve-extra+allow
   assert val>=C*cost,(list(H.edges()),list(verts(S^T)),cost,val,C*cost)
   checks[k]+=1
  if d==2:
   for v,j in ds.items():
    if j==2:
     T,l=prune(S^(1<<v));test(T,4+l,0)
   continue
  todo={S};seen=set()
  while todo:
   T=todo.pop()
   if T in seen:continue
   seen.add(T);k=(S^T).bit_count();a=d-k+1
   nxt=[v for v in verts(T) if (rows[v]&T).bit_count()==d-k]
   if nxt:
    todo.update(T^(1<<v) for v in nxt);continue
   assert 1<=k<=d and T
   cost=sum(j*j for j in range(a,d+1));allow=extra=0;kind=1
   if (d,k) in [(3,2),(5,3)]:
    sz=3 if d==3 else 4
    kids=[K for K in nx.connected_components(G.subgraph(list(verts(T)))) if len(K)==sz and all((rows[v]&T).bit_count()==sz-1 for v in K)]
    if kids:
     assert len(kids)==1
     T^=sum(1<<v for v in kids[0]);cost+=W(sz-1);kind=2 if d==3 else 3
     if d==5:
      extra=sum(R(loads(S)[v])-R(Q(5,2)) for v in verts(S^T));allow=J7debt
   if a==1:T,l=prune(T);cost+=l
   test(T,cost,kind,allow,extra)
 return checks

if __name__=='__main__':
 Gs=[g for g in nx.graph_atlas_g() if len(g)]
 rng=random.Random(121374)
 for n in range(8,12):
  for p in (0.2,0.4,0.6,0.8,0.95):Gs.append(nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32)))
 # Triangle child with all four external incidences: K5 minus two disjoint edges.
 H=nx.complete_graph(5);H.remove_edges_from([(0,2),(1,3)]);Gs.append(H)
 # J5 bridge to K4: triangle receives three external incidences from pair.
 H=nx.disjoint_union(nx.complete_graph(2),nx.complete_graph(3));H.add_edges_from([(0,2),(1,3),(1,4)])
 H=nx.disjoint_union(H,nx.complete_graph(4));H.add_edge(0,5);Gs.append(H)
 # J7 with eight exterior incidences to K4 and one to K6.
 H=nx.disjoint_union(nx.complete_graph(3),nx.complete_graph(4));H.add_edges_from([(0,3),(0,4),(0,5),(1,3),(1,4),(1,6),(2,5),(2,6)])
 H=nx.disjoint_union(H,nx.complete_graph(6));H.add_edge(2,7);Gs.append(H)
 # J7 with all nine exterior incidences, no bridge.
 H=nx.disjoint_union(nx.complete_graph(3),nx.complete_graph(4));H.add_edges_from([(0,3),(0,4),(0,5),(1,3),(1,4),(1,6),(2,5),(2,6),(2,3)]);Gs.append(H)
 totals=[0]*5
 for i,G in enumerate(Gs):
  t=check(G);totals=[x+y for x,y in zip(totals,t)]
 print('graph diagnostics',len(Gs),totals,'PASS',flush=True)
