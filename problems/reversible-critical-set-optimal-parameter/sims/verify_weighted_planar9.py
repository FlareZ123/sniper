"""Finite diagnostics for the two-sided counter and weighted-ball lemmas."""
import random
import networkx as nx

def w(b):
    return 1 + b.bit_length()

def check_local():
    cases = joins = 0
    for d in range(129):
        for f in range(1, d + 2):
            g = d + 1 - f
            b = min(f, g)
            assert 2 * (b + 1) <= 2 ** w(b)
            assert w(b) ** 2 <= 8 * (b + 1)
            for a in (f, g):
                c = d + 1 - a
                for p in range(d + 1):
                    accepted = min(b, p) == b if a <= c else min(b, d - p) < b
                    assert accepted == (p >= a)
                    cases += 1
    for b in range(65):
        for p in range(129):
            for q in range(129):
                assert min(b, min(b, p) + min(b, q)) == min(b, p + q)
                joins += 1
    return cases, joins

def check_graphs():
    rng = random.Random(9017)
    tested = yes = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if not 1 <= n <= 7 or not nx.check_planarity(G)[0]:
            continue
        deg = [G.degree(v) for v in range(n)]
        for _ in range(10):
            f = [rng.randrange(1, d + 2) for d in deg]
            g = [d + 1 - a for d, a in zip(deg, f)]
            b = [min(a, c) for a, c in zip(f, g)]
            weights = list(map(w, b))
            for mask in range(1 << n):
                S = {v for v in range(n) if mask >> v & 1}
                p = [sum(u in S for u in G[v]) for v in range(n)]
                direct = all(p[v] >= (g[v] if v in S else f[v]) for v in range(n))
                ok = True
                for v in range(n):
                    a = g[v] if v in S else f[v]
                    c = deg[v] + 1 - a
                    count = 0
                    for u in G[v]:
                        count = min(b[v], count + int((u in S) == (a <= c)))
                    ok &= count == b[v] if a <= c else count < b[v]
                assert ok == direct
                tested += 1
                if not direct:
                    continue
                yes += 1
                k = len(S)
                C = 3
                H = {v for v in G if v not in S and b[v] > C}
                assert len(H) <= C * k
                assert sum(b[v] for v in S) <= 2 * C * k
                assert sum(b[v] for v in H) <= C * (C + 1) * k
                w0 = w(C)
                radii = [weights[v] + w0 for v in S] + [weights[v] for v in H]
                budget = (16 * (2 * C + 1) + 2 * w0**2 + 8 * C * (C + 2)) * k
                assert sum(r*r for r in radii) <= budget
                for v in G:
                    assert v in S or v in H or any(u in S and weights[u] + weights[v] <= weights[u] + w0 for u in G[v])
    return tested, yes

if __name__ == '__main__':
    print('local counter cases, join cases:', *check_local())
    print('planar atlas assignments, critical sets:', *check_graphs())
