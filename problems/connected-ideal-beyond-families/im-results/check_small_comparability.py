"""Independent finite cross-check; Python 3 + NetworkX graph atlas."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations
import networkx as nx


def mask(vertices):
    return sum(1 << v for v in vertices)


def connected(A, S):
    seen = todo = S & -S
    while todo:
        x = todo & -todo
        todo ^= x
        new = A[x.bit_length() - 1] & S & ~seen
        seen |= new
        todo |= new
    return seen == S


@lru_cache(None)
def vd(F):
    # F consists of distinct equal-cardinality facets.
    if len(F) <= 1:
        return True
    V = 0
    for f in F:
        V |= f
    while V:
        v = V & -V
        V ^= v
        D = tuple(f for f in F if not f & v)
        L = tuple(sorted(f ^ v for f in F if f & v))
        if D and all(any(l & d == l for d in D) for l in L):
            if vd(D) and vd(L):
                return True
    return False


def comparability(A):
    # Every transitive orientation is acyclic and has a topological order.
    for order in permutations(range(len(A))):
        remaining = (1 << len(A)) - 1
        out = [0] * len(A)
        for v in order:
            remaining ^= 1 << v
            out[v] = A[v] & remaining
        ok = True
        for v in order:
            for w in order:
                if out[v] >> w & 1 and out[w] & ~out[v]:
                    ok = False
                    break
            if not ok:
                break
        if ok:
            return True
    return False


def induced_c6(G):
    for U in combinations(G, 6):
        H = G.subgraph(U)
        if all(d == 2 for _, d in H.degree()) and nx.is_connected(H):
            return True
    return False


def main():
    counts = Counter()
    graphs = Counter()
    for G in nx.graph_atlas_g():
        n = len(G)
        graphs[n] += 1
        A = [mask(G[v]) for v in range(n)]
        V = (1 << n) - 1
        for r in range(2, n + 1):
            S = [mask(U) for U in combinations(range(n), r) if connected(A, mask(U))]
            if len(S) <= 1:
                continue
            if any(not (s & t) and not any(A[v] & t for v in range(n) if s >> v & 1)
                   for s, t in combinations(S, 2)):
                continue
            counts[n, r, 'gapfree'] += 1
            if vd(tuple(sorted(V ^ s for s in S))):
                continue
            counts[n, r, 'nonVD'] += 1
            if not comparability(A):
                continue
            counts[n, r, 'comparability'] += 1
            assert r == 3 and induced_c6(G), (n, r, list(G.edges()))
    assert [graphs[n] for n in range(8)] == [1, 1, 2, 4, 11, 34, 156, 1044]
    assert counts[6, 3, 'comparability'] == 1
    assert counts[7, 3, 'comparability'] == 9
    print('NetworkX:', nx.__version__)
    print('Atlas counts:', sorted(graphs.items()))
    print('n r gapfree nonVD comparability_nonVD')
    for n, r in sorted({(n, r) for n, r, _ in counts}):
        print(n, r, *(counts[n, r, k] for k in ('gapfree', 'nonVD', 'comparability')))
    print('PASS: all gap-free comparability non-VD cases have r=3 and induced C6.')


if __name__ == '__main__':
    main()
