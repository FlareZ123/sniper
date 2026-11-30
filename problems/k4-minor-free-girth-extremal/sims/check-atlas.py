import itertools as it
import networkx as nx
from functools import lru_cache

@lru_cache(None)
def hask4(n,E):
    if n<4:
        return False
    G=nx.Graph()
    G.add_nodes_from(range(n))
    G.add_edges_from(E)
    if any(all(G.has_edge(a,b) for a,b in it.combinations(S,2))
           for S in it.combinations(G,4)):
        return True
    if n==4:
        return False
    for a,b in E:
        H=nx.contracted_nodes(G,a,b,self_loops=False)
        H=nx.convert_node_labels_to_integers(H)
        if hask4(n-1,tuple(sorted(tuple(sorted(e)) for e in H.edges()))):
            return True
    return False

def high_girth(G,g):
    for u,v in list(G.edges()):
        G.remove_edge(u,v)
        bad=nx.has_path(G,u,v) and nx.shortest_path_length(G,u,v)<g-1
        G.add_edge(u,v)
        if bad:
            return False
    return True

best={}
for G in nx.graph_atlas_g():
    n=len(G)
    if not n or not nx.is_connected(G):
        continue
    if hask4(n,tuple(sorted(tuple(sorted(e)) for e in G.edges()))):
        continue
    for g in range(3,9):
        if high_girth(G,g):
            best[n,g]=max(best.get((n,g),0),G.number_of_edges())
for (n,g),m in best.items():
    h,l=(g+1)//2,g//2
    assert m==n-1+max(0,(n-l-1)//(h-1)),(n,g,m)
assert len(best)==42
print("42 exact connected Atlas (n,g) maxima agree")
