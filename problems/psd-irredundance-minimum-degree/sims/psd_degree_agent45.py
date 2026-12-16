#!/usr/bin/env python3
"""Independent exact regression for PSD boundary/extension lemmas.
Requires Python 3.10+ and networkx. All atlas graphs; deterministic random tests.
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


def replay(g, counts, all_sets=True):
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

    def fort(f):
        return f and all((a[v] & c).bit_count() != 1 for c in comps(f) for v in bits(full ^ f))

    forts = [f for f in range(1, full + 1) if fort(f)] if all_sets else []
    if all_sets:
        sets = range(full + 1)
    else:
        sets = [sum(1 << v for v in s) for k in range(min(n, 5)+1)
                for s in itertools.combinations(range(n), k)]

    for s in sets:
        k = s.bit_count()
        B = closure(s)
        if all_sets:
            private = 0
            for f in forts:
                q = f & s
                if q and not (q & (q - 1)):
                    private |= q
            assert ir(s) == (private == s)
            counts['literal_private_fort_checks'] += 1
        counts['sets'] += 1
        for C in comps(full ^ B):
            nbr = 0
            for v in bits(C):
                nbr |= a[v]
            bd = nbr & B
            assert bd.bit_count() <= k
            H = {v: a[v] & C for v in bits(bd)}
            assert all(x.bit_count() >= 2 for x in H.values())
            counts['boundary_checks'] += 1
            if not ir(s):
                continue
            for x in bits(C):
                X = 1 << x
                R = C ^ X
                if (len(comps(R)) == 1 and (a[x] & R).bit_count() >= 2
                    and all((q & R).bit_count() >= 2 for q in H.values())):
                    assert ir(s | X)
                    for u in bits(s):
                        T = s ^ (1 << u)
                        assert closure(T | X) & (full ^ C) == closure(T)
                    counts['singleton_shields'] += 1
            low = [q for q in H.values() if q.bit_count() == 2]
            for U in low:
                if sum(bool(q & U) for q in low) != 1:
                    continue
                R = C ^ U
                if (len(comps(R)) != 1 or any((a[u] & R).bit_count() < 2 for u in bits(U))
                    or any((q & R).bit_count() < 2 for q in H.values() if q != U)):
                    continue
                for u in bits(U):
                    X = 1 << u
                    assert ir(s | X)
                    for v in bits(s):
                        T = s ^ (1 << v)
                        assert closure(T | X) & (full ^ C) == closure(T)
                    counts['pair_shields'] += 1
        if ir(s) and all(not ir(s | (1 << v)) for v in bits(full ^ s)):
            assert 3 * k >= 2 * delta
            counts['maximal_ir'] += 1
    counts['graphs'] += 1


def main():
    c = Counter()
    for g in nx.graph_atlas_g():
        replay(g, c)
    print('atlas', dict(c), flush=True)
    rng = random.Random(451222)
    c = Counter()
    for i in range(120):
        if i % 3 == 0:
            n = rng.randrange(8, 15)
            d = rng.randrange(2, min(6, n))
            n += n * d % 2
            g = nx.random_regular_graph(d, n, seed=rng.randrange(1 << 32))
        elif i % 3 == 1:
            k = rng.randrange(2, 5)
            g = nx.empty_graph(k)
            for _ in range(2):
                m = rng.randrange(3, 6)
                start = len(g)
                g.add_nodes_from(range(start, start + m))
                g.add_edges_from(itertools.combinations(range(start, start + m), 2))
                for b in range(k):
                    for v in rng.sample(range(start, start + m), rng.randrange(2, m + 1)):
                        g.add_edge(b, v)
        else:
            g = nx.gnp_random_graph(rng.randrange(8, 15), rng.uniform(.25, .75), seed=rng.randrange(1 << 32))
        replay(g, c, all_sets=False)
    print('random', dict(c), flush=True)
    print('PASS')

if __name__ == '__main__':
    main()
