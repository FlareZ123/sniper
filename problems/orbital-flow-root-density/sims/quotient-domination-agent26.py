#!/usr/bin/env python3
"""Independent exact sanity checks. Requires networkx 3.6.1 for atlas/planarity.
Analytic proof in review-and-quotient-domination-agent26.md is independent of this finite census.
"""
from functools import lru_cache
from math import comb
import networkx as nx


def norm_edges(edges):
    return tuple(sorted(tuple(sorted(e)) for e in edges))


@lru_cache(None)
def flow(n, edges):
    """Inclusion-exclusion over retained edge sets, rollback union-find."""
    m = len(edges)
    p = [0] * (m + 1)
    parent = list(range(n))
    sizes = [1] * n

    def root(v):
        while v != parent[v]:
            v = parent[v]
        return v

    def visit(i, k, c):
        if i == m:
            p[k - n + c] += (-1 if (m - k) % 2 else 1)
            return
        visit(i + 1, k, c)
        u, v = map(root, edges[i])
        if u == v:
            visit(i + 1, k + 1, c)
        else:
            if sizes[u] < sizes[v]:
                u, v = v, u
            parent[v] = u
            sizes[u] += sizes[v]
            visit(i + 1, k + 1, c - 1)
            sizes[u] -= sizes[v]
            parent[v] = v

    visit(0, 0, n)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return tuple(p)


def shift(p):
    """(-1)^rank F(1-y) in increasing powers of y."""
    rank = len(p) - 1
    return tuple(sum(p[i] * comb(i, j) * (-1)**(rank+j)
                     for i in range(j, rank+1)) for j in range(rank+1))


def gp(n):
    return nx.Graph([(i, (i+1) % n) for i in range(n)] +
                    [(i, n+i) for i in range(n)] +
                    [(n+i, n+(i+2) % n) for i in range(n)])


def quotient(n, es, sigma):
    if any(sigma[u] == v and sigma[v] == u for u, v in es):
        return None
    reps = {v: min(v, sigma[v]) for v in range(n)}
    vmap = {v: i for i, v in enumerate(sorted(set(reps.values())))}
    ereps = set(min(e, tuple(sorted((sigma[e[0]], sigma[e[1]])))) for e in es)
    return len(vmap), norm_edges((vmap[reps[u]], vmap[reps[v]]) for u, v in ereps)


P = gp(5)
D = gp(10)
assert nx.check_planarity(D)[0] and nx.is_connected(D) and not list(nx.bridges(D))
assert nx.is_connected(P) and not list(nx.bridges(P))
sigma = tuple((i//10)*10+(i%10+5)%10 for i in range(20))
assert all(sigma[i] != i and sigma[sigma[i]] == i for i in range(20))
D_es = norm_edges(D.edges())
assert norm_edges((sigma[u], sigma[v]) for u, v in D_es) == D_es
assert all(tuple(sorted((sigma[u], sigma[v]))) != (u,v) for u,v in D_es)
assert quotient(20, D_es, sigma) == (10, norm_edges(P.edges()))
Pcoef = flow(10, norm_edges(P.edges()))
assert Pcoef == (240, -620, 624, -325, 95, -15, 1)
print('Petersen exact coefficients:', Pcoef)

pairs = tested = zero = trivial = 0
for g in nx.graph_atlas_g():
    n = len(g)
    if n < 3 or g.number_of_edges() > 17 or not nx.is_connected(g) or list(nx.bridges(g)):
        continue
    es = norm_edges(g.edges())
    qs = set()
    for p in nx.algorithms.isomorphism.GraphMatcher(g,g).isomorphisms_iter():
        if all(p[i] == i for i in g) or any(p[p[i]] != i for i in g):
            continue
        q = quotient(n, es, tuple(p[i] for i in range(n)))
        if q is None or q in qs:
            continue
        qs.add(q)
        pairs += 1
        f = flow(n, es)
        h = flow(*q)
        if h == (0,):
            zero += 1
            continue
        d = len(f) - len(h)
        assert d >= 0
        if d == 0:
            assert f == h
            trivial += 1
        a, b = shift(f), shift(h)
        assert all(x >= 0 for x in a + b)
        assert all(a[j+d] >= b[j] for j in range(len(b))), (es, q, f, h)
        tested += 1
assert (pairs, tested, zero, trivial) == (506, 399, 107, 2)
print('atlas pairs:', pairs, 'nonzero quotient comparisons:', tested,
      'zero quotients:', zero, 'trivial rank:', trivial)
