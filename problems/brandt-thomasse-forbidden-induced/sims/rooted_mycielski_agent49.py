#!/usr/bin/env python3
"""Finite diagnostics for rooted relative-heredity and Mycielski D2/D3 theorems.
Analytic proofs are independent of these checks. Optional atlas needs networkx.
"""
from itertools import combinations
from collections import Counter


def graph(n, edges):
    g = [set() for _ in range(n)]
    for u, v in edges:
        assert u != v
        g[u].add(v)
        g[v].add(u)
    return g


def mtf(g, S=None):
    S = set(range(len(g))) if S is None else set(S)
    for u, v in combinations(S, 2):
        if bool(v in g[u]) == bool(g[u] & g[v] & S):
            return False
    return True


def independent(g, S):
    return all(v not in g[u] for u, v in combinations(S, 2))


def cycles6(g):
    return [frozenset(S) for S in combinations(range(len(g)), 6)
            if all(len(g[u] & set(S)) == 2 for u in S)
            and not any(not independent(g, t) and
                        all(v in g[u] for u, v in combinations(t, 2))
                        for t in combinations(S, 3))]


def myc(g):
    n = len(g)
    return [N | {n + j for j in N} for N in g] + \
           [N | {2*n} for N in g] + [set(range(n, 2*n))]


def andrasfai(r):
    n = 3*r - 1
    return graph(n, [(i, j) for i in range(n) for j in range(i+1, n)
                     if r <= (j-i) % n <= 2*r-1])


def bad(g, m):
    """Exhaustive search over multisets, with exact monotone pruning."""
    n = len(g)
    counts = [0]*n
    chosen = []
    def dfs(lo, left):
        if not left:
            return tuple(chosen)
        for v in range(lo, n):
            if any(counts[w] == m for w in g[v]):
                continue
            for w in g[v]: counts[w] += 1
            chosen.append(v)
            result = dfs(v, left-1)
            chosen.pop()
            for w in g[v]: counts[w] -= 1
            if result is not None:
                return result
        return None
    return dfs(0, 3*m)


def witness(g, S, m):
    assert len(S) == 3*m
    return all(sum(v in g[u] for v in S) <= m for u in range(len(g)))


def is_blowup_K2_C5(g):
    classes = {}
    for u, N in enumerate(g):
        classes.setdefault(frozenset(N), []).append(u)
    q = [C[0] for C in classes.values()]
    return (len(q) == 2 and q[1] in g[q[0]]) or \
           (len(q) == 5 and all(len(g[u] & set(q)) == 2 for u in q)
            and mtf(g, q))


def main():
    Hedges = [(i, (i+1)%6) for i in range(6)] + \
             [(i, 6+i) for i in range(3)] + [(i+3, 6+i) for i in range(3)] + \
             [(6, 7), (7, 8)]
    H = graph(9, Hedges)
    A = ({0, 2, 4}, {1, 3, 5})
    B = ({0, 3, 8}, {2, 5, 6})
    assert mtf(H)
    assert set(cycles6(H)) == {frozenset(A[0]|A[1]), frozenset(B[0]|B[1])}
    for C in cycles6(H):
        assert all(len(N&C) == 2 for N in H)
    for C in A+B:
        assert independent(H, C) and all(H[v]&C for v in set(range(9))-C)
    weights = [4,2,3,3,3,2,2,3,3,2,2]
    U = myc(andrasfai(2))
    assert mtf(U)
    for a in A:
        for b in B:
            assert a & b
            J = graph(11, Hedges + [(10, i) for i in a] + [(9, i) for i in b])
            assert mtf(J)
            # Permute the published weight vector by the two H automorphisms.
            p = list(range(11))
            if a == A[1]:
                p = [(i+3)%6 if i<6 else i for i in p]
            if b == B[1]:
                p = [(2-i)%6 if i<6 else 14-i if 6<=i<=8 else i for i in p]
            w = [0]*11
            for i,j in enumerate(p): w[j]=weights[i]
            assert sum(w)==29 and all(sum(w[v] for v in N)==10 for N in J)
    c = Counter()
    for k in range(2, 12):
        for S in combinations(range(11), k):
            if mtf(U, S):
                c[k] += 1
                if k == 9:
                    deleted = sorted(set(range(11))-set(S))
                    # Relabel andrasfai(2) as a cyclic C5: base edges step 2.
                    assert all(5<=v<10 for v in deleted) and deleted[1]-5 in andrasfai(2)[deleted[0]-5]
                if k == 10:
                    assert next(iter(set(range(11))-set(S))) in range(5, 10)
    assert [c[k] for k in range(2, 12)] == [20,55,45,41,51,15,5,5,5,1]
    # Standard cyclic order C5, so clones 0 and 1 have disjoint C5 neighborhoods.
    C5 = graph(5, [(i, (i+1)%5) for i in range(5)])
    U = myc(C5)
    M = myc(U)
    S = tuple(range(5))+(11+5,11+6,11+10,22)
    assert witness(M, S, 3)
    assert bad(M,1) is None and bad(M,2) is None
    for r in range(3, 101):
        G=andrasfai(r); n=len(G)
        support=[i for i in range(n) if (8*(i+1))//n > (8*i)//n]
        X=[support[i] for i in [0,1,3,4,6]]
        Y=[support[i]+n for i in [2,5,7]]
        assert witness(myc(G), X+Y+[2*n], 3)
    print('H: two cycles, four rooted extensions; all 2036 U supports of order >=2 checked; M(U) D2 and explicit D3 failure; 98 Andrasfai witnesses PASS')
    try:
        import networkx as nx
    except ImportError:
        return
    checked=0
    for a in nx.graph_atlas_g():
        n=len(a)
        if n<2: continue
        G=[set(a[v]) for v in range(n)]
        if not mtf(G): continue
        M=myc(G)
        assert mtf(M)
        d2=all(bad(G,m) is None for m in (1,2))
        assert d2 == all(bad(M,m) is None for m in (1,2))
        d3=all(bad(M,m) is None for m in (1,2,3))
        assert d3 == is_blowup_K2_C5(G)
        checked+=1
    print('NetworkX atlas: all',checked,'MTF graphs of orders 2..7, exact Mycielski D2/D3 checks PASS')


if __name__ == '__main__':
    main()
