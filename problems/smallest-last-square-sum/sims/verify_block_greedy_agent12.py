#!/usr/bin/env python3
"""Independent exact regression for sharp block-graph smallest-last bound."""
from functools import lru_cache
from itertools import product
import networkx as nx


def verify(G):
    n = len(G)
    H = nx.convert_node_labels_to_integers(G)
    adj = [sum(1 << v for v in H[u]) for u in range(n)]
    @lru_cache(None)
    def dp(S):
        if not S:
            return 0, 0
        vertices = [u for u in range(n) if (S >> u) & 1]
        deg = {u: (adj[u] & S).bit_count() for u in vertices}
        d = min(deg.values())
        terms = [(deg[u], dp(S ^ (1 << u))) for u in vertices]
        return (min(k*k+v[0] for k,v in terms),
                max(k*k+v[1] for k,v in terms if k==d))
    O, D = dp((1<<n)-1)
    assert O == H.number_of_edges() + 2*sum(nx.triangles(H).values())//3
    w = sum(sum(i*i for i in range(max(map(len,nx.find_cliques(H.subgraph(C))))))
            for C in nx.connected_components(H))
    assert 9*O-7*D>=2*w, (list(H.edges),O,D,w)
    return O,D,w


def block_graph(G):
    return all(G.subgraph(B).number_of_edges()==len(B)*(len(B)-1)//2
               for B in nx.biconnected_components(G))


def chain(k):
    G=nx.Graph()
    for i in range(k):
        G.add_edges_from([(3*i,3*i+1),(3*i,3*i+2),(3*i+1,3*i+2)])
    for i in range(k-1):
        G.add_edges_from([(3*k+i,3*i),(3*k+i,3*(i+1))])
    return G


def sample_block_graph(sizes, anchors):
    G=nx.Graph();G.add_node(0)
    for q,a in zip(sizes,anchors):
        root=a%len(G)
        V=[root]+list(range(len(G),len(G)+q))
        G.add_edges_from((u,v) for i,u in enumerate(V) for v in V[i+1:])
    return G


def main():
    atlas=[G for G in nx.graph_atlas_g() if block_graph(G)]
    for G in atlas:verify(G)
    print('atlas block graphs:',len(atlas))
    count=0
    for sizes in product(range(1,5),repeat=3):
        for anchors in [(0,0,0),(0,1,2),(0,3,7),(0,2,1)]:
            G=sample_block_graph(sizes,anchors)
            if len(G)>12:continue
            assert block_graph(G);verify(G);count+=1
    print('attached-clique instances:',count)
    for k in range(1,5):
        O,D,w=verify(chain(k));assert (O,D,w)==(7*k-2,9*k-4,5)
    print('4 exact triangle-chain instances; equality reserve holds')
    # verify local arithmetic using balanced partition minimizer and closed form
    for d in range(2,1001):
        W=d*(d+1)*(2*d+1)//6
        for k in range(2,d+1):
            a,b=divmod(d,k);q=(k-b)*a*a+b*(a+1)**2
            assert 2*(k-1)*W+9*q>=7*d*d
    print('499500 local integer inequalities')
if __name__=='__main__':main()
