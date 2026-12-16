#!/usr/bin/env python3
"""Exact structural checks for even near-mincuts with terminal-free mincut regions.
Run: python3 balanced-mincut-beads-agent40.py. No dependencies; not an MSO solver.
"""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random
import json

C = Counter()


def subsets(mask):
    s = mask
    while s:
        yield s
        s = (s - 1) & mask


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def graph(n, edges):
    w = [[0] * n for _ in range(n)]
    for u, v, a in edges:
        assert u != v and a > 0
        w[u][v] += a
        w[v][u] += a
    return w


def check(w):
    n = len(w)
    V = (1 << n) - 1
    deg = [sum(row) for row in w]
    nbr = [sum(1 << j for j, a in enumerate(row) if a) for row in w]
    d = [0] * (1 << n)
    for S in range(1, V):
        u = (S & -S).bit_length() - 1
        R = S ^ (1 << u)
        d[S] = d[R] + deg[u] - 2 * sum(w[u][v] for v in bits(R))
    lam = min(d[1:V])
    T = sum(1 << i for i in range(n) if deg[i] % 2)
    if lam < 4 or lam % 2 or not T:
        return False
    t, r = lam // 2, lam + 1
    mins = [S for S in range(1, V) if d[S] == lam]
    if any(S & T not in (0, T) for S in mins):
        return False
    root = T & -T
    near = [S for S in range(1, V) if not S & root and d[S] == r]
    if not near:
        return False
    def connected(S):
        assert S
        seen = S & -S
        while True:
            nxt = seen
            for u in bits(seen):
                nxt |= nbr[u] & S
            if nxt == seen:
                return seen == S
            seen = nxt
    def edge(A, B):
        assert not A & B
        return sum(w[u][v] for u in bits(A) for v in bits(B))
    assert all(connected(S) and connected(V ^ S) for S in mins + near)
    away = [S for S in mins if not S & T]
    regions = [S for S in away if not any(S != M and S & M == S for M in away)]
    assert regions and all(not A & B for A, B in combinations(regions, 2))
    assert all(sum(S & M == S for M in regions) == 1 for S in away)
    C['graphs'] += 1
    C['mincuts_unoriented'] += len(mins) // 2
    C['near_cuts'] += len(near)
    C['regions'] += len(regions)
    C['nontrivial_regions'] += sum(M.bit_count() > 1 for M in regions)
    region_beads = {}
    for M in regions:
        out = V ^ M
        first = next(u for u in bits(M) if nbr[u] & out)
        cuts = []
        for X in subsets(M):
            if X == M:
                continue
            p = edge(X, out)
            c = edge(X, M ^ X)
            assert c >= max(p, lam - p)
            C['internal_cut_inequalities'] += 1
            if c == t and X & (1 << first):
                assert p == t and d[X] == d[M ^ X] == lam
                cuts.append(X)
        cuts.sort(key=int.bit_count)
        assert all(A & B == A and A != B for A, B in zip(cuts, cuts[1:]))
        if cuts:
            ports = [u for u in bits(M) if nbr[u] & out]
            assert all(all(bool(X & (1 << u)) == bool(cuts[0] & (1 << u)) for u in ports) for X in cuts)
        prefix = [0] + cuts + [M]
        beads = [a ^ b for a, b in zip(prefix, prefix[1:])]
        region_beads[M] = beads
        assert all(connected(B) and d[B] == lam for B in beads)
        for i, j in combinations(range(len(beads)), 2):
            assert edge(beads[i], beads[j]) == (t if j == i + 1 else 0)
        if len(beads) > 1:
            assert edge(beads[0], out) == edge(beads[-1], out) == t
            assert all(edge(B, out) == 0 for B in beads[1:-1])
        C['beads'] += len(beads)
        C['multi_bead_regions'] += len(beads) > 1
        C['max_beads'] = max(C['max_beads'], len(beads))
        C['max_bead_vertices'] = max(C['max_bead_vertices'], *(B.bit_count() for B in beads))
        for S in near:
            X = S & M
            if X not in (0, M):
                assert X in cuts or (M ^ X) in cuts
                assert edge(X, out ^ (S & out)) == edge(M ^ X, S & out) == 0
                assert d[S | M] == d[S & out] == r
                C['split_region_near_cuts'] += 1
    traces = defaultdict(list)
    for S in near:
        traces[S & T].append(S)
    L, U, Z = {}, {}, {}
    for A, fam in traces.items():
        lo, hi = V, 0
        for S in fam:
            lo &= S
            hi |= S
        assert lo in fam and hi in fam
        assert all(S & R in (0, R) for S in (lo, hi) for R in regions)
        L[A], U[A], Z[A] = lo, hi, hi ^ lo
        classes = defaultdict(int)
        for v in bits(Z[A]):
            classes[tuple(bool(S & (1 << v)) for S in fam)] |= 1 << v
        pos = list(classes)
        def comparable(a, b):
            return all(not x or y for x, y in zip(a, b)) or all(not y or x for x, y in zip(a, b))
        assert all(any(comparable(a, b) for a, b in combinations(triple, 2)) for triple in combinations(pos, 3))
        assert all(d[B] >= lam and d[B] <= 2 * r for B in classes.values())
        C['trace_classes'] += len(classes)
    C['traces'] += len(traces)
    shared = defaultdict(set)
    used_by = defaultdict(list)
    for A, B in combinations(traces, 2):
        if A & B:
            assert A & B in (A, B)
            if A & B == B:
                A, B = B, A
            assert L[A] & L[B] == L[A] and U[A] & U[B] == U[A]
            D = U[A] & (V ^ L[B])
            assert D == Z[A] & Z[B]
            if D:
                assert D in regions
                assert edge(D, U[A] & L[B]) == edge(D, V ^ (U[A] | L[B])) == t
                assert edge(D, L[B] & (V ^ U[A])) == 0
                C['nested_shared_pairs'] += 1
        else:
            assert not L[A] & U[B] and not L[B] & U[A]
            D = U[A] & U[B]
            assert D == Z[A] & Z[B]
            if D:
                assert D in regions
                assert edge(D, U[A] ^ D) == edge(D, U[B] ^ D) == t
                assert edge(D, V ^ (U[A] | U[B])) == 0
                C['disjoint_shared_pairs'] += 1
        if D:
            shared[A].add(D)
            shared[B].add(D)
    for A in traces:
        assert len(shared[A]) <= 4
        for M in regions:
            if Z[A] & M:
                assert Z[A] & M == M
                used_by[M].append(A)
    for M, ats in used_by.items():
        C['max_zone_uses_per_region'] = max(C['max_zone_uses_per_region'], len(ats))
        assert not any(all(not A & B for A, B in combinations(triple, 2)) for triple in combinations(ats, 3))
        if len(ats) > 1:
            split = [any(S & M not in (0, M) for S in traces[A]) for A in ats]
            assert all(split) or not any(split)
            if all(split):
                for A in ats:
                    parts = {S & M for S in traces[A]}
                    assert len(parts) == len(region_beads[M]) + 1
                C['shared_split_regions'] += 1
    parent = {A: min((B for B in traces if A != B and A & B == A), key=int.bit_count, default=T) for A in traces}
    for P in [T] + list(traces):
        children = [A for A in traces if parent[A] == P]
        LP = V if P == T else L[P]
        exceptional = {U[A] & (V ^ LP) for A in children} - {0}
        assert len(exceptional) <= 2 and exceptional <= set(regions)
        for A in children:
            for B in children:
                assert not Z[A] & L[B]
            if P != T:
                assert (Z[A] & (V ^ LP)) in exceptional | {0}
        for M in exceptional:
            assert edge(M, LP) >= t
        for v in range(n):
            assert sum(bool(U[A] & (1 << v)) for A in children) <= 2
        C['exceptional_regions'] += len(exceptional)
    # Contract only for cut analysis, retaining every original vertex in egg graph.
    blocks = [B for M in regions for B in region_beads[M]]
    union = 0
    for M in regions:
        union |= M
    blocks += [1 << u for u in bits(V ^ union)]
    assert sum(B.bit_count() for B in blocks) == n
    qn = len(blocks)
    qw = graph(qn, [(i, j, edge(B, D)) for (i, B), (j, D) in combinations(enumerate(blocks), 2) if edge(B, D)])
    qT = sum(1 << i for i, B in enumerate(blocks) if B & T)
    assert qT == sum(1 << i for i, row in enumerate(qw) if sum(row) % 2)
    qroot = qT & -qT
    # The qroot can be a different terminal; compare both orientations.
    qnear = set()
    qmin = lam + r
    for mask in range(1, (1 << qn) - 1):
        c = sum(qw[i][j] for i in bits(mask) for j in bits(((1 << qn) - 1) ^ mask))
        qmin = min(qmin, c)
        if c == r:
            lift = sum(blocks[i] for i in bits(mask))
            qnear.add(lift if not lift & root else V ^ lift)
    assert qmin == lam and qnear == set(near)
    C['quotient_near_cuts'] += len(qnear)
    C['max_vertices'] = max(C['max_vertices'], n)
    return True


def pair_family(t, lengths, expand=False):
    # Odd terminals a,b in each pair; root z and leaf w. The t-route is
    # replaced by a terminal-free lambda-mincut chain shared by two traces.
    edges = [(0, 1, 2 * t + 1)]
    n = 2
    for length in lengths:
        a, b = n, n + 1
        n += 2
        edges += [(0, a, t + 1), (0, b, t + 1)]
        prev = a
        for j in range(length):
            v = n
            n += 1
            edges.append((prev, v, t))
            prev = v
            if expand:
                edges.append((v, n, 2 * t))  # mincut limb in one bead
                n += 1
        edges.append((prev, b, t))
    return graph(n, edges)


def nested_family(t, length, route, expand=False):
    # A cycle with one t-link and all other links t+1. Odd r-leaves
    # at path interiors create nested terminal traces sharing the t-route.
    n = length + 1
    edges = [(i, i + 1, t + 1) for i in range(length)]
    for i in range(1, length):
        edges.append((i, n, 2 * t + 1))
        n += 1
    prev = 0
    for j in range(route):
        v = n
        n += 1
        edges.append((prev, v, t))
        prev = v
        if expand:
            edges.append((v, n, 2 * t))
            n += 1
    edges.append((prev, length, t))
    return graph(n, edges)


def main():
    rng = Random(40061201)
    for t in (2, 3, 4, 5):
        for length in (1, 2, 3, 4):
            assert check(pair_family(t, [length]))
            assert check(pair_family(t, [length], True))
        for lengths in ([1, 1], [1, 2], [2, 2], [1, 1, 1]):
            assert check(pair_family(t, lengths))
        for length in (2, 3, 4, 5):
            for route in (1, 2, 3):
                assert check(nested_family(t, length, route))
                if length <= 3:
                    assert check(nested_family(t, length, route, True))
    for _ in range(1400):
        n = rng.randrange(4, 10)
        edges = [(i, j, rng.randrange(1, 5)) for i, j in combinations(range(n), 2) if rng.random() < 0.53]
        check(graph(n, edges))
    assert C['nontrivial_regions'] and C['multi_bead_regions'] and C['shared_split_regions']
    assert C['nested_shared_pairs'] and C['disjoint_shared_pairs'] and C['max_bead_vertices'] >= 2
    print(json.dumps(dict(sorted(C.items())), indent=2))


if __name__ == '__main__':
    main()
