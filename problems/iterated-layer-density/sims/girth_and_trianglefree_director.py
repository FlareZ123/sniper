#!/usr/bin/env python3
"""Finite diagnostics only; not a premise of the analytic theorems."""
from functools import lru_cache
from itertools import product
import networkx as nx


def bits(s):
    while s:
        a = s & -s
        yield a.bit_length() - 1
        s ^= a


def subsets(s):
    a = s
    while a:
        yield a
        a = (a - 1) & s


def exact_depth(g):
    n = len(g)
    adj = [sum(1 << v for v in g[u]) for u in range(n)]

    @lru_cache(None)
    def neighbors(s):
        u = 0
        for i in bits(s):
            u |= adj[i]
        return u

    @lru_cache(None)
    def f(s):
        if not s:
            return 0
        comp = s & -s
        while True:
            more = neighbors(comp) & s & ~comp
            if not more:
                break
            comp |= more
        if comp != s:
            return max(f(comp), f(s ^ comp))
        n = s.bit_count()
        if all((adj[i] & s).bit_count() == n - 1 for i in bits(s)):
            return n
        best = min(1 + f(s ^ (1 << i)) for i in bits(s))
        if best <= 2:
            return best

        def improve(a, rem):
            # Every neighbor of the previous layer outside assigned layers
            # must occur in the next layer. All earlier layers are sealed.
            mandatory = neighbors(a) & rem
            for b in subsets(rem):
                if mandatory & ~b or (a | b) == s or f(a | b) + 1 >= best:
                    continue
                if b == rem or improve(b, rem ^ b):
                    return True
            return False

        # A nontrivial connected graph cannot have depth <= 1.
        for target in range(best - 1, 1, -1):
            # Search for a layering with all windows of depth <= target-1.
            # The strict comparison in improve uses best=target+1.
            best = target + 1
            if any(improve(a, s ^ a) for a in subsets(s) if (s ^ a).bit_count() >= 2):
                best = target
            else:
                return target + 1
        return best

    return f((1 << n) - 1)


def triangle_free(g):
    return not any(set(g[u]) & set(g[v]) for u, v in g.edges)


def c4_free(g):
    return all(len(set(g[u]) & set(g[v])) <= 1 for u in g for v in g if u < v)


def atlas():
    checked = 0
    extrema = {}
    cover_ineq = 0
    c4_ineq = 0
    for g in nx.graph_atlas_g():
        n = len(g)
        if not n:
            continue
        e = g.number_of_edges()
        k0 = exact_depth(g)
        independent = max(s.bit_count() for s in range(1 << n)
                          if all(not ((s >> u) & 1 and (s >> v) & 1) for u, v in g.edges))
        tau = n - independent
        for k in range(max(k0, 2), 8):
            d = 2 ** (k - 2)
            delta = d * n - e
            assert tau <= delta and delta >= 1, (n, e, k, tau, delta)
            cover_ineq += 1
            if k >= 3 and c4_free(g):
                assert (n - 2 * delta) * d * (d - 1) <= delta * (delta - 1)
                c4_ineq += 1
        if triangle_free(g) and k0 <= 4:
            extrema[n] = max(extrema.get(n, 0), e)
        checked += 1
    assert extrema == {n: n * n // 4 for n in range(1, 8)}, extrema
    print('atlas graphs', checked, 'cover inequalities', cover_ineq, 'C4 inequalities', c4_ineq, 'triangle-free E4', extrema)


def separate_words():
    checks = 0
    for rank in (1, 2, 3):
        alphabet = [i for i in range(-rank, rank + 1) if i]
        for length in range(1, 7):
            for w in product(alphabet, repeat=length):
                if any(a == -b for a, b in zip(w, w[1:])):
                    continue
                p = [dict() for _ in range(rank)]
                for i, a in enumerate(w):
                    u, v = (i, i + 1) if a > 0 else (i + 1, i)
                    q = p[abs(a) - 1]
                    assert u not in q and v not in q.values()
                    q[u] = v
                for q in p:
                    q.update(zip(sorted(set(range(length + 1)) - q.keys()),
                                 sorted(set(range(length + 1)) - set(q.values()))))
                v = 0
                for a in w:
                    q = p[abs(a) - 1]
                    v = q[v] if a > 0 else next(x for x, y in q.items() if y == v)
                assert v == length
                checks += 1
    print('reduced-word finite permutation separations', checks)


def lifts():
    for d, t, p in ((2, 3, 3), (4, 5, 7), (8, 9, 11)):
        g = nx.Graph()
        for a in range(d):
            for b in range(t):
                for j in range(p):
                    g.add_edge((0, a, j), (1, b, (j + a*b) % p))
        assert len(g) == p * (d+t) and g.number_of_edges() == p*d*t
        assert all(g.degree(v) == (t if v[0] == 0 else d) for v in g)
        assert not any(len(set(g[u]) & set(g[v])) > 1 for u in g for v in g if u < v)
        assert nx.is_connected(g)
        # Every recursive half-window is a lift of K_(d/2,t), down to stars.
        def split(a, b):
            h = g.subgraph([v for v in g if v[0] == 1 or a <= v[1] < b])
            assert all(h.degree(v) == (t if v[0] == 0 else b-a) for v in h)
            if b-a == 1:
                assert all(nx.is_tree(h.subgraph(c)) for c in nx.connected_components(h))
                return 1
            m = (a+b)//2
            return 1 + max(split(a, m), split(m, b))
        assert split(0, d) == d.bit_length()
        print('lift', d, t, p, 'n', len(g), 'edges', g.number_of_edges(), 'girth >= 6')


if __name__ == '__main__':
    atlas()
    separate_words()
    lifts()
    print('PASS')
