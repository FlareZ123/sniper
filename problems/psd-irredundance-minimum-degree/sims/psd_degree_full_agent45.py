#!/usr/bin/env python3
"""Exact regression for the PSD minimum-degree theorem; Python >=3.10, networkx.
The analytic proof does not depend on these finite tests.
"""
import itertools
import random
from collections import Counter
from functools import lru_cache
import networkx as nx


def bits(s):
    while s:
        v = s & -s
        yield v.bit_length() - 1
        s ^= v


def replay(g, counts, seeds=None):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    if n == 0:
        return
    full = (1 << n) - 1
    a = [sum(1 << v for v in g[u]) for u in range(n)]
    delta = min(x.bit_count() for x in a)

    @lru_cache(None)
    def comps(w):
        ret = []
        while w:
            f = c = w & -w
            w ^= f
            while f:
                x = f & -f
                f ^= x
                nxt = a[x.bit_length() - 1] & w
                f |= nxt
                c |= nxt
                w ^= nxt
            ret.append(c)
        return tuple(ret)

    @lru_cache(None)
    def closure(s):
        b = s
        while True:
            f = 0
            for c in comps(full ^ b):
                for v in bits(b):
                    y = a[v] & c
                    if y and not (y & (y - 1)):
                        f |= y
            if not f:
                return b
            b |= f

    @lru_cache(None)
    def ir(s):
        return all(not (closure(s ^ (1 << u)) & (1 << u)) for u in bits(s))

    def neighbor(C):
        nbr = 0
        for v in bits(C):
            nbr |= a[v]
        return nbr & (full ^ C)

    def shield(C, H):
        low = [q for q in H if q.bit_count() == 2]
        covered = 0
        for q in low:
            covered |= q
        for x in bits(C):
            X = 1 << x
            R = C ^ X
            if (len(comps(R)) == 1 and (a[x] & R).bit_count() >= 2
                    and not (covered & X)):
                return X, X
        # When delta-r >= 2 and no singleton works, C has no cut vertex.
        assert all(len(comps(C ^ (1 << x))) == 1 for x in bits(C))
        assert covered == C
        todo = C
        while todo:
            U = todo & -todo
            while True:
                old = U
                for q in low:
                    if q & U:
                        U |= q
                if U == old:
                    break
            todo ^= U
            rows = [q for q in low if q & U]
            if len(rows) != U.bit_count() - 1:
                continue
            R = C ^ U
            if any((q & R).bit_count() < 2 for q in H if q.bit_count() > 2):
                continue
            assert R and len(comps(R)) == 1
            if any((a[x] & R).bit_count() < 2 for x in bits(U)):
                continue
            return U, U & -U
        raise AssertionError(('local extension failed', n, delta, C, H))

    if seeds is None:
        seeds = range(full + 1)
    for s in seeds:
        if not ir(s):
            continue
        counts['ir_sets'] += 1
        B = closure(s)
        k = s.bit_count()
        cc = comps(full ^ B)
        r = [neighbor(C).bit_count() for C in cc]
        assert all(z <= k for z in r)
        for C, z in zip(cc, r):
            if delta < z + 2:
                continue
            H = [a[v] & C for v in bits(neighbor(C))]
            assert all(q.bit_count() >= 2 for q in H)
            U, X = shield(C, H)
            assert ir(s | X)
            T = s
            while True:
                assert closure(T | X) & (full ^ C) == closure(T)
                counts['shield_outside_closure_checks'] += 1
                if not T:
                    break
                T = (T - 1) & s
            counts['singleton_shields' if U == X else 'tree_shields'] += 1
            counts['max_packet_size'] = max(counts['max_packet_size'], U.bit_count())
        if delta > k:
            assert cc
            if all(z == k for z in r):
                for C in cc:
                    for x in bits(C):
                        X = 1 << x
                        if len(comps(C ^ X)) != 1:
                            continue
                        counts['saturated_noncuts'] += 1
                        if B != s:
                            counts['saturated_with_forces'] += 1
                        assert ir(s | X)
                        for u in bits(s):
                            T = (s ^ (1 << u)) | X
                            assert len(comps(full ^ T)) == 1
                            assert closure(T) == T
                            counts['replacement_connectivity_checks'] += 1
        if all(not ir(s | (1 << x)) for x in bits(full ^ s)):
            assert k >= delta
            counts['maximal_ir'] += 1
    counts['graphs'] += 1


def branched_forcing(k, rng):
    """One unique-neighbor root per initial component; other roots
    attach to all vertices. A branching vertex leads to paths and
    residual cliques of size >=2. Terminal boundaries are saturated.
    """
    g = nx.empty_graph(k)
    for root in range(k):
        others = [v for v in range(k) if v != root]
        y = len(g)
        g.add_edges_from((y, v) for v in range(k))
        for _ in range(rng.randrange(2, 4)):
            p = y
            for _ in range(rng.randrange(0, 4)):
                z = len(g)
                g.add_edge(p, z)
                g.add_edges_from((z, v) for v in others)
                p = z
            Q = list(range(len(g), len(g) + rng.randrange(2, 6)))
            g.add_edges_from(itertools.combinations(Q, 2))
            g.add_edges_from((p, z) for z in Q)
            g.add_edges_from((v, z) for v in others for z in Q)
    return g


def packet_graph(sizes, spoiled):
    """Dense residual clique with a prescribed low-row forest of paths.
    If spoiled is True, exactly two of three paths are spoiled by high
    rows; each high row also covers one leaf of the unspoiled path.
    A second residual clique makes every boundary vertex sufficiently dense.
    """
    m = sum(sizes)
    groups = []
    rows = []
    p = 0
    for u in sizes:
        Q = list(range(p, p + u))
        p += u
        groups.append(Q)
        rows.extend([Q[i:i+2] for i in range(u-1)])
    if spoiled:
        assert len(groups) == 3
        rows.extend([groups[0] + [groups[2][0]], groups[1] + [groups[2][-1]]])
    k = len(rows)
    g = nx.empty_graph(k)
    Q = list(range(k, k+m))
    g.add_edges_from(itertools.combinations(Q, 2))
    for i, row in enumerate(rows):
        g.add_edges_from((i, k+v) for v in row)
    R = list(range(k+m, k+2*m+2))
    g.add_edges_from(itertools.combinations(R, 2))
    g.add_edges_from((i, v) for i in range(k) for v in R)
    return g, (1 << k) - 1


def main():
    c = Counter()
    for g in nx.graph_atlas_g():
        replay(g, c)
    print('atlas', dict(c), flush=True)
    rng = random.Random(451223)
    c = Counter()
    for i in range(120):
        n = rng.randrange(8, 15)
        if i % 2:
            d = rng.randrange(2, min(7, n))
            n += n * d % 2
            g = nx.random_regular_graph(d, n, seed=rng.randrange(1 << 32))
        else:
            g = nx.gnp_random_graph(n, rng.uniform(.25, .75), seed=rng.randrange(1 << 32))
        n = len(g)
        seeds = set()
        for _ in range(120):
            S = rng.sample(range(n), rng.randrange(min(n, 5)+1))
            seeds.add(sum(1 << v for v in S))
        replay(g, c, sorted(seeds))
    print('random', dict(c), flush=True)
    c = Counter()
    for k in range(2, 8):
        for _ in range(12):
            g = branched_forcing(k, rng)
            replay(g, c, [((1 << k) - 1)])
    print('branched', dict(c), flush=True)
    c = Counter()
    for sizes, spoiled in [((2,2), False), ((3,3), False),
                            ((4,4), False), ((5,5), False),
                            ((3,3,3), True), ((3,4,4), True),
                            ((4,4,4), True)]:
        g, S = packet_graph(sizes, spoiled)
        replay(g, c, [S])
    print('packets', dict(c), flush=True)
    assert c['tree_shields'] == 7
    print('PASS')


if __name__ == '__main__':
    main()
