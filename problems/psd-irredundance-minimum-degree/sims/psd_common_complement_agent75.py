# Literal PSD common-complement and nested attachment replay.
from psd_endpoint_contraction_agent75 import *
from collections import Counter
C=Counter()
def scan(g,rk,cyc):
 V=set(g);r=lambda S:rk[frozenset(S)];d=r(V);C['positive']+=1
 irr=not any(min(r(A),r(V-A))>=2 and r(A)+r(V-A)==d+1 for A in rk)
 C['irreducible']+=irr
 circuits=[A for A in rk if A and r(A)==len(A)-1 and cyc[A]==A]
 for u,v in it.combinations(V,2):
  I={u,v}
  if r(I)!=2:continue
  pair_circuits=[A for A in circuits if I<=A]
  seen=set().union(*pair_circuits)
  Z=(V-seen)|I
  reps=[]
  for x in sorted(Z):
   if not any(r({x,y})==1 for y in reps):reps.append(x)
  if irr:
   assert r(Z)==len(reps)
   C['independent_exceptions']+=1
   for D in circuits:
    if len(D)<3:continue
    Y=next((Y for Y in rk if len(Y)==d-r(D) and r(D|Y)==d and r(I|Y)==len(Y)+2),None)
    assert Y is not None
    C['common_complements']+=1
  if not g.has_edge(u,v):continue
  K=({u}|set(g[u]))&({v}|set(g[v]))
  Ks=[]
  for x in sorted(K):
   if not any(r({x,y})==1 for y in Ks):Ks.append(x)
  if irr and r(K)<len(Ks):
   assert any((A-I)&K for A in pair_circuits);C['dependent_active_intersection']+=1
  if irr and not any(A in circuits for A in obstructions(g,rk,cyc,u,v)):
   assert r(K)==len(Ks);C['irreducible_no_detour']+=1
  for D in circuits:
   if D&I:continue
   for t in (D&K)-seen:
    parts=list(nx.connected_components(g.subgraph(D-{t})))
    p={i for i,A in enumerate(parts) if A&set(g[u])}
    q={i for i,A in enumerate(parts) if A&set(g[v])}
    assert p<=q or q<=p
    assert p and q
    h=g.subgraph((D|I)-{t}).copy()
    h.remove_edge(u,v);assert nx.has_path(h,u,v)
    C['nested_attachment_cases']+=1
def main():
 for g in list(nx.graph_atlas_g())+[branch((4,m)) for m in range(4,8)]+[branch((4,4,4))]:
  if len(g)<3 or not nx.is_biconnected(g):continue
  rk,cyc=model(g)
  if rk is None:continue
  scan(g,rk,cyc)
 print(dict(C),'PASS')
if __name__=='__main__':main()
