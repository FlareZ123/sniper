"""Exact finite checks of Agent 35's one-maximum-clique theorem.
Requires NetworkX >=3; no finite test is used by the proof.
"""
from functools import lru_cache
import itertools
import random
import networkx as nx


def data(G):
    n = len(G)
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    full = (1 << n) - 1

    @lru_cache(None)
    def edges(X):
        if not X:
            return 0
        z = X & -X
        u = z.bit_length() - 1
        return (adj[u] & (X ^ z)).bit_count() + edges(X ^ z)

    @lru_cache(None)
    def clique(X):
        if not X:
            return 0
        z = X & -X
        u = z.bit_length() - 1
        return max(clique(X ^ z), 1 + clique((X ^ z) & adj[u]))

    @lru_cache(None)
    def matching(X):
        if not X:
            return 0
        z = X & -X
        u = z.bit_length() - 1
        best = matching(X ^ z)
        candidates = adj[u] & (X ^ z)
        while candidates:
            w = candidates & -candidates
            candidates ^= w
            best = max(best, 1 + matching(X ^ z ^ w))
        return best

    @lru_cache(None)
    def mono(k, X):
        if not X or X.bit_count() <= k:
            return 0
        if k == 1:
            return edges(X)
        z = X & -X
        rest = X ^ z
        sub = rest
        best = edges(X)
        while True:
            Y = sub | z
            best = min(best, edges(Y) + mono(k - 1, X ^ Y))
            if best == 0 or sub == 0:
                return best
            sub = (sub - 1) & rest

    return full, edges, clique, matching, mono


def is_complete_bipartite(G):
    if G.number_of_edges() == 0:
        return True
    if not nx.is_connected(G) or not nx.is_bipartite(G):
        return False
    X, Y = nx.bipartite.sets(G)
    return G.number_of_edges() == len(X) * len(Y)


def check(G, stats):
    n = len(G)
    if not n:
        return
    full, edges, clique, matching, mono = data(G)
    r = clique(full)
    if r <= 2:
        m = matching(full)
        c = mono(2, full)
        assert edges(full) + c <= m * (n - m)
        equal = edges(full) + c == m * (n - m)
        expected = is_complete_bipartite(G) or (n == 5 and nx.is_isomorphic(G, nx.cycle_graph(5)))
        assert equal == expected, (G.edges(), equal, expected)
        stats[0] += 1
        stats[1] += int(equal)
    if r < 3:
        return
    for S in itertools.combinations(range(n), r):
        X = sum(1 << i for i in S)
        if edges(X) != r * (r - 1) // 2:
            continue
        R = full ^ X
        if clique(R) > 2:
            continue
        N = n - r
        m = matching(R)
        F = r * (r - 1) // 2 + (r - 1) * N + m * (N - m)
        c = mono(r, full)
        assert edges(full) + c <= F, (list(G.edges()), S, edges(full), c, F)
        stats[2] += 1
        D = r * (r - 1) // 2 + (r - 1) * N - edges(full) + edges(R)
        assert D >= 0
        stats[3] += int(D == 1)
        stats[4] += int(r == 3 and D == 2)


def random_case(rng):
    # Force a designated maximum clique and triangle-free residual; reject larger cliques.
    r = rng.randrange(3, 7)
    N = rng.randrange(0, 9)
    G = nx.complete_graph(r)
    G.add_nodes_from(range(r, r + N))
    pairs = list(itertools.combinations(range(r, r + N), 2))
    rng.shuffle(pairs)
    p = rng.random()
    for a, b in pairs:
        if rng.random() < p and not (set(G[a]) & set(G[b])):
            G.add_edge(a, b)
    lists = [set([rng.randrange(r)]) for _ in range(N)]
    for _ in range(rng.choice([0, 1, 2, rng.randrange(N * r + 1)])):
        if N:
            lists[rng.randrange(N)].add(rng.randrange(r))
    for j, L in enumerate(lists):
        for i in range(r):
            if i not in L:
                G.add_edge(i, r + j)
    if max(map(len, nx.find_cliques(G))) > r:
        return None
    return G


def main():
    stats = [0] * 5
    for G in nx.graph_atlas_g():
        check(G, stats)
    print('atlas:', stats, flush=True)
    rng = random.Random(3501)
    stats = [0] * 5
    accepted = 0
    for _ in range(5000):
        G = random_case(rng)
        if G is not None:
            check(G, stats)
            accepted += 1
    print('random accepted:', accepted, 'checks:', stats)


if __name__ == '__main__':
    main()
