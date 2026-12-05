#!/usr/bin/env python3
"""Diagnostic for the robust-backbone BFS amplification (no proof depends on this).

Complete cell graphs of order <=35 satisfy the required large-set property and
maximum degree <=34. Tests exercise actual graph assembly and abstract cell
robustness; they do not certify every large probabilistic cell graph.
Requires Python 3 and NetworkX.
"""
from itertools import combinations
import math
import random
import networkx as nx


def make_core(s):
    n = 2 * max(2, s)
    H = nx.cycle_graph(n)
    side = {v: v % 2 for v in H}
    labels = {v: min(s, v, n-v) for v in H}
    return H, side, labels


def amplify(H, side, labels, X, s, raise_side=0):
    assert s >= 1 and max(labels.values()) <= s
    G = nx.Graph()
    lab, typ, owner = {}, {}, {}
    next_id = 0

    def vertex(t, l, cell_or_edge):
        nonlocal next_id
        v = next_id
        next_id += 1
        G.add_node(v)
        typ[v], lab[v], owner[v] = t, l, cell_or_edge
        return v

    def path(u, v, length, labs, origin):
        assert len(labs) == length + 1 and labs[0] == lab[u] and labs[-1] == lab[v]
        assert typ[v] == (typ[u] ^ (length % 2))
        q = [u] + [vertex(typ[u] ^ (j % 2), labs[j], origin) for j in range(1, length)] + [v]
        G.add_edges_from(zip(q,q[1:]))
        return q

    peak = list(range(s+1)) + list(range(s-1,-1,-1))
    socket = {}
    for x in X:
        nbr = sorted(X[x])
        assert nbr
        q = [vertex(raise_side, 0, (x,)) for y in nbr]
        for y, v in zip(nbr,q):
            socket[x,y] = v
        for u,v in zip(q,q[1:]):
            path(u,v,2*s,peak,(x,))
    modules = []
    ports = [v for v in H if side[v] == raise_side]
    h = math.ceil(math.log2(len(ports)))
    assert h >= 1
    for x,y in X.edges:
        origin = tuple(sorted((x,y)))
        anchor = vertex(raise_side,0,origin)
        path(socket[x,y],anchor,2*s,peak,origin)
        path(anchor,socket[y,x],2*s,peak,origin)
        start = next_id
        root = vertex(raise_side,0,origin)
        path(anchor,root,2,[0,0,0],origin)
        copy = {v: vertex(side[v],labels[v],origin) for v in H}
        G.add_edges_from((copy[u],copy[v]) for u,v in H.edges)
        # Equal-depth pruned binary tree; only chosen depth-h leaves exist.
        prefix = {():root}
        for i,v in enumerate(ports):
            bits = tuple(map(int, format(i,f'0{h}b')))
            for k in range(1,h):
                b = bits[:k]
                if b not in prefix:
                    prefix[b] = vertex(raise_side,0,origin)
                    path(prefix[b[:-1]],prefix[b],2,[0,0,0],origin)
            d = labels[v]
            lp = list(range(s+1)) + [max(d,s-j) for j in range(1,s+1)]
            path(prefix[bits[:-1]],copy[v],2*s,lp,origin)
        modules.append((origin,anchor,root,copy,set(range(start,next_id))))
    return G,typ,lab,owner,modules,socket


def test(r,s,side_to_raise):
    # Complete graph is a valid cell graph for the test sizes, with exact
    # large-set property and degree at most 34; no random existence claim used.
    X = nx.complete_graph(8*(r+1))
    assert max(dict(X.degree()).values()) <= 34
    H,side,labels = make_core(s)
    G,typ,lab,owner,modules,socket = amplify(H,side,labels,X,s,side_to_raise)
    assert nx.is_connected(G)
    assert max(nx.core_number(G).values()) == 2
    for u,v in G.edges:
        assert typ[u] != typ[v] and abs(lab[u]-lab[v])<=1
    caps = {side_to_raise:3, 1-side_to_raise:2}
    assert all(G.degree(v) <= caps[typ[v]] for v in G)
    windows=0
    for m in range(1,s+1):
        for j in range(s+1):
            W=G.subgraph([v for v in G if j<=lab[v]<j+m])
            assert nx.is_forest(W)
            windows += 1
    # Exhaustive abstract cell robustness for D affecting at most 2r cells.
    # K_N permits an algebraic count instead of materializing all C(N,2r) cases.
    abstract = sum(math.comb(len(X),i) for i in range(2*r+1))
    assert len(X)-2*r > len(X)/2 and len(X)-2*r>=3
    # Exact exterior captures under actual vertex deletion samples. Track the
    # giant cell component and verify it nests through a one-vertex deletion.
    rng=random.Random(131326+100*r+s+side_to_raise)
    nodes=list(G)
    capture_count=0
    for trial in range(30):
        D=set(rng.sample(nodes,rng.randrange(r+1)))
        bad={x for v in D for x in owner[v]}
        good=set(X)-bad
        assert len(good)>len(X)/2
        clean=[M for M in modules if set(M[0])<=good]
        assert len(clean)>=2
        C=nx.node_connected_component(nx.subgraph_view(G,filter_node=lambda v:v not in D),
                                      next(v for (x,y),v in socket.items() if x in good))
        W=G.subgraph(C)
        for origin,anchor,root,copy,body in rng.sample(clean,2):
            assert not (D & body) and body<=C and anchor in C
            # root outside target module, possibly in another clean core
            x=rng.choice(sorted(C-body))
            dist=nx.single_source_shortest_path_length(W,x)
            low=min(dist[v] for v in copy.values())
            assert all(dist[copy[v]]==low+(side[v]!=side_to_raise) for v in H)
            for ell in (2,3,5):
                Z=W.subgraph([v for v,d in dist.items() if low<=d<low+ell])
                assert nx.node_connected_component(Z,next(iter(copy.values())))==set(copy.values())
                capture_count+=1
        if len(D)<r:
            v=rng.choice(sorted(C))
            bad2=bad|set(owner[v]); good2=set(X)-bad2
            assert good2<=good and len(good2)>len(X)/2
            C2=nx.node_connected_component(nx.subgraph_view(G,filter_node=lambda w:w not in D|{v}),
                                            next(w for (x,y),w in socket.items() if x in good2))
            assert C2<=C-{v}
    print(f'r={r} s={s} side={side_to_raise}: n={len(G)} modules={len(modules)} '
          f'forest_windows={windows} abstract_cell_deletions={abstract} captures={capture_count} PASS')

if __name__=='__main__':
    test(2,2,0)
    test(2,3,1)
    test(3,2,1)
