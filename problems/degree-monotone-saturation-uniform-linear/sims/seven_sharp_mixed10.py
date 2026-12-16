"""Exact local charge bound for degree-four components in 7-saturated graphs.

Python 3 + NetworkX 3.6.1. All graph/profile loops are exhaustive. WL hashes
are only buckets; actual deduplication uses exact isomorphism. The proof of
all necessary screens and the single K2 refinement is in the companion note.
"""
from collections import defaultdict, Counter
from itertools import combinations, product
import networkx as nx

EXPECTED = (1,1,2,6,21,78,59,66,67,75,76,83,80,80,70,65,53,44,31,24,14,10,5,3,1,1)

def has_p7(g):
    a = [tuple(g[i]) for i in range(len(g))]
    def dfs(v, seen, length):
        if length == 7:
            return True
        return any(not (seen >> w & 1) and dfs(w, seen | (1 << w), length + 1)
                   for w in a[v])
    return any(dfs(i, 1 << i, 1) for i in range(len(g)))

def connected_quartic():
    gs = [nx.empty_graph(1)]
    for h in range(1, 27):
        yield gs
        if h == 26:
            break
        buckets = defaultdict(list)
        for g in gs:
            avail = [i for i in range(h) if g.degree(i) < 4]
            for k in range(1, min(4, len(avail)) + 1):
                for nbrs in combinations(avail, k):
                    q = g.copy()
                    q.add_node(h)
                    q.add_edges_from((h, i) for i in nbrs)
                    if has_p7(q):
                        continue
                    key = nx.weisfeiler_lehman_graph_hash(q, iterations=4)
                    if not any(nx.is_isomorphic(q, old) for old in buckets[key]):
                        buckets[key].append(q)
        gs = [g for bucket in buckets.values() for g in bucket]

def longest(g, deleted=-1):
    """T[i][j] = maximum simple i-j path order (zero if unreachable)."""
    n = len(g)
    a = [tuple(j for j in g[i] if j != deleted) for i in range(n)]
    T = [[0] * n for _ in range(n)]
    for i in range(n):
        if i == deleted:
            continue
        def dfs(v, seen, length):
            T[i][v] = max(T[i][v], length)
            for w in a[v]:
                if not (seen >> w & 1):
                    dfs(w, seen | (1 << w), length + 1)
        dfs(i, 1 << i, 1)
    return T

def prefix(q, T, j):
    return max((q[i] + T[i][j] for i in range(len(q)) if T[i][j]), default=0)

def hh_screen(g, Z, q, interior):
    return all(g.has_edge(u, v) or prefix(q, Z[v], u) >= 6
               or prefix(q, Z[u], v) >= 6 for u, v in combinations(interior, 2))

def main():
    counts = []
    closed_hh = closed_strong = weak_gap = 0
    profiles = survivors = singleton_exceptions = k2_exceptions = 0
    hist = Counter()
    for n, gs in enumerate(connected_quartic(), 1):
        counts.append(len(gs))
        local = Counter()
        for g in gs:
            E = g.number_of_edges()
            T = longest(g)
            Z = [longest(g, j) for j in range(n)]
            ell = [max(row) for row in T]
            # Closed component: no tail above degree 4.
            q0 = [6-ell[i] if g.degree(i) < 4 else 0 for i in range(n)]
            if hh_screen(g, Z, q0, range(n)):
                closed_hh += 1
                strong = all(prefix(q0, T, j) >= 6 for j in range(n))
                cap = sum((6 if 3 <= ell[i] <= 4 else 5 if ell[i] == 5 else 0)
                          * (4-g.degree(i)) for i in range(n))
                weak_gap = max(weak_gap, cap-14*E)
                if strong:
                    closed_strong += 1
                    assert n <= 4 and E == n*(n-1)//2 and cap <= 14*E
            # Open component. Relax positive attachment multiplicity to one,
            # keeping the maximum length tau of a monotone higher tail.
            choices = [range(7-ell[i]) if g.degree(i) < 4 else (0,) for i in range(n)]
            for tau in product(*choices):
                if not any(tau):
                    continue
                profiles += 1; local['profiles'] += 1
                bd = [t > 0 for t in tau]
                f = [4-g.degree(i)-int(bd[i]) for i in range(n)]
                lam = [max(T[i][j]+tau[j] for j in range(n)) for i in range(n)]
                assert max(lam) <= 6
                q = [6-lam[i] if f[i] else 0 for i in range(n)]
                interior = [i for i in range(n) if not bd[i]]
                if any(prefix(q, T, j) < 6 for j in interior):
                    continue
                if not hh_screen(g, Z, q, interior):
                    continue
                survivors += 1; local['survivors'] += 1
                cap = 0
                for i in range(n):
                    cheap = (12 if bd[i] else 6) if 3 <= lam[i] <= 4 and prefix(q,T,i) >= 5 else 0
                    direct = 5 if 4 <= lam[i] <= 5 else 0
                    cap += f[i] * max(cheap,direct)
                budget = 14*(E+sum(bd))
                gap = cap-budget
                if gap > 0:
                    hist[(n, tuple(tau), gap)] += 1
                    if n == 1:
                        assert tau in ((3,), (4,)) and gap == 1
                        singleton_exceptions += 1
                    else:
                        # Both endpoints of K2 are boundary vertices, tau=1,
                        # f=2 and lambda=3. If both have a charged cheap root,
                        # each needs q=3 to support the other's five-prefix;
                        # hence reserve one slot at each, reducing cap to 24.
                        # If only one has charged cheap roots, cap <=24 too.
                        assert n == 2 and E == 1 and tau == (1,1) and gap == 6
                        assert f == [2,2] and lam == [3,3] and q == [3,3]
                        assert 24 <= budget
                        k2_exceptions += 1
        print('order', n, 'graphs', len(gs), 'profiles', local['profiles'],
              'survivors', local['survivors'], flush=True)
    print('graph counts', counts, 'total', sum(counts), flush=True)
    print('closed HH',closed_hh,'strong',closed_strong,'maximum weak gap',weak_gap,flush=True)
    print('open profiles',profiles,'survivors',survivors,'exceptions',dict(hist),flush=True)
    assert tuple(counts) == EXPECTED and sum(counts) == 1016
    assert (closed_hh, closed_strong, weak_gap) == (10,4,16)
    assert (profiles, survivors, singleton_exceptions, k2_exceptions) == (187556,1141,2,1)
    print('PASS: all nontrivial open blocks fit 14 per anomaly edge; singleton overflow <=1.',flush=True)

if __name__ == '__main__':
    main()
