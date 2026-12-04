"""Independent finite diagnostics for cubic three-pole structure and threshold 6.
Python 3 + networkx. Deterministic seed; direct all-cut/component CSP on small examples.
"""
from itertools import combinations
from random import Random
import networkx as nx

rng = Random(240154)


def pole(G, v):
    B = G.copy()
    P = sorted(B[v])
    B.remove_node(v)
    return B, P


def join(B, P, A, R):
    G = nx.disjoint_union(B, A)
    b = dict(zip(B, range(len(B))))
    a = dict(zip(A, range(len(B), len(G))))
    G.add_edges_from((b[p], a[r]) for p, r in zip(P, R))
    return G, set(b.values()), [b[p] for p in P]


def newpole(lengths, sizes, triangle=False):
    """An explicit cactus-of-small-classes construction, using virtual edges.
    For a triangle center, use three class torsos, each with two virtual edges.
    Otherwise use a single center torso with three virtual edges.
    """
    G = nx.Graph()
    nxt = 0

    def torso(size, d):
        nonlocal nxt
        X = list(range(nxt, nxt + size))
        nxt += size
        G.add_nodes_from(X)
        edges = [tuple(X)] * 3 if size == 2 else list(combinations(X, 2))
        rng.shuffle(edges)
        G.add_edges_from(edges[d:])
        return edges[:d]

    def link(e, f):
        f = list(f)
        rng.shuffle(f)
        G.add_edges_from(zip(e, f))

    if triangle:
        C = [torso(sizes.pop(), 2) for _ in range(3)]
        for i in range(3):
            G.add_edge(C[i][0][1], C[(i + 1) % 3][0][0])
        ends = [c[1] for c in C]
    else:
        ends = torso(sizes.pop(), 3)
    P = []
    for e, n in zip(ends, lengths):
        for _ in range(n):
            f, g = torso(sizes.pop(), 2)
            link(e, f)
            e = g
        p = nxt
        nxt += 1
        P.append(p)
        G.add_edges_from((p, x) for x in e)
    return G, P


def classify(G, B, P):
    W = G.subgraph(B).copy()
    assert nx.edge_connectivity(G) >= 3
    assert nx.edge_connectivity(W) == 2
    # Independent exhaustive enumeration of all cut-two deletions.
    V = sorted(W)
    codes = {v: 0 for v in V}
    i = 0
    for e, f in combinations(list(W.edges()), 2):
        W.remove_edges_from([e, f])
        C = list(nx.connected_components(W))
        W.add_edges_from([e, f])
        if len(C) > 1:
            assert len(C) == 2 and all(set(P) & c for c in C)
            for v in C[0]:
                codes[v] |= 1 << i
            i += 1
    groups = {}
    for v in V:
        groups.setdefault(codes[v], set()).add(v)
    classes = list(groups.values())
    color = {v: i for i, X in enumerate(classes) for v in X}
    assert all(len(classes[color[p]]) == 1 for p in P)
    Q = nx.MultiGraph()
    Q.add_nodes_from(range(len(classes)))
    Q.add_edges_from((color[u], color[v]) for u, v in W.edges() if color[u] != color[v])
    S = nx.Graph(Q)
    T = nx.Graph()
    T.add_nodes_from(range(len(classes)))
    for j, C in enumerate(nx.biconnected_components(S), len(classes)):
        C = set(C)
        assert len(C) in (2, 3)
        assert Q.subgraph(C).number_of_edges() == len(C)
        T.add_edges_from((j, c) for c in C)
    assert nx.is_tree(T)
    assert {v for v in T if T.degree(v) == 1} == {color[p] for p in P}
    assert max(dict(T.degree()).values()) <= 3
    robust = max(map(len, classes)) >= 5
    if not robust:
        for j, X in enumerate(classes):
            if X & set(P):
                continue
            assert len(X) in (2, 4)
            H = nx.MultiGraph(W.subgraph(X))
            for C in nx.connected_components(S.subgraph(set(S) - {j})):
                ports = [u for u in X for v in W[u] if color[v] in C]
                assert len(ports) == 2 and ports[0] != ports[1]
                H.add_edge(*ports)
            assert all(d == 3 for _, d in H.degree())
            if len(X) == 4:
                assert set(map(frozenset, H.edges())) == set(map(frozenset, combinations(X, 2)))
    return robust, len(classes), i


def exact_directed(G, B, k):
    """Independent exact CSP using every cut and every (k-1)-deletion."""
    n = len(G)
    full = (1 << n) - 1
    nbr = [sum(1 << v for v in G[u]) for u in range(n)]
    bm = sum(1 << v for v in B)
    cheap = []
    for m in range(1, 1 << (n - 1)):
        if sum((nbr[u] & (full ^ m)).bit_count() for u in range(n) if m >> u & 1) < k:
            cheap.append(m)
    sigs = {}

    def sig(c):
        if c not in sigs:
            L = R = 0
            for i, m in enumerate(cheap):
                if c & m == c:
                    L |= 1 << i
                if c & m == 0:
                    R |= 1 << i
            sigs[c] = (L, R)
        return sigs[c]

    domains = set()
    for D in combinations(range(n), k - 1):
        rem = full ^ sum(1 << v for v in D)
        out = set()
        while rem:
            C = 0
            front = rem & -rem
            while front:
                b = front & -front
                front ^= b
                if C & b:
                    continue
                C |= b
                front |= nbr[b.bit_length() - 1] & rem & ~C
            rem ^= C
            if C & bm:
                out.add(sig(C))
        if not out:
            return False
        domains.add(tuple(sorted(out)))
    domains = sorted(domains, key=len)
    seen = set()

    def dfs(L, R):
        if (L, R) in seen:
            return False
        while True:
            change = False
            best = None
            for dom in domains:
                opts = [(a, b) for a, b in dom if not (a & R or b & L)]
                if not opts:
                    return False
                if any(a & ~L == b & ~R == 0 for a, b in opts):
                    continue
                if len(opts) == 1:
                    a, b = opts[0]
                    L |= a
                    R |= b
                    change = True
                    break
                if best is None or len(opts) < len(best):
                    best = opts
            if not change:
                break
        if best is None:
            return True
        seen.add((L, R))
        return any(dfs(L | a, R | b) for a, b in best)
    return dfs(0, 0)


def main():
    counts = [0, 0, 0, 0, 0]
    A = nx.empty_graph(1)
    for triangle in (False, True):
        for lengths in [(0, 0, 0), (1, 0, 0), (2, 1, 0), (3, 4, 5)]:
            for j in range(12):
                sizes = [rng.choice([2, 4]) for _ in range(sum(lengths) + (3 if triangle else 1))]
                B, P = newpole(lengths, sizes, triangle)
                G, X, P = join(B, P, A, [0] * 3)
                robust, n, cuts = classify(G, X, P)
                assert not robust
                counts[0] += 1
                counts[1] += n
                counts[2] += cuts
                if len(G) <= 14:
                    assert not exact_directed(G, X, 6)
                    counts[3] += 1
    # A nontrivial exterior, so crossing eggs can genuinely run outside the pole.
    A, R = pole(nx.complete_graph(4), 0)
    for _ in range(16):
        B, P = newpole((1, 0, 0), [2, rng.choice([2, 4])])
        G, X, P = join(B, P, A, R)
        assert not classify(G, X, P)[0]
        assert not exact_directed(G, X, 6)
        counts[3] += 1
    for n in (6, 8, 10, 12, 14, 16, 20):
        for j in range(12):
            G = nx.random_regular_graph(3, n, seed=rng.randrange(10**9))
            if nx.edge_connectivity(G) != 3:
                continue
            B, P = pole(G, 0)
            G, X, P = join(B, P, nx.empty_graph(1), [0] * 3)
            robust, _, _ = classify(G, X, P)
            if not robust and n <= 14:
                assert not exact_directed(G, X, 6)
                counts[3] += 1
            counts[4] += 1
    H, P = pole(nx.petersen_graph(), 0)
    G, X, P = join(H, P, nx.empty_graph(1), [0] * 3)
    assert classify(G, X, P)[0]
    assert not exact_directed(G, X, 6)
    print('PASS: generated nonrobust poles, quotient classes, cut-two pairs, direct k=6 NO cases, random 3EC poles:', *counts)


if __name__ == '__main__':
    main()
