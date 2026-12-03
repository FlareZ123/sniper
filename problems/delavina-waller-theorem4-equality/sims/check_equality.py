"""Independent finite diagnostics for the equality classification. NetworkX 3.6.1."""
import itertools
import math
import networkx as nx
from collections import defaultdict

def exact_params(G):
    n=len(G)
    vs=list(G)
    b=next(k for k in range(n,0,-1)
           if any(nx.is_bipartite(G.subgraph(S)) for S in itertools.combinations(vs,k)))
    def cds(S):
        return nx.is_connected(G.subgraph(S)) and set(S).union(*(set(G[v]) for v in S))==set(G)
    ga=next(k for k in range(1,n+1)
            if any(cds(S) for S in itertools.combinations(vs,k)))
    return b,ga

def predicted(G):
    n=len(G)
    if n<3:
        return False
    if G.number_of_edges()==n*(n-1)//2:
        return True
    H=nx.complement(G)
    if nx.is_connected(H) and nx.diameter(H)==2 and not any(nx.triangles(H).values()):
        return True
    groups=defaultdict(list)
    for v in G:
        groups[frozenset([v,*G[v]])].append(v)
    Q=G.subgraph([g[0] for g in groups.values()])
    q=len(Q)
    if q>=7 and q%2 and nx.is_connected(Q) and all(d==2 for _,d in Q.degree()):
        return True
    k=(1+math.isqrt(1+8*q))//2
    return (k>=7 and k%2==1 and k*(k-1)//2==q
            and nx.is_isomorphic(Q,nx.line_graph(nx.complete_graph(k))))

def check_atlas():
    ncheck=neq=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):
            continue
        b,ga=exact_params(G)
        assert predicted(G)==(b-ga==1)
        ncheck+=1
        neq+=b-ga==1
    assert (ncheck,neq)==(994,11)
    print("Atlas:",ncheck,"graphs,",neq,"equality graphs, PASS")

def check_line7():
    G=nx.convert_node_labels_to_integers(nx.line_graph(nx.complete_graph(7)))
    vs=list(G)
    def cds(S):
        return nx.is_connected(G.subgraph(S)) and set(S).union(*(set(G[v]) for v in S))==set(G)
    assert any(nx.is_bipartite(G.subgraph(S)) for S in itertools.combinations(vs,6))
    assert not any(nx.is_bipartite(G.subgraph(S)) for S in itertools.combinations(vs,7))
    assert any(cds(S) for S in itertools.combinations(vs,5))
    assert not any(cds(S) for S in itertools.combinations(vs,4))
    assert predicted(G)
    print("L(K7): exact b=6, gamma=5, PASS")

if __name__=="__main__":
    check_atlas()
    check_line7()
