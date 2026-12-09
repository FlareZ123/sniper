#!/usr/bin/env python3
"""Exact bipartite certified domination DP and finite cross-checks.
Input columns are bitmasks of neighbors in A for each vertex of B.
"""
from itertools import combinations, product
from random import Random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def min_cert(a, columns):
    full = (1 << a) - 1
    best = a + len(columns)
    for x in range(full + 1):
        y = full ^ x
        base = y.bit_count()
        if base >= best:
            continue
        # Covered omitted A, selected A with 1 or >=2 outside neighbors.
        dp = {(0, 0, 0): 0}
        for n in columns:
            t = n & y
            z = n & x
            nxt = {}
            for (cov, one, two), cost in dp.items():
                if z.bit_count() != 1 and base + cost + 1 < best:
                    key = (cov | z, one, two)
                    nxt[key] = min(nxt.get(key, best), cost + 1)
                if t:
                    key = (cov, (one ^ (t & ~two)), two | (one & t))
                    nxt[key] = min(nxt.get(key, best), cost)
            dp = nxt
            if not dp:
                break
        best = min([best] + [base+c for (cov, one, two), c in dp.items()
                              if cov == x and one == 0])
    return best


def brute(a, columns):
    b = len(columns)
    adj = [0] * (a + b)
    for j, mask in enumerate(columns):
        adj[a+j] = mask
        for i in bits(mask):
            adj[i] |= 1 << (a+j)
    full = (1 << (a+b)) - 1
    gd = gc = a+b
    for mask in range(full+1):
        k = mask.bit_count()
        if k >= gc:
            continue
        reach = mask
        for i in bits(mask):
            reach |= adj[i]
        if reach != full:
            continue
        gd = min(gd, k)
        if all((adj[i] & ~mask).bit_count() != 1 for i in bits(mask)):
            gc = k
    return gd, gc


def corona_formula(r, edges, leaves):
    """The edge list supports parallel edges, but no loops. Leaves >=1."""
    L = sum(leaves)
    gd = gc = 10**9
    for x in range(1 << r):
        def inside(v): return bool(x & (1 << v))
        out = sum(not inside(u) and not inside(v) for u, v in edges)
        gd = min(gd, L + x.bit_count() + out)
        pending = set(range(len(edges)))
        incident = [{i for i,(u,v) in enumerate(edges) if u == j or v == j}
                    for j in range(r)]
        feasible = True
        added = 0
        while True:
            force = next((incident[v] & pending for v in bits(x)
                          if len(incident[v] & pending) == 1), None)
            if force is None:
                break
            e = next(iter(force))
            u, v = edges[e]
            if not (inside(u) and inside(v)):
                feasible = False
                break
            pending.remove(e)
            added += 1
        if feasible:
            gc = min(gc, L + sum(1+leaves[v] for v in bits(x)) + out + added)
    return gd, gc


def corona_graph(r, edges, leaves):
    a = r + sum(leaves)
    columns = [(1 << u) | (1 << v) for u, v in edges]
    j = r
    for i, t in enumerate(leaves):
        for _ in range(t):
            columns.append((1 << i) | (1 << j))
            j += 1
    return a, columns


def alpha(r, edges):
    return max(x.bit_count() for x in range(1 << r)
               if all(not ((x >> u & 1) and (x >> v & 1)) for u, v in edges))


def connected(r, edges):
    seen = {0}
    while True:
        more = seen | {v for u,v in edges if u in seen} | {u for u,v in edges if v in seen}
        if more == seen:
            return len(seen) == r
        seen = more


def main():
    rng = Random(231209)
    n = 0
    for a in range(4):
        for b in range(a, 5):
            for columns in product(range(1 << a), repeat=b):
                assert min_cert(a, columns) == brute(a, columns)[1], (a, columns)
                n += 1
    for _ in range(200):
        a, b = 4, rng.randrange(4, 7)
        cols = [rng.randrange(1 << a) for _ in range(b)]
        assert min_cert(a, cols) == brute(a, cols)[1], (a,cols)
        n += 1
    print('Bipartite DP versus exhaustive subsets:', n, flush=True)
    n = 0
    for r in range(1, 5):
        pairs = list(combinations(range(r), 2))
        for counts in product(range(3 if r <= 3 else 2), repeat=len(pairs)):
            edges = [e for e,m in zip(pairs,counts) for _ in range(m)]
            for leaves in product((1,2), repeat=r):
                a, columns = corona_graph(r,edges,leaves)
                if a+len(columns)>14:
                    continue
                assert corona_formula(r,edges,leaves) == brute(a,columns), (r,edges,leaves)
                n += 1
    print('Corona formula versus exhaustive subsets:', n, flush=True)
    n = 0
    for r in range(2, 6):
        pairs = list(combinations(range(r),2))
        for mask in range(1 << len(pairs)):
            edges = [e for i,e in enumerate(pairs) if mask >> i & 1]
            if not connected(r, edges):
                continue
            tau = r - alpha(r,edges)
            assert corona_formula(r,edges*3,[1]*r) == (r+tau,r+2*tau)
            n += 1
    print('Triple-edge reduction, connected labelled cores:', n, flush=True)


if __name__ == '__main__':
    main()
