#!/usr/bin/env python3
"""Independent exact regression for the spanning-unicyclic incidence identity.

Enumerates every labelled simple graph of positive order <= 6. Tree masks and
connected one-cycle masks are generated separately, then subset zeta transforms
count their occurrences in every host graph. All arithmetic is integral.
This is a finite regression, not the proof of the unbounded theorem.
"""
from itertools import combinations, permutations
from math import gcd


def connected(n, edges):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    for u, v in edges:
        p[root(u)] = root(v)
    return all(root(i) == root(0) for i in range(n))


def cycle_vertices(n, edges):
    """Leaf-peel connected n-edge graph; surviving vertices form its cycle."""
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    leaves = [v for v in range(n) if len(adj[v]) == 1]
    while leaves:
        v = leaves.pop()
        if len(adj[v]) != 1:
            continue
        u = adj[v].pop()
        adj[u].remove(v)
        if len(adj[u]) == 1:
            leaves.append(u)
    out = [v for v in range(n) if adj[v]]
    assert len(out) >= 3 and all(len(adj[v]) == 2 for v in out)
    return out


def zeta(a, bits):
    for j in range(bits):
        b = 1 << j
        for start in range(0, len(a), 2 * b):
            for i in range(start, start + b):
                a[i+b] += a[i]


def is_vt(n, adj, degrees):
    if len(set(degrees)) != 1:
        return False
    orbit = set()
    for p in permutations(range(n)):
        if p[0] in orbit:
            continue
        if all(bool(adj[u] & (1 << v)) == bool(adj[p[u]] & (1 << p[v]))
               for u in range(n) for v in range(u+1, n)):
            orbit.add(p[0])
            if len(orbit) == n:
                return True
    return False


def check_order(n):
    edges = list(combinations(range(n), 2))
    m = len(edges)
    count = 1 << m
    tau = [0] * count
    dsum = [[0] * count for _ in range(n)]
    csum = [[0] * count for _ in range(n)]
    for inds in combinations(range(m), n-1):
        es = [edges[i] for i in inds]
        if not connected(n, es):
            continue
        mask = sum(1 << i for i in inds)
        tau[mask] = 1
        for u, v in es:
            dsum[u][mask] += 1
            dsum[v][mask] += 1
    for inds in combinations(range(m), n):
        es = [edges[i] for i in inds]
        if not connected(n, es):
            continue
        mask = sum(1 << i for i in inds)
        for v in cycle_vertices(n, es):
            csum[v][mask] = 1
    for a in [tau, *dsum, *csum]:
        zeta(a, m)
    nc = nv = exceptions = 0
    for mask, t in enumerate(tau):
        if not t:
            continue
        nc += 1
        adj = [0] * n
        for i, (u, v) in enumerate(edges):
            if mask & (1 << i):
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        ds = [x.bit_count() for x in adj]
        c = [a[mask] for a in csum]
        D = [a[mask] for a in dsum]
        beta = mask.bit_count() - n + 1
        assert sum(c) == beta * t, (n, mask, t, c, beta)
        assert sum(D) == 2 * (n-1) * t
        for v in range(n):
            assert ds[v] * t - D[v] == 2 * c[v]
        if is_vt(n, adj, ds):
            nv += 1
            assert len(set(c)) == 1
            assert n * c[0] == beta * t
            assert gcd(n, beta) in (1, 2)
            if t % n:
                exceptions += 1
                assert n % 4 == 2 and ds[0] % 2 == 1 and t % 2 == 1
            if n % 4 == 0 or ds[0] % 2 == 0 or t % 2 == 0:
                assert t % n == 0
    print(f"n={n}: labelled_graphs={count} connected={nc} vertex_transitive={nv} nondivisible={exceptions}", flush=True)
    return count, nc, nv, exceptions


def bareiss(a):
    a = [r[:] for r in a]
    n = len(a)
    if not n:
        return 1
    prev = 1
    sign = 1
    for k in range(n-1):
        if a[k][k] == 0:
            i = next((i for i in range(k+1, n) if a[i][k]), None)
            if i is None:
                return 0
            a[i], a[k] = a[k], a[i]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1, n):
            for j in range(k+1, n):
                x = a[i][j]*pivot - a[i][k]*a[k][j]
                q, r = divmod(x, prev)
                assert r == 0
                a[i][j] = q
            a[i][k] = 0
        prev = pivot
    return sign * a[-1][-1]


def kirchhoff(n, edges):
    L = [[0]*n for _ in range(n)]
    for u, v in edges:
        L[u][u] += 1
        L[v][v] += 1
        L[u][v] -= 1
        L[v][u] -= 1
    return bareiss([r[:-1] for r in L[:-1]])


def named_regression():
    for n, jumps, expected in [(4,{1,3},4), (6,{1,5,3},81),
                               (6,{2,4,3},75), (8,{1,7,4},392),
                               (8,{1,7},8), (10,{2,8,5},1805)]:
        es = {(min(u,(u+j)%n),max(u,(u+j)%n)) for u in range(n) for j in jumps}
        assert len(es)*2 == n*len(jumps)
        tau = kirchhoff(n, es)
        assert tau == expected, (n, jumps, tau, expected)
        beta = len(es)-n+1
        assert beta*tau % n == 0
        if n%4 == 0 or len(jumps)%2 == 0 or tau%2 == 0:
            assert tau%n == 0
        print(f"circulant n={n} jumps={sorted(jumps)} tau={tau} beta_tau/n={beta*tau//n}")


if __name__ == '__main__':
    rows = [check_order(n) for n in range(1,7)]
    print('totals:', tuple(map(sum, zip(*rows))))
    named_regression()
    print('PASS: independent labelled census, local identities, and exact Kirchhoff examples')
