#!/usr/bin/env python3
"""Independent literal PSD closure and certificate pullback replay.

Python 3.10+; optional NetworkX for graph-atlas cases. No repository imports.
The finite checks are not a proof of the singleton circuit conjecture.
"""
from itertools import combinations


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def graph(n, edges):
    adj = [0] * n
    for u, v in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return adj


def components(mask, adj):
    while mask:
        comp = mask & -mask
        todo = comp
        while todo:
            nbr = 0
            for u in bits(todo):
                nbr |= adj[u]
            todo = nbr & mask & ~comp
            comp |= todo
        yield comp
        mask ^= comp


def closure(seed, adj):
    full = (1 << len(adj)) - 1
    while True:
        new = seed
        for comp in components(full ^ seed, adj):
            for u in bits(seed):
                nbr = adj[u] & comp
                if nbr and not nbr & (nbr - 1):
                    new |= nbr
        if new == seed:
            return seed
        seed = new


def matroid(adj):
    """Return direct PSD closure, primal rank, dual rank, all cyclic masks.
    Check closure exchange at all seed masks; no fort-free rank recursion.
    """
    n = len(adj)
    full = (1 << n) - 1
    cl = [closure(s, adj) for s in range(full + 1)]
    for s, c in enumerate(cl):
        for x in bits(full ^ c):
            cx = cl[s | 1 << x]
            for y in bits(cx & ~c):
                if not cl[s | 1 << y] >> x & 1:
                    return None
    rank = [0] * (full + 1)
    for s in range(1, full + 1):
        b = s & -s
        rank[s] = rank[s ^ b] + int(not cl[s ^ b] & b)
    dual = [s.bit_count() + rank[full ^ s] - rank[full] for s in range(full + 1)]
    cyclic = [s for s in range(full + 1) if cl[full ^ s] == full ^ s]
    for s in cyclic:
        assert all(dual[s ^ (1 << u)] == dual[s] for u in bits(s))
    return cl, rank, dual, cyclic


def edges(adj):
    return [(u, v) for u, a in enumerate(adj) for v in bits(a) if u < v]


def subdiv(adj, e):
    n = len(adj)
    return graph(n + 1, [f for f in edges(adj) if f != e] + [(e[0], n), (e[1], n)])


def connected_after(adj, A, I):
    work = list(adj)
    for u, v in I:
        work[u] &= ~(1 << v)
        work[v] &= ~(1 << u)
    comps = list(components(A, work))
    return all(any(c >> u & 1 and c >> v & 1 for c in comps) for u, v in I)


def endpoints(I):
    return sum(1 << x for x in set(v for e in I for v in e))


def witnesses(adj, mat, e):
    _, _, r, cyclic = mat
    X = endpoints([e])
    for A in cyclic:
        if A & X == X and r[A] - r[A ^ X] == 1 and connected_after(adj, A, [e]):
            yield A


def pullback(adj, old, partial, e, B):
    """A positive once-subdivided partial base, bad next singleton witness B.
    Recover a literal original witness by the Rado minimizer.
    """
    n = len(adj)
    full = (1 << n) - 1
    A = B & full
    S = full ^ A
    cl, primal, dual, cyclic = old
    assert A in cyclic
    J = [f for k, f in enumerate(partial) if endpoints([f]) & A == endpoints([f])
         and not B >> (n + k) & 1]
    assert connected_after(adj, A, J + [e])
    for k in range(len(J) + 1):
        for K in combinations(J, k):
            I = list(K) + [e]
            X = endpoints(I)
            if primal[S | X] - primal[S] <= len(I):
                assert dual[A] - dual[A ^ X] >= X.bit_count() - len(I)
                assert connected_after(adj, A, I)
                return A, I
    raise AssertionError('missing Rado minimizer')


def contraction_counterexample():
    es = [(0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),(2,3),(2,4),
          (2,5),(2,6),(2,8),(3,4),(3,6),(3,10),(4,5),(4,6),(4,11),
          (5,7),(6,9),(7,10)]
    adj = graph(12, es)
    n = len(adj)
    full = (1 << n) - 1
    assert len(list(components(full, adj))) == 1
    assert all(len(list(components(full ^ (1 << i), adj))) == 1 for i in range(n))
    assert len({adj[i] | 1 << i for i in range(n)}) == n
    mat = matroid(adj)
    assert mat is not None
    cl, primal, r, cyc = mat
    K, P, Q = (sum(1 << x for x in S) for S in
               [{0,2,6,8,9},{1,4,11},{3,5,7,10}])
    assert (K | P | Q) == full and not (K & P or K & Q or P & Q)
    assert K in cyc and len(list(components(K, adj))) == 1
    assert (r[full], r[K], r[K | P], r[K | Q], r[K | 2], r[K | 8]) == (7,4,5,6,5,5)
    assert adj[1] >> 3 & 1 and adj[1] & adj[3] & K
    assert any(A.bit_count() == r[A] + 1 for A in witnesses(adj, mat, (1,3)))
    print('12-vertex contraction shortcut counterexample PASS: 4096 literal closure masks, dual ranks 7,4,5,6,5,5')


def atlas():
    import networkx as nx
    positives = singleton_checks = pullbacks = circuit_cross = genuine_rank3 = 0
    for g in nx.graph_atlas_g():
        if len(g) < 3 or not nx.is_biconnected(g):
            continue
        adj = graph(len(g), g.edges())
        old = matroid(adj)
        if old is None:
            continue
        positives += 1
        _, _, r, cyc = old
        d = r[-1]
        for e in edges(adj):
            X = endpoints([e])
            ws = list(witnesses(adj, old, e))
            H = subdiv(adj, e)
            M = matroid(H)
            assert (M is None) == bool(ws)
            singleton_checks += 1
            u,v = e
            if ws and (adj[u] | 1 << u) != (adj[v] | 1 << v):
                assert any(A.bit_count() == r[A] + 1 for A in ws)
                circuit_cross += 1
                if d <= 3:
                    for A in ws:
                        reps = {}
                        for w in bits(A ^ X):
                            reps.setdefault(adj[w] | 1 << w,w)
                        W = sum(1 << w for w in reps.values())
                        if r[W] < W.bit_count():
                            assert any(C & A == C and C.bit_count() <= 4 and
                                       C.bit_count() == r[C] + 1 for C in ws)
                            genuine_rank3 += 1
            if M is None:
                continue
            for f in edges(adj):
                if f == e:
                    continue
                for B in witnesses(H, M, f):
                    pullback(adj, old, [e], f, B)
                    pullbacks += 1
    print('atlas positives', positives, 'singleton decisions', singleton_checks,
          'cross circuit positives', circuit_cross, 'rank<=3 genuine-core reductions', genuine_rank3,
          'literal pullbacks', pullbacks, 'PASS')


if __name__ == '__main__':
    contraction_counterexample()
    atlas()
