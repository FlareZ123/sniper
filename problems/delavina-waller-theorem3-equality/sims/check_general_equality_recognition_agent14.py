"""Diagnostic for polynomial preprocessing and residual certificate."""
import itertools
import networkx as nx

def peo(G):
    H=G.copy(); order=[]
    while H:
        v=next((x for x in H if all(H.has_edge(a,b)
               for a,b in itertools.combinations(H[x],2))),None)
        if v is None:return None
        order.append(v);H.remove_node(v)
    return order

def candidate(G):
    if len(G)<3 or not nx.is_connected(G):return None
    C=set(nx.articulation_points(G));U=set(G)-C
    if any(u in U and v in U for u,v in G.edges):return None
    order=peo(G.subgraph(C))
    if order is None:return None
    remaining=C-set().union(*(set(G[u]) for u in U))
    A=set(U)
    for v in order:
        if v in remaining:
            A.add(v);remaining.discard(v);remaining.difference_update(G[v])
    B=set(G)-A
    if not B:return None
    cliques=list(nx.connected_components(G.subgraph(B)))
    if any(G.subgraph(c).number_of_edges()!=len(c)*(len(c)-1)//2 for c in cliques):return None
    if any(sum(bool(set(G[a])&c) for c in cliques)>2 for a in A):return None
    return A,cliques

def violates(G,A,cliques):
    states=[[(None,None)]+[(v,None) for v in c]+[(None,v) for v in c]+
            list(itertools.permutations(c,2)) for c in cliques]
    for choices in itertools.product(*states):
        R={r for r,b in choices if r is not None};T={b for r,b in choices if b is not None}
        if len(R)+len(T)-len(cliques)>sum(bool(set(G[a])&R) and bool(set(G[a])&T) for a in A):return True
    return False

def direct(G):
    V=set(G); subsets=[set(t) for r in range(len(V)+1) for t in itertools.combinations(V,r)]
    a=max(len(s) for s in subsets if all(not G.has_edge(u,v) for u,v in itertools.combinations(s,2)))
    b=max(len(s) for s in subsets if nx.is_bipartite(G.subgraph(s)))
    g=min(len(s) for s in subsets if s and nx.is_connected(G.subgraph(s)) and
          all(v in s or any(u in s for u in G[v]) for v in V))
    return len(V)-g==2*a-b+1

if __name__=="__main__":
    checked=eq=rejected=violations=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):continue
        truth=direct(G);pre=candidate(G);result=pre is not None and not violates(G,*pre)
        assert result==truth,(G.edges,pre,truth)
        checked+=1;eq+=truth;rejected+=pre is None;violations+=pre is not None and not result
    print(checked,eq,rejected,violations,"PASS")
