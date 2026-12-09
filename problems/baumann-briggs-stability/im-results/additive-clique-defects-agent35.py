"""Exact corroboration of disjoint clique-defect packing (not used in proof).
Python 3 + NetworkX 3.6.1; default atlas and 1000 seeded G(n,p) tests.
"""
from functools import lru_cache
import random
import networkx as nx

def check(G):
    n = len(G)
    V = (1 << n) - 1
    A = [sum(1 << j for j in G[i]) for i in range(n)]
    @lru_cache(None)
    def omega(X):
        if not X: return 0
        v = (X & -X).bit_length() - 1
        Y = X ^ (1 << v)
        return max(omega(Y), 1 + omega(Y & A[v]))
    @lru_cache(None)
    def edges(X):
        if not X: return 0
        v = (X & -X).bit_length() - 1
        Y = X ^ (1 << v)
        return (Y & A[v]).bit_count() + edges(Y)
    @lru_cache(None)
    def cliques(X, k):
        if k == 0: return (0,)
        if omega(X) < k: return ()
        v = (X & -X).bit_length() - 1
        Y = X ^ (1 << v)
        return tuple(Z | (1 << v) for Z in cliques(Y & A[v], k - 1)) + cliques(Y, k)
    @lru_cache(None)
    def sigma(X):
        if not X: return 0
        r = omega(X)
        return max((r - 1) * (X ^ Q).bit_count()
                   - (edges(X) - edges(Q) - edges(X ^ Q))
                   + sigma(X ^ Q) for Q in cliques(X, r))
    block = {}
    for T in range(1, V + 1):
        if T.bit_count() < 2 or omega(T) != T.bit_count(): continue
        w = [((T & ~A[i]).bit_count() // 2) if not T >> i & 1 else 0
             for i in range(n)]
        B = sum(1 << i for i in range(n) if w[i])
        Z = B
        while Z:
            score = sum(w[i] for i in range(n) if Z >> i & 1)
            block[T | Z] = max(score, block.get(T | Z, 0))
            Z = (Z - 1) & B
    @lru_cache(None)
    def pack(X):
        return max([0] + [score + pack(X ^ U) for U, score in block.items()
                          if X & U == U])
    value, bound = pack(V), sigma(V)
    assert value <= bound, (list(G.edges()), value, bound)
    return len(block)

def main():
    atlas = [G for G in nx.graph_atlas_g() if len(G)]
    print('atlas graphs:', len(atlas), 'block supports:', sum(map(check, atlas)))
    rng = random.Random(3507)
    total = 0
    for _ in range(1000):
        n = rng.randrange(8, 12)
        G = nx.gnp_random_graph(n, rng.random(), seed=rng.randrange(2**32))
        total += check(G)
    print('random graphs: 1000; block supports:', total)
    print('All disjoint weighted block-packing inequalities passed.')

if __name__ == '__main__':
    main()
