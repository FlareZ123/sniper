#!/usr/bin/env python3
"""Independent exact diagnostics for the radius--periphery bound. Requires networkx."""
from collections import Counter
from itertools import combinations
import networkx as nx


def parameters(G):
    ds = dict(nx.all_pairs_shortest_path_length(G))
    ecc = {v: max(ds[v].values()) for v in G}
    r, diam = min(ecc.values()), max(ecc.values())
    B = [v for v in G if ecc[v] == diam]
    e = max(min(ds[v][b] for b in B) for v in G)
    return r, diam, e


def terminal_path_maxima(G):
    # Held--Karp over all subsets at once. dp[mask,last] is the minimum
    # metric Hamilton path length on mask, with last endpoint fixed.
    v = list(G)
    n = len(v)
    ds = dict(nx.all_pairs_shortest_path_length(G))
    dist = [[ds[x][y] for y in v] for x in v]
    dp = [[10**9]*n for _ in range(1 << n)]
    maxima = [0]*(n+1)
    for mask in range(1, 1 << n):
        if mask.bit_count() == 1:
            dp[mask][mask.bit_length()-1] = 0
        else:
            for i in range(n):
                if mask >> i & 1:
                    rest = mask ^ (1 << i)
                    dp[mask][i] = min(dp[rest][j]+dist[j][i] for j in range(n) if rest >> j & 1)
        t = mask.bit_count()
        maxima[t] = max(maxima[t], min(dp[mask]))
    return maxima


def tree_gamma(T):
    # table[p,a] = minimum total dominating cost in subtree, parent bit p,
    # root bit a; every vertex in subtree must have a selected neighbor.
    inf = 10**9
    def rec(v, parent):
        children = [rec(u, v) for u in T[v] if u != parent]
        table = {}
        for p in (0, 1):
            for a in (0, 1):
                choices = [(d[a, 0], d[a, 1]) for d in children]
                base = sum(min(x, y) for x, y in choices)
                if p:
                    table[p, a] = base + a
                elif not choices:
                    table[p, a] = inf
                else:
                    table[p, a] = base + min(y-min(x,y) for x,y in choices) + a
        return table
    t = rec(next(iter(T)), None)
    return min(t[0, 0], t[0, 1])


def spider(lengths):
    T = nx.Graph()
    T.add_node(0)
    arms = []
    for length in lengths:
        arm = list(range(len(T), len(T)+length))
        nx.add_path(T, [0]+arm)
        arms.append(arm)
    return T, arms


def main():
    atlas = total = conn = 0
    equal = Counter()
    metric_eq = 0
    terminal_tests = 0
    for G in nx.graph_atlas_g():
        if len(G) < 2 or not nx.is_connected(G):
            continue
        atlas += 1
        r, diam, e = parameters(G)
        z = len(G)
        maxima = terminal_path_maxima(G)
        for h in range(1, len(G)+1):
            for S in combinations(G, h):
                S = set(S)
                if all(v in S or any(u in S for u in G[v]) for v in G) and nx.is_connected(G.subgraph(S)):
                    conn += 1
                    assert r+e <= h+2, (G.edges(), S, r, e)
                    metric_eq += (r+e == h+2)
                    for t in range(2, len(G)+1):
                        assert r+maxima[t]//2 <= h+t-1
                        terminal_tests += 1
                if all(any(u in S for u in G[v]) for v in G):
                    total += 1
                    c = nx.number_connected_components(G.subgraph(S))
                    assert r+e <= h+2*c <= 2*h, (G.edges(), S, r, e)
                    z = min(z, h)
        assert 2*z >= r+e
        if 2*z == r+e:
            equal[r,e,z,nx.is_bipartite(G)] += 1
        if nx.is_tree(G):
            assert tree_gamma(G) == z
    print('atlas', atlas, 'connected-dominating subsets', conn, 'total-dominating subsets', total,
          'metric equalities', metric_eq, 'terminal-max tests', terminal_tests, 'original equalities', sum(equal.values()), dict(equal))
    trees = sharp = 0
    for n in range(2, 15):
        for T in nx.nonisomorphic_trees(n):
            trees += 1
            r, diam, e = parameters(T)
            z = tree_gamma(T)
            assert 2*z >= r+e
            sharp += (2*z == r+e)
    print('trees', trees, 'equality', sharp)
    fam = 0
    for a in range(1, 21):
        for b in range(a):
            T, (A, B, C) = spider([4*a+1, 4*a+1, 4*b+2])
            S = {0, C[0]}
            for arm in (A, B):
                for j in range(a):
                    S.update(arm[4*j+2:4*j+4])
            for j in range(b):
                S.update(C[4*j+3:4*j+5])
            k = 4*a+2*b+2
            assert len(S) == k and all(any(u in S for u in T[v]) for v in T)
            r, diam, e = parameters(T)
            assert (r, e) == (4*a+1, 4*a+4*b+3)
            assert r+e == 2*k and tree_gamma(T) == k
            fam += 1
    print('sharp spider family', fam, 'PASS')


if __name__ == '__main__':
    main()
