#!/usr/bin/env python3
"""Independent Q5.6 review and exact PSD staircase companion. Python 3.
NetworkX is needed only for --atlas (independent fort census).
"""
from itertools import combinations
from math import isqrt
import argparse


def adjacency(n, edges):
    a = [0] * n
    for u, v in edges:
        assert u != v
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def one(mask):
    return mask != 0 and not (mask & (mask - 1))


def comps(a, white):
    while white:
        frontier = white & -white
        c = frontier
        while frontier:
            neighborhood = 0
            for u in bits(frontier):
                neighborhood |= a[u]
            frontier = neighborhood & white & ~c
            c |= frontier
        yield c
        white ^= c


def trace(a, seeds, psd):
    white = ((1 << len(a)) - 1) ^ sum(1 << v for v in seeds)
    rounds = []
    while white:
        targets = 0
        if psd:
            blue = ((1 << len(a)) - 1) ^ white
            for c in comps(a, white):
                for v in bits(blue):
                    m = a[v] & c
                    if one(m):
                        targets |= m
        else:
            for neighbors in a:
                m = neighbors & white
                if one(m):
                    targets |= m
        if not targets:
            return None
        rounds.append(targets)
        white ^= targets
    return rounds


def staircase(k, lengths=None):
    assert k >= 2
    if lengths is None:
        lengths = list(range(2, k + 1))
    assert len(lengths) == k - 1
    assert all(2 <= l <= i + 1 for i, l in enumerate(lengths, 1))
    # S_1,...,S_k have zero-based indices 0,...,k-1; x is k.
    edges = list(combinations(range(k + 1), 2))
    slow = [0]
    expected = []
    n = k + 1
    for i, l in enumerate(lengths, 1):
        path = list(range(n, n + l))
        n += l
        labels = [i - 1] + list(range(l - 2)) + [i]
        edges.extend(zip(path, path[1:]))
        edges.extend(zip(labels, path))
        slow.append(path[0])
        expected.extend(1 << v for v in path[1:])
        expected.append(1 << i)
    expected.append(1 << k)
    return adjacency(n, edges), tuple(range(k)), slow, expected


def staircase_check():
    # Full size and every realizable truncated order, using independent rounds.
    count = 0
    for k in range(2, 14):
        maximum = sum(range(2, k + 1))
        minimum = 2 * (k - 1)
        for total in range(minimum, maximum + 1):
            lens = [2] * (k - 1)
            rem = total - minimum
            for i in range(k - 1):
                q = min(rem, i)
                lens[i] += q
                rem -= q
            assert rem == 0
            a, fast, slow, expected = staircase(k, lens)
            r1 = trace(a, fast, True)
            r2 = trace(a, slow, True)
            assert r1 is not None and len(r1) == 1
            assert r2 == expected and len(r2) == len(a) - k
            count += 1
    # Larger full staircase. No finite computation is used in the proof.
    for k in (20, 32):
        a, fast, slow, expected = staircase(k)
        assert len(trace(a, fast, True)) == 1
        assert trace(a, slow, True) == expected
        count += 1
    print('staircase schedules:', count, 'PASS')


def finite_review():
    a = adjacency(7, [(0, 1), (0, 4), (1, 2), (1, 4), (2, 5), (3, 6), (4, 5), (5, 6)])
    assert trace(a, [], False) is None
    times = [None if (r := trace(a, [v], False)) is None else len(r) for v in range(7)]
    assert times == [None, 2, 5, 4, 3, 3, None]
    for k in range(2, 10):
        for L in range(2, 16):
            e = []
            for i in range(k):
                e.extend(combinations(range(3 * i, 3 * i + 3), 2))
            n = 3 * k
            fast = [0, 3 * (k - 1) + 2]
            for i in range(k - 1):
                path = [3 * i + 2] + list(range(n, n + L - 1)) + [3 * (i + 1)]
                n += L - 1
                e.extend(zip(path, path[1:]))
                fast.append(path[L // 2])
            a = adjacency(n, e)
            slow = [0] + [3 * i + 1 for i in range(k)]
            assert len(trace(a, slow, True)) == n - k - 1
            assert len(trace(a, fast, True)) <= (L + 1) // 2 + 1
    print('skew singleton traces and 112 PSD triangle chains: PASS')


def atlas_review():
    import networkx as nx
    maxima = [[0] * 8 for _ in range(2)]
    masks = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if not n:
            continue
        a = adjacency(n, G.edges)
        full = (1 << n) - 1
        # Characterize feasibility by contained forts, not a forcing simulator.
        for psd in (False, True):
            forts = []
            for f in range(1, full + 1):
                if psd and len(list(comps(a, f))) != 1:
                    continue
                check = bits(full ^ f) if psd else range(n)
                if all(not one(a[v] & f) for v in check):
                    forts.append(f)
            feasible = [not any(w & f == f for f in forts) for w in range(full + 1)]
            maximum = max(w.bit_count() for w in range(full + 1) if feasible[w])
            d = min(w.bit_count() for w in range(full + 1) if feasible[w]
                    and not any(feasible[w | (1 << v)] for v in bits(full ^ w)))
            gap = maximum - d
            maxima[psd][n] = max(maxima[psd][n], gap)
            masks += full + 1
            if nx.is_connected(G) and n >= 2:
                comps_ = list(nx.connected_components(nx.complement(G)))
                if not psd:
                    criterion = sum(nx.is_isomorphic(nx.complement(G).subgraph(c), nx.complete_graph(len(c))) for c in comps_) >= 2
                    assert (d == 2) == criterion
                else:
                    complete = G.number_of_edges() == n * (n - 1) // 2
                    assert (d == 1) == complete
                    if not complete:
                        H = nx.complement(G)
                        criterion = False
                        for c in comps_:
                            B = H.subgraph(c)
                            if len(c) >= 2 and nx.is_bipartite(B):
                                x, y = nx.bipartite.sets(B)
                                criterion |= B.number_of_edges() == len(x) * len(y)
                        assert (d == 2) == criterion
    for n in range(1, 8):
        assert maxima[0][n] == max(0, n - (3 if n % 2 else 4))
        assert maxima[1][n] == max(0, n - 4)
    print('independent fort census:', masks, 'white masks; maxima', maxima, 'PASS')


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--atlas', action='store_true')
    args = p.parse_args()
    finite_review()
    staircase_check()
    if args.atlas:
        atlas_review()
