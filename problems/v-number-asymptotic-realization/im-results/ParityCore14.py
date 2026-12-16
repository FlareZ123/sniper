#!/usr/bin/env python3
"""Deterministic diagnostic for compressed core deficits and spare-unit routing.
No external dependencies. The universal proof is analytic, not this test.
"""
from random import Random
from itertools import combinations


def parity(a):
    return sum((x & 1) << i for i, x in enumerate(a))


def main():
    rng = Random(14261213)
    parity_checks = spare_checks = 0
    for trial in range(240):
        ell, q = rng.randrange(1, 6), rng.randrange(3)
        cyc = []
        n = ell
        for _ in range(q):
            c = list(range(n, n + rng.choice((3, 5, 7))))
            cyc.append(c)
            n += len(c)
        gens = []
        # (actual core exponents, degree of a distinct noncore label)
        for _ in range(rng.randrange(1, 13)):
            if ell < 2:
                break
            x = [0] * n
            for i in rng.sample(range(ell), rng.randrange(2, ell + 1)):
                x[i] = 1
            for c in cyc:
                if rng.randrange(3) == 0:
                    x[rng.choice(c)] = rng.randrange(1, 4)
            gens.append((x, rng.randrange(int(sum(x) == 2), 5)))
        parent = list(range(ell))
        def root(v):
            while parent[v] != v:
                v = parent[v]
            return v
        forest = []
        for g in sorted(range(len(gens)), key=lambda g: gens[g][1]):
            x, w = gens[g]
            if sum(x) == 2:
                a, b = [v for v in range(ell) if x[v]]
                if root(a) != root(b):
                    parent[root(a)] = root(b)
                    forest.append((a, b, g))
        roots = sorted({root(v) for v in range(ell)})
        cpair = len(roots)
        comp = [roots.index(root(v)) for v in range(ell)]
        raw = list(range(ell))
        for j, c in enumerate(cyc):
            comp += [cpair + j] * len(c)
            raw += [ell + j] * len(c)
        s, r = cpair + q, ell + q
        def word(x, buckets, k):
            a = [0] * k
            for v, m in enumerate(x):
                a[buckets[v]] += m
            return parity(a)
        def project(p):
            a = [0] * s
            for i in range(r):
                if p >> i & 1:
                    a[comp[i] if i < ell else cpair + i - ell] ^= 1
            return parity(a)
        # Independent min-plus relaxation on the ORIGINAL parity cube;
        # no restriction to distinct/transversal projected generators.
        dist = [10**6] * (1 << r)
        dist[0] = 0
        moves = [(word(x, raw, r), sum(x) - 2) for x, _ in gens]
        while True:
            changed = False
            for p in range(1 << r):
                for a, cost in moves:
                    if dist[p ^ a] > dist[p] + cost:
                        dist[p ^ a] = dist[p] + cost
                        changed = True
            if not changed:
                break
        raw_delta = [min(z + (p ^ a).bit_count() for a, z in enumerate(dist))
                     for p in range(1 << r)]
        # Transversal higher supports; cheapest actual representative.
        reps = {}
        for g, (x, w) in enumerate(gens):
            p = word(x, comp, s)
            if p.bit_count() >= 3 and p.bit_count() == sum(x):
                if p not in reps or w < gens[reps[p]][1]:
                    reps[p] = g
        hs = sorted(reps)
        # Enumerate distinct support subsets (and retain exact witnesses).
        states = [(0, 0, 0, ())]
        for p in hs:
            g = reps[p]
            states += [(a ^ p, C + p.bit_count() - 2, L + gens[g][1], Q + (g,))
                       for a, C, L, Q in states]
        opt = [min(states, key=lambda x: (x[1] + (p ^ x[0]).bit_count(),
                                         x[2], len(x[3]))) for p in range(1 << s)]
        delta = [C + (p ^ a).bit_count() for p, (a, C, L, Q) in enumerate(opt)]
        for p, v in enumerate(raw_delta):
            assert delta[project(p)] == v
            parity_checks += 1
        U = max(range(1 << s), key=lambda p: delta[p])
        D = delta[U]
        neighbors = [opt[U ^ (1 << i)] for i in range(s)]
        assert all(delta[U ^ (1 << i)] == D - 1 for i in range(s))
        m = [max(sum(gens[g][0][v] for g in Q) for _, _, _, Q in neighbors)
             for v in range(ell)]
        mc = [max(sum(sum(gens[g][0][v] for v in c) for g in Q)
                  for _, _, _, Q in neighbors) for c in cyc]
        f = [0] * ell
        for a, b, _ in forest:
            f[a] += 1
            f[b] += 1
        e = [m[v] + f[v] + 1 for v in range(ell)]
        for i, v in enumerate(roots):
            e[v] += 1
            if (sum(e[u] for u in range(ell) if comp[u] == i) & 1) != (U >> i & 1):
                e[v] += 1
        for j, c in enumerate(cyc):
            M = 2 * ((mc[j] + 4) // 2)
            e += [M + (k == 0 and (U >> (cpair+j) & 1)) for k in range(len(c))]
        assert word(e, comp, s) == U
        assert raw_delta[word(e, raw, r)] == D
        t = (sum(e) - D) // 2 + 1
        for v in range(n):
            p = U ^ (1 << comp[v])
            a, C, L, Q = opt[p]
            x = e.copy()
            x[v] -= 1
            for g in Q:
                x = [u - z for u, z in zip(x, gens[g][0])]
            for i, u in enumerate(roots + [c[0] for c in cyc]):
                if (p ^ a) >> i & 1:
                    x[u] -= 1
            assert min(x) >= 0
            count = len(Q)
            # Leaf-elimination in the chosen pair forest.
            adj = [[] for _ in range(ell)]
            for a0, b0, g in forest:
                adj[a0].append(b0)
                adj[b0].append(a0)
            def visit(u, par):
                nonlocal count
                for z in adj[u]:
                    if z != par:
                        visit(z, u)
                if x[u] & 1:
                    assert par >= 0
                    x[u] -= 1
                    x[par] -= 1
                    count += 1
                assert x[u] >= 0
                count += x[u] // 2
                x[u] = 0
            for u in roots:
                visit(u, -1)
            for c in cyc:
                z = [x[u] for u in c]
                Lc = len(c)
                numerators = [sum((-1)**k * z[(i-k) % Lc] for k in range(Lc))
                              for i in range(Lc)]
                assert all(a0 >= 0 and a0 % 2 == 0 for a0 in numerators)
                edge_counts = [a0//2 for a0 in numerators]
                assert all(edge_counts[i-1] + edge_counts[i] == z[i] for i in range(Lc))
                count += sum(edge_counts)
            assert count == t - 1
            spare_checks += 1
    print(f'PASS: 240 cases; {parity_checks} raw/compressed parity comparisons; {spare_checks} literal spare-unit routings')

if __name__ == '__main__':
    main()
