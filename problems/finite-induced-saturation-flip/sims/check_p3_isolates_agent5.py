#!/usr/bin/env python3
"""Independent finite diagnostics for the P3+tK1 flip-graph theorem."""
import itertools as it
import networkx as nx

def independent_sets(g):
    n = len(g)
    adj = [sum(1 << v for v in g[u]) for u in range(n)]
    ok = [True] * (1 << n)
    for mask in range(1, 1 << n):
        bit = mask & -mask
        u = bit.bit_length() - 1
        tail = mask ^ bit
        ok[mask] = ok[tail] and not (adj[u] & tail)
    return [frozenset(u for u in range(n) if mask >> u & 1)
            for mask, good in enumerate(ok) if good]

def hfree(g, t):
    for u in g:
        for v, w in it.combinations(g[u], 2):
            if g.has_edge(v, w):
                continue
            anti = set(g) - {u, v, w} - set(g[u]) - set(g[v]) - set(g[w])
            if t == 0:
                return False
            for s in it.combinations(anti, t):
                if all(not g.has_edge(a, b) for a, b in it.combinations(s, 2)):
                    return False
    return True

def check(g, t):
    n = len(g); r = t + 2
    if not hfree(g, t):
        return 0, 0
    independent = independent_sets(g)
    alpha = max(map(len, independent))
    maximal = [I for I in independent if all(set(g[x]) & I for x in set(g) - I)]
    count = 0
    for I in maximal:
        if len(I) < r:
            continue
        blocks = [{u} | {x for x in set(g) - I if set(g[x]) & I == {u}} for u in I]
        B = set().union(*blocks)
        X = set(g) - B
        for block in blocks:
            assert all(g.has_edge(x, y) for x, y in it.combinations(block, 2))
        for A, C in it.combinations(blocks, 2):
            assert not any(g.has_edge(x, y) for x in A for y in C)
        for x in X:
            assert sum(C <= set(g[x]) for C in blocks) >= len(I) - r + 3
        for J in independent:
            if len(J) >= r and J & X:
                assert len(J & B) <= r - 3
        count += 1
    safe = False
    for u, v in nx.non_edges(g):
        q = g.copy(); q.add_edge(u, v)
        if hfree(q, t):
            safe = True
            break
    complete = g.number_of_edges() == n * (n - 1) // 2
    cutoff = r + (8 if r <= 12 else 7)
    if n <= 2*r - 2 and (alpha <= r or n <= cutoff):
        assert complete or safe, (n, t, nx.to_graph6_bytes(g, header=False))
    if n >= 2*r - 1 and max(dict(g.degree()).values(), default=0) <= 1:
        for u, v in nx.non_edges(g):
            q = g.copy(); q.add_edge(u, v)
            assert hfree(q, t) == (max(dict(q.degree()).values(), default=0) <= 1)
    return 1, count

if __name__ == '__main__':
    pairs = products = 0
    for g in nx.graph_atlas_g():
        if len(g) < 1:
            continue
        for t in range(0, len(g) + 1):
            a, b = check(g, t); pairs += a; products += b
    print('PASS atlas H-free graph/parameter pairs:', pairs, 'large maximal independent sets:', products)
