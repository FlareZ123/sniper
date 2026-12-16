# Literal PSD virtual-root 2-sum diagnostics. Requires networkx.
from psd_endpoint_contraction_agent75 import *
from collections import Counter
C=Counter()
def scan(g,rk,cyc):
 V=set(g);r=lambda S:rk[frozenset(S)];d=r(V);C['positive']+=1
 circuits=[A for A in rk if A and r(A)==len(A)-1 and cyc[A]==A]
 for u in V:
  assert len(components(V-{u},r))==1; C['deletion_connected']+=1
  if d<2:continue
  con=any(T and T<=V-{u} and cyc[T]==T and nx.is_connected(g.subgraph(T)) and r(T|{u})==r(T)+1 and T&set(g[u]) for T in rk)
  if not con:
   assert any(u in T and len(T&set(g[u]))>=2 for T in circuits),('root_double',g.edges(),u)
   C['connector_free_root_circuit']+=1
 for A in rk:
  B=V-A
  if min(V) not in A or min(len(A),len(B))<2 or r(A)+r(B)!=d+1:continue
  C['2sep']+=1
  assert cyc[A]==A and cyc[frozenset(B)]==B
  assert nx.is_connected(g.subgraph(A)) and nx.is_connected(g.subgraph(B))
  if min(r(A),r(B))<2:continue
  C['nontrivial_rank_2sep']+=1
  AA={x for x in A if set(g[x])&B};BB={x for x in B if set(g[x])&A}
  assert all(g.has_edge(x,y) for x in AA for y in BB)
  assert len(AA)>=2 and len(BB)>=2
  w=max(V)+1;reps=False
  for P,Q,PA in [(set(A),B,AA),(B,set(A),BB)]:
   G=g.subgraph(P).copy();G.add_edges_from((w,x) for x in PA)
   assert nx.is_biconnected(G)
   q=lambda S:r(S)+r(Q)-r(S|Q)
   rr=lambda S:r(S-{w})+(1-q(S-{w}) if w in S else 0)
   rlocal={};clocal={}
   for T in rk:
    if not T<=P:continue
    for S in [T,T|{w}]:
     rlocal[S]=rr(S);clocal[S]=terminal(G,S)
     assert clocal[S]==frozenset(x for x in S if rr(S-{x})==rr(S))
     C['virtual_subsets']+=1
   assert len(components(P,r))==1
   con=any(T and T<=P and cyc[T]==T and nx.is_connected(g.subgraph(T)) and q(T)==0 and T&PA for T in rk)
   assert not con
   reps|=any(q({x})==1 for x in P)
   for u,v in g.subgraph(P).edges():
    glob=list(obstructions(g,rk,cyc,u,v));loc=list(obstructions(G,rlocal,clocal,u,v))
    assert bool(glob)==bool(loc),(g.edges(),P,Q,u,v,glob,loc)
    for T in glob:
     if nx.is_connected(g.subgraph(T)) and T&Q:
      assert ((T&P)|{w}) in loc
      C['projected_witnesses']+=1
    C['local_edge_decisions']+=1
  if reps:
   C['represented_interface']+=1
  else:
   for u,v in it.product(AA,BB):
    assert any(T in circuits for T in obstructions(g,rk,cyc,u,v))
    C['cross_edge_circuit_detours']+=1
def main():
 for g in list(nx.graph_atlas_g())+[branch((4,m)) for m in range(4,8)]+[branch((4,4,4))]:
  if len(g)<3 or not nx.is_biconnected(g):continue
  rk,cyc=model(g)
  if rk is None:continue
  scan(g,rk,cyc)
 print(dict(C),'PASS')
if __name__=='__main__':main()
