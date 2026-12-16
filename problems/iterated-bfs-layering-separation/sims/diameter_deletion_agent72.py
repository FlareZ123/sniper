#!/usr/bin/env python3
"""Independent diagnostic for sharp two-connected deletion-depth diameter bounds."""
from functools import lru_cache
import networkx as nx

def ranks(G):
    n = len(G)
    G = nx.convert_node_labels_to_integers(G)
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    def bits(s):
        while s:
            b = s & -s
            yield b.bit_length()-1
            s ^= b
    @lru_cache(None)
    def solve(s):
        if not s:
            return 0, 0
        seen = s & -s
        todo = seen
        while todo:
            b = todo & -todo
            todo ^= b
            add = adj[b.bit_length()-1] & s & ~seen
            seen |= add
            todo |= add
        if seen != s:
            a, b = solve(seen), solve(s ^ seen)
            return max(a[0], b[0]), max(a[1], b[1])
        if all((adj[v] & s).bit_count() == s.bit_count()-1 for v in bits(s)):
            return s.bit_count(), 0
        ch = [solve(s ^ (1 << v)) for v in bits(s)]
        return 1+min(x[0] for x in ch), 1+min(x[1] for x in ch)
    return solve((1 << n)-1)

def sharp_star(h):
    L = 3 * 2**h
    j = 1 if h == 0 else L//2 - 2
    G = nx.Graph()
    v, w = ('v',), ('w',)
    for i, a in enumerate((j, L-1-j)):
        path = [v] + [(i, k) for k in range(1, L)] + [w]
        nx.add_path(G, path)
        x = ('extra', i)
        G.add_edges_from(((x, path[a]), (x, path[a+1])))
        assert 1 <= a < L-1 and a % 3 == 1
    assert nx.is_biconnected(G)
    assert nx.shortest_path_length(G, ('extra',0), ('extra',1)) == L+1
    assert nx.diameter(G) == L+1
    H = G.copy()
    H.remove_nodes_from((v,w))
    for q in reversed(range(h)):
        removals = [(i,k) for i in range(2) for k in range(3*2**q,L,3*2**(q+1))]
        for C in nx.connected_components(H):
            assert len(set(removals) & C) <= 1
        H.remove_nodes_from(removals)
    assert all(H.subgraph(C).number_of_edges() == len(C)*(len(C)-1)//2 for C in nx.connected_components(H))
    if len(G) <= 16:
        assert ranks(G)[1] == h+2
    return len(G), L+1

def main():
    counts = [0,0,0]
    for G in nx.graph_atlas_g():
        if len(G) < 3 or not nx.is_biconnected(G):
            continue
        D,S = ranks(G)
        diam = nx.diameter(G)
        assert diam <= 2**(D-2)
        assert diam <= (1 if S == 0 else 2 if S == 1 else 3*2**(S-2)+1)
        counts[0] += 1
        k = nx.node_connectivity(G)
        for c in range(2,k+1):
            assert diam <= 2**(D-c)
            assert diam <= (3*2**(S-c)+1 if S >= c else 3)
            counts[1] += 1
    for h in range(7):
        n, d = sharp_star(h)
        print(f'star h={h} n={n} diameter={d}')
        counts[2] += 1
    for r in range(3,10):
        G = nx.cycle_graph(2**(r-1))
        assert nx.diameter(G) == 2**(r-2)
    print(f'PASS {counts[0]} biconnected atlas graphs, {counts[1]} connectivity bounds, {counts[2]} sharp starred constructions, 7 ordinary cycles')

if __name__ == '__main__':
    main()
