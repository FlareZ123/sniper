"""Sanity checks for Agent5 saturation theorem; NetworkX graph atlas."""
import itertools as I, networkx as nx
def admissible(H):
    for u,v in I.combinations(H,2):
        if not H.has_edge(u,v):
            if any(not H.has_edge(a,b) for a,b in I.combinations(set(H[u])&set(H[v]),2)):return False
    for a,b,c in I.combinations(H,3):
        if H.has_edge(a,b) and H.has_edge(a,c) and H.has_edge(b,c):
            if any(not any(H.has_edge(w,x) for x in (a,b,c)) for w in set(H)-{a,b,c}):return False
    return True
def bad(H,t):
    G=nx.complement(H);W=set(G)
    while W:
        if all(len(c)<t for c in nx.connected_components(G.subgraph(W))):return False
        for v in W:
            if all(len(c)<t for c in nx.connected_components(G.subgraph(W-{v}-set(G[v])))):
                W.remove(v);break
        else:return True
    return False
def check(H):
    R=H.subgraph([v for v in H if H.degree(v)<len(H)-1]).copy()
    chordal=(not H or nx.is_chordal(H))
    if not chordal:
        assert not any(nx.triangles(R).values())
        assert not nx.is_forest(R)
    for t in range(2,len(H)+2):
        expected=not chordal and bool(nx.k_core(R,k=t))
        assert bad(H,t)==expected
atlas=[H for H in nx.graph_atlas_g() if admissible(H)]
assert len(atlas)==183
for H in atlas:check(H)
P=nx.petersen_graph();count=0
for mask in range(1<<10):
    H=P.copy();H.add_node(10);H.add_edges_from((10,i) for i in range(10) if mask>>i&1)
    if admissible(H):check(H);count+=1
assert count==12
print('PASS: 183 atlas graphs and 12 admissible Petersen attachments; all t')
