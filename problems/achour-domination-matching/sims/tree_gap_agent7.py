"""Reproducible diagnostics for the tree gap theorems; NetworkX 3.6.1.
Run: python tree_gap_agent7.py
"""
import itertools
from functools import lru_cache
import networkx as nx

def values(T):
    """Independent domination and minimum maximal matching by exact tree DP."""
    root = next(iter(T))
    inf = 10 * len(T) + 10
    def dfs(v, p):
        ch = [dfs(w, v) for w in T[v] if w != p]
        # I selected; P not selected, parent selected;
        # D not selected, at least one child selected.
        I = 1 + sum(x[1] for x in ch)
        P = sum(min(x[0], x[2]) for x in ch)
        D = min((P + x[0] - min(x[0], x[2]) for x in ch), default=inf)
        # A matched to parent (edge counted at parent);
        # B matched to one child; U unmatched.
        A = sum(min(x[4], x[5]) for x in ch)
        B = min((1 + A + x[3] - min(x[4], x[5]) for x in ch), default=inf)
        U = sum(x[4] for x in ch)
        return I, P, D, A, B, U
    z = dfs(root, None)
    return min(z[0], z[2]), min(z[4], z[5])

def brute(T):
    """Independent small-case oracle by direct subset/matching enumeration."""
    G = nx.convert_node_labels_to_integers(T)
    n = len(G)
    i = next(k for k in range(n + 1)
             if any(all(not G.has_edge(a, b) for a, b in itertools.combinations(S, 2))
                    and set(S).union(*(set(G[v]) for v in S)) == set(G)
                    for S in itertools.combinations(G, k)))
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    @lru_cache(None)
    def f(rem, exposed):
        if not rem:
            return 0
        bit = rem & -rem
        u = bit.bit_length() - 1
        tail = rem ^ bit
        best = n + 1
        if not (adj[u] & exposed):
            best = f(tail, exposed | bit)
        cand = adj[u] & tail
        while cand:
            w = cand & -cand
            cand ^= w
            best = min(best, 1 + f(tail ^ w, exposed))
        return best
    return i, f((1 << n) - 1, 0)

def glued(d, k):
    """Double stars joined by identifying one leaf on consecutive pairs."""
    T = nx.Graph()
    r = d - 1
    for j in range(k):
        T.add_edge((j, 0), (j, 1))
        for side in range(2):
            for h in range(r):
                if h == 0 and ((side == 0 and j > 0) or (side == 1 and j < k - 1)):
                    w = ('bridge', j - 1 if side == 0 else j)
                else:
                    w = ('leaf', j, side, h)
                T.add_edge((j, side), w)
    return T

def direct(d, k):
    """Path of 2k hubs, all with degree d after attaching private leaves."""
    T = nx.path_graph(2 * k)
    for j in range(2 * k):
        for h in range(d - 2 + int(j in (0, 2 * k - 1))):
            T.add_edge(j, ('leaf', j, h))
    return T

def main():
    print('NetworkX', nx.__version__)
    for d in range(3, 8):
        for k in range(1, 31):
            T = glued(d, k)
            assert nx.is_tree(T) and len(T) == (2 * d - 1) * k + 1
            assert values(T) == ((d - 1) * k + 1, k)
            T = direct(d, k)
            assert nx.is_tree(T) and len(T) == 2 * (d - 1) * k + 2
            assert values(T) == ((d - 1) * k + int(k == 1), k)
    print('150 glued and 150 direct cases PASS')
    total = 0
    for n in range(2, 15):
        count = bad = 0
        for T in nx.nonisomorphic_trees(n):
            count += 1
            i, s = values(T)
            d = max(dict(T.degree()).values())
            assert i <= (d - 1) * s + 1
            assert 2 * (d - 1) * (i - s) <= (d - 2) * n + 2 if d >= 2 else i == s
            if n <= 8:
                assert (i, s) == brute(T)
            if i - s > d - 1:
                bad += 1
        total += count
        print(f'n={n}: trees={count} degree-spread failures={bad}')
    print(f'{total} nonisomorphic trees PASS (sharp tree bound); direct oracle through n=8')

if __name__ == '__main__':
    main()
