"""Exact checks for the independent-defect lemma and one-defect theorem."""
from functools import lru_cache
import networkx as nx

def run():
    pairs = anchors = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if not n:
            continue
        adj = [sum(1 << v for v in G[u]) for u in range(n)]
        full = (1 << n) - 1
        @lru_cache(None)
        def edges(X):
            if not X:
                return 0
            z = X & -X
            return (adj[z.bit_length() - 1] & (X ^ z)).bit_count() + edges(X ^ z)
        @lru_cache(None)
        def clique(X):
            if not X:
                return 0
            z = X & -X
            return max(clique(X ^ z), 1 + clique((X ^ z) & adj[z.bit_length() - 1]))
        @lru_cache(None)
        def slack(X):
            if not X:
                return 0
            r = clique(X)
            Q = X
            best = 0
            while Q:
                if Q.bit_count() == r and edges(Q) == r * (r - 1) // 2:
                    R = X ^ Q
                    D = sum((Q & ~adj[v]).bit_count() - 1 for v in range(n) if R >> v & 1)
                    best = max(best, D + slack(R))
                Q = (Q - 1) & X
            return best
        @lru_cache(None)
        def cost(X, k):
            if not X:
                return 0
            if k == 1:
                return edges(X)
            z = X & -X
            P = X
            best = edges(X)
            while P:
                if P & z:
                    best = min(best, edges(P) + cost(X ^ P, k - 1))
                P = (P - 1) & X
            return best
        s = slack(full)
        r = clique(full)
        for T in range(1, full + 1):
            if edges(T) != T.bit_count() * (T.bit_count() - 1) // 2:
                continue
            eligible = sum(1 << v for v in range(n) if not T >> v & 1 and (T & ~adj[v]).bit_count() >= 2)
            B = eligible
            while B:
                if not edges(B):
                    pairs += 1
                    assert B.bit_count() <= s, (list(G.edges()), T, B, s)
                B = (B - 1) & eligible
            if T.bit_count() == r:
                R = full ^ T
                D = sum((T & ~adj[v]).bit_count() - 1 for v in range(n) if R >> v & 1)
                if D <= 1:
                    anchors += 1
                    assert cost(full, r) <= D + slack(R), (list(G.edges()), T, D, slack(R))
    print('independent-defect pairs:', pairs, 'low-defect anchors:', anchors)

if __name__ == '__main__':
    run()
