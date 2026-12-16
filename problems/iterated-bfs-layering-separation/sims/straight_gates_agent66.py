"""Finite diagnostics for the straight-continuation obstruction (not a proof premise)."""
import networkx as nx
from itertools import product
from collections import Counter


def straight_continuations(G):
    n = {u: set(G[u]) for u in G}
    return {(u,v): tuple(w for w in n[v] - n[u] - {u}
                         if n[u] & n[w] == {v})
            for u in G for v in n[u]}


def distance_cells(G, roots):
    d = {v: min(nx.shortest_path_length(G, r, v) for r in roots) for v in G}
    cells = {}
    for v,h in d.items():
        cells.setdefault(h, set()).add(v)
    return d,cells


def valid_mult_weights(G):
    edges=list(G.edges())
    deg=dict(G.degree())
    extra={v: 3-deg[v] for v in G}
    weights={}
    def go(i):
        if i==len(edges):
            yield dict(weights)
            return
        u,v=edges[i]
        e=frozenset((u,v))
        for k in range(min(extra[u],extra[v])+1):
            weights[e]=k+1
            extra[u]-=k; extra[v]-=k
            yield from go(i+1)
            extra[u]+=k; extra[v]+=k
    yield from go(0)


def root_has_pure_cycle(G, weights, cells, degrees):
    for h, layer in cells.items():
        if h==0:
            continue
        for C in nx.connected_components(G.subgraph(layer)):
            if len(C)<2 or any(degrees[v]!=3 for v in C):
                continue
            if all(sum(weights[frozenset((u,v))] for u in G[v] if u in C)==2 for v in C):
                return True
    return False


def main():
    counts=Counter()
    vertex_survivors=[]
    for G in nx.graph_atlas_g():
        if G.number_of_nodes()<2 or not nx.is_connected(G): continue
        counts['connected graphs']+=1
        tr=straight_continuations(G)
        if any(len(w)>1 for w in tr.values()): continue
        counts['straight-deterministic graphs']+=1
        for r in G:
            d,cells=distance_cells(G,(r,))
            for h, layer in cells.items():
                if h==0: continue
                gate=[v for v in layer if sum(d[u]==h-1 for u in G[v])==1]
                assert len(gate)<=G.degree(r)
                for v in gate:
                    w=v
                    while d[w]>0:
                        preds=[u for u in G[w] if d[u]+1==d[w]]
                        assert len(preds)==1
                        w=preds[0]
                    counts['unique-predecessor chains']+=1
        if max(dict(G.degree()).values())>3: continue
        counts['cap-three simple supports']+=1
        vr=[distance_cells(G,(r,))[1] for r in G]
        er=[distance_cells(G,e)[1] for e in G.edges()]
        for weights in valid_mult_weights(G):
            counts['cap-three multiplicity assignments']+=1
            deg={v:sum(weights[frozenset((u,v))] for u in G[v]) for v in G}
            if all(root_has_pure_cycle(G, weights, c, deg) for c in vr):
                counts['all vertex-root necessary survivors']+=1
                vertex_survivors.append((G,weights))
                assert G.number_of_nodes()==4 and G.number_of_edges()==6 and set(weights.values())=={1}
                assert not all(root_has_pure_cycle(G, weights, c, deg) for c in er)
    assert len(vertex_survivors)==1
    for k,v in counts.items(): print(k,v)
    print('PASS: vertex and edge roots exclude every tested cap-three projection')

if __name__=='__main__': main()
