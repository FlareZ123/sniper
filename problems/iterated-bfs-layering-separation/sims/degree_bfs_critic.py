#!/usr/bin/env python3
"""Finite diagnostics for the sharp bipartite degree-cap theorem; not proof premises."""
from functools import lru_cache
import networkx as nx


def rank(G, ell, star):
    @lru_cache(None)
    def f(vertices):
        H = G.subgraph(vertices)
        n = len(H)
        if n == 0:
            return 0
        cc = list(nx.connected_components(H))
        if len(cc) > 1:
            return max(f(frozenset(C)) for C in cc)
        if H.number_of_edges() == n * (n - 1) // 2:
            return 0 if star else n
        ans = min(f(vertices - {v}) for v in vertices)
        for r in vertices:
            d = nx.single_source_shortest_path_length(H, r)
            if max(d.values()) >= ell:
                ans = min(ans, max(f(frozenset(v for v in vertices if j <= d[v] < j + ell))
                                   for j in range(max(d.values()) + 1)))
        return 1 + ans
    return f(frozenset(G))


def base(m, girth):
    s = max(2, m, (girth + 1) // 2)
    G = nx.cycle_graph(2 * s)
    for i in G:
        G.nodes[i].update(side=i % 2, label=min(i, 2 * s - i))
    return G


def amplify(H, side, r, m, girth):
    G = nx.Graph()
    def add(c, z):
        v = len(G)
        G.add_node(v, side=c, label=z)
        return v
    t = 2 ** r
    path = [add(side ^ (i % 2), 0) for i in range(2 * t - 1)]
    G.add_edges_from(zip(path, path[1:]))
    ports = [v for v in H if H.nodes[v]['side'] == side]
    h = (len(ports) - 1).bit_length()
    L = 2 * ((max(2, m + max(nx.get_node_attributes(H, 'label').values()),
                  (girth + 1) // 2) + 1) // 2)
    modules = []
    for anchor in path[::2]:
        start = len(G)
        copy = {v: add(H.nodes[v]['side'], H.nodes[v]['label'] + m) for v in H}
        G.add_edges_from((copy[u], copy[v]) for u, v in H.edges)
        root = add(side, 0)
        bridge = add(side ^ 1, 0)
        G.add_edges_from([(anchor, bridge), (bridge, root)])
        trie = {'': root}
        for i, v in enumerate(ports):
            bits = format(i, '0%db' % h)
            for k in range(1, h):
                pref = bits[:k]
                if pref not in trie:
                    middle, child = add(side ^ 1, 0), add(side, 0)
                    G.add_edges_from([(trie[pref[:-1]], middle), (middle, child)])
                    trie[pref] = child
            parent = trie[bits[:-1]]
            d = G.nodes[copy[v]]['label']
            for j in range(1, L):
                w = add(side ^ (j % 2), max(0, d - L + j))
                G.add_edge(parent, w)
                parent = w
            G.add_edge(parent, copy[v])
        modules.append((anchor, set(range(start, len(G))), set(copy.values()), {copy[v] for v in ports}))
    return G, modules


def check(G, a, b, m, girth, modules):
    assert nx.is_connected(G)
    assert all(G.nodes[u]['side'] != G.nodes[v]['side'] for u, v in G.edges)
    assert all(G.degree(v) <= (a,b)[G.nodes[v]['side']] for v in G)
    assert max(nx.core_number(G).values()) <= 2
    assert all(abs(G.nodes[u]['label']-G.nodes[v]['label']) <= 1 for u,v in G.edges)
    windows = 0
    for j in range(max(nx.get_node_attributes(G,'label').values())+1):
        W = [v for v in G if j <= G.nodes[v]['label'] < j+m]
        if W:
            assert len(W) < len(G) and nx.is_forest(G.subgraph(W))
            windows += 1
    if len(G) <= 500:
        assert nx.girth(G) >= girth
    captures = deletions = 0
    # All roots/deletions on small cases; deterministic evenly spaced sample on larger cases.
    roots = list(G)[::max(1,len(G)//100)] if len(G)>500 else list(G)
    for x in roots:
        d = nx.single_source_shortest_path_length(G,x)
        for anchor, body, core, ports in modules:
            if x in body:
                continue
            D = d[next(iter(ports))]
            assert D > 0 and all(d[v] == D for v in ports)
            assert all(d[v] == D+1 for v in core-ports)
            assert all(d[v] < D for v in body-core)
            W = [v for v in G if D <= d[v] < D+2]
            assert set(nx.node_connected_component(G.subgraph(W),next(iter(core)))) == core
            captures += 1
        if modules:
            H = G.subgraph(set(G)-{x})
            comps = {v:i for i,C in enumerate(nx.connected_components(H)) for v in C}
            count = {}
            for anchor, body, _, _ in modules:
                if x != anchor and x not in body:
                    count[comps[anchor]] = count.get(comps[anchor],0)+1
            assert max(count.values()) >= len(modules)//2
            deletions += 1
    return windows,captures,deletions


def main():
    atlas = 0
    for G in nx.graph_atlas_g():
        if len(G) < 3 or not nx.is_connected(G) or not nx.is_bipartite(G):
            continue
        c = nx.bipartite.color(G)
        a,b = (max(G.degree(v) for v in G if c[v]==i) for i in (0,1))
        s = 1 if min(a,b)==1 else a+b-2
        assert rank(G,2,True) <= s and rank(G,2,False) <= s+1
        atlas += 1
    print('atlas connected bipartite n<=7:',atlas)
    totals = [0,0,0]
    for m,girth,steps in [(2,4,[0]),(3,8,[1]),(2,6,[0,1]),(2,8,[0,0])]:
        G = base(m,girth)
        a=b=r=2
        for side in steps:
            G,modules = amplify(G,side,r,m,girth)
            if side==0: a+=1
            else: b+=1
            r+=1
            res=check(G,a,b,m,girth,modules)
            totals=[x+y for x,y in zip(totals,res)]
            print((a,b,m,girth),'n=',len(G),'diagnostic=',res)
    print('PASS windows, exterior captures, deletions:',totals)

if __name__ == '__main__':
    main()
