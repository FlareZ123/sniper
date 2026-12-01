"""Direct check of the Cartesian eccentric component/parity theorem."""
from itertools import product, combinations_with_replacement
from math import prod
import random
import networkx as nx

def data(G):
    ds=dict(nx.all_pairs_shortest_path_length(G))
    e={x:max(ds[x].values()) for x in G}
    H=nx.Graph(); H.add_nodes_from(G)
    H.add_edges_from((x,y) for x in G for y,d in ds[x].items() if x!=y and d==min(e[x],e[y]))
    return H

def canonical_partition(P):
    return frozenset(frozenset(C) for C in P)

def factor_labels(G):
    H=data(G)
    labels={}
    for i,C in enumerate(nx.connected_components(H)):
        h=H.subgraph(C)
        colors=nx.bipartite.color(h) if nx.is_bipartite(h) else None
        for x in C:
            labels[x]=(i, None if colors is None else colors[x])
    return labels

def check(gs):
    P=nx.Graph(); P.add_nodes_from(product(*(G.nodes for G in gs)))
    for x in P:
        for i,G in enumerate(gs):
            for y in G[x[i]]:
                P.add_edge(x,x[:i]+(y,)+x[i+1:])
    labels=[factor_labels(G) for G in gs]
    buckets={}
    for x in P:
        l=[f[v] for f,v in zip(labels,x)]
        colors=[c for _,c in l if c is not None]
        key=(tuple(i for i,_ in l),tuple(c^colors[0] for c in colors[1:]))
        buckets.setdefault(key,[]).append(x)
    E=data(P)
    assert canonical_partition(buckets.values())==canonical_partition(nx.connected_components(E))
    for (ids,bits),vs in buckets.items():
        x=vs[0]
        b=any(f[v][1] is not None for f,v in zip(labels,x))
        assert nx.is_bipartite(E.subgraph(vs))==b
    a=[];b=[]
    for G in gs:
        H=data(G)
        cs=[nx.is_bipartite(H.subgraph(C)) for C in nx.connected_components(H)]
        a.append(cs.count(False));b.append(cs.count(True))
    assert len(buckets)==(prod(x+2*y for x,y in zip(a,b))+prod(a))//2

def main():
    gs=[G for G in nx.graph_atlas_g() if 2<=len(G)<=5 and nx.is_connected(G)]
    pairs=0
    for G,H in combinations_with_replacement(gs,2):
        check([G,H]);pairs+=1
    rng=random.Random(471201)
    small=[G for G in gs if len(G)<=4]
    higher=0
    for _ in range(300):
        check(rng.choices(gs,k=3));higher+=1
    for _ in range(100):
        check(rng.choices(small,k=4));higher+=1
    print(f'{len(gs)} connected factors; {pairs} unordered pairs; {higher} seeded higher products; all component, bipartition, and count checks passed')
if __name__=='__main__':main()
