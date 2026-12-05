"""Finite diagnostics for equal-distance hub separation.
The manuscript's induction, not these tests, proves the infinite family.
"""
from collections import deque
from functools import lru_cache


def construct(k):
    if k == 1:
        return [{1}, {0, 2}, {1}], [0, 0, 0], []
    A, layers, _ = construct(k - 1)
    L = max(layers) + k
    G, lev, branches = [set()], [0], []
    def vertex(layer):
        x = len(G)
        G.append(set()); lev.append(layer)
        return x
    def edge(u, v):
        G[u].add(v); G[v].add(u)
    for _ in range(k):
        ids = [vertex(k + d) for d in layers]
        for u, adj in enumerate(A):
            for v in adj:
                if u < v:
                    edge(ids[u], ids[v])
        branch = set(ids)
        for x in ids:
            y = 0
            for j in range(1, L):
                z = vertex(max(0, lev[x] - L + j))
                branch.add(z); edge(y, z); y = z
            edge(y, x)
        branches.append((branch, set(ids)))
    assert len(G) == 1 + k * L * len(A)
    return G, lev, branches


def components(G, W):
    left = set(W)
    while left:
        x = left.pop(); C = {x}; Q = [x]
        while Q:
            for y in G[Q.pop()] & left:
                left.remove(y); C.add(y); Q.append(y)
        yield C


def distances(G, r, removed=None):
    D = {r: 0}; Q = deque([r])
    while Q:
        x = Q.popleft()
        for y in G[x]:
            if y != removed and y not in D:
                D[y] = D[x] + 1; Q.append(y)
    return D


def forest(G, W):
    return all(sum(len(G[x] & C) for x in C) == 2 * (len(C)-1)
               for C in components(G, W))


def exact_bfs(G, ell, starred):
    """Exhaustive recursive definition on all induced subgraphs for small G."""
    @lru_cache(None)
    def f(S):
        W = frozenset(S)
        if not W:
            return 0
        CC = list(components(G, W))
        if len(CC) > 1:
            return max(f(tuple(sorted(C))) for C in CC)
        if all(len(G[x] & W) == len(W)-1 for x in W):
            return 0 if starred else len(W)
        ans = 1 + min(f(tuple(sorted(W-{x}))) for x in W)
        for r in W:
            D = {r: 0}; Q = deque([r])
            while Q:
                x = Q.popleft()
                for y in G[x] & W:
                    if y not in D:
                        D[y] = D[x] + 1; Q.append(y)
            windows = [tuple(sorted(x for x in W if i <= D[x] < i+ell))
                       for i in range(max(D.values())+1)]
            if all(len(T) < len(W) for T in windows):
                ans = min(ans, 1 + max(map(f, windows)))
        return ans
    return f(tuple(range(len(G))))


def main():
    total_roots = total_deleted = total_windows = 0
    for k in range(1, 5):
        G, lev, branches = construct(k)
        assert all(abs(lev[x]-lev[y]) <= 1 for x, adj in enumerate(G) for y in adj)
        assert all(y in G[x] for x, adj in enumerate(G) for y in adj)
        for i in range(max(lev)+1):
            assert forest(G, {x for x in range(len(G)) if i <= lev[x] < i+2})
            total_windows += 1
        if k <= 3 and k > 1:
            L = max(lev)
            for r in range(len(G)):
                D = distances(G, r)
                for B, J in branches:
                    if r not in B:
                        assert all(D[x] == D[0]+L for x in J)
                        assert all(D[x] < D[0]+L for x in B-J)
                        for ell in (1, 2, 4, 20):
                            W = {x for x in D if D[0]+L <= D[x] < D[0]+L+ell}
                            assert J in list(components(G, W))
                        total_roots += 1
            for r in range(1, len(G)):
                D = distances(G, 0, removed=r)
                for B, J in branches:
                    if r not in B:
                        assert B <= D.keys()
                        assert all(D[x] == L for x in J)
                        total_deleted += 1
        print(f'k={k}: n={len(G)}, layers={max(lev)+1}', flush=True)
    G, _, _ = construct(2)
    for ell in range(1, 8):
        b = exact_bfs(G, ell, True); a = exact_bfs(G, ell, False)
        assert b >= 2 and a >= 3
        if ell == 1: assert (b, a) == (2, 3)
        print(f'ell={ell}: exact starred={b}, ordinary={a}', flush=True)
    print(f'PASS {total_windows} forest windows, {total_roots} exterior-root/branch checks, {total_deleted} deletion/branch checks, 14 exact recursive values')

if __name__ == '__main__':
    main()
