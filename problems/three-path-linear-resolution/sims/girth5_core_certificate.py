#!/usr/bin/env python3
"""Exact certificate for girth >= 5, induced-2P3-free, min-degree >=2 cores.
Python 3.10+, no third-party packages.  Pentagons are fixed labelled roots.
Every accepted graph is independently checked and matched to a graph6 representative.
All boundary ranks are certified by integer unit elimination, valid over any field.
"""
from collections import Counter
from itertools import combinations, product


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def edge(adj, a, b):
    adj[a] ^= 1 << b
    adj[b] ^= 1 << a


def graph6(s):
    n = ord(s[0]) - 63
    assert 0 <= n < 63
    data = [(ord(c) - 63) >> k & 1 for c in s[1:] for k in range(5, -1, -1)]
    adj = [0] * n
    k = 0
    for j in range(1, n):
        for i in range(j):
            if data[k]:
                edge(adj, i, j)
            k += 1
    assert len(data) >= k and not any(data[k:])
    return tuple(adj)


def girth5(adj):
    for v, N in enumerate(adj):
        for a, b in combinations(vertices(N), 2):
            if adj[a] >> b & 1 or (adj[a] & adj[b]) != 1 << v:
                return False
    return True


def dissociated(adj, mask):
    return all((adj[v] & mask).bit_count() <= 1 for v in vertices(mask))


def no_2p3(adj):
    allv = (1 << len(adj)) - 1
    for v, N in enumerate(adj):
        for a, b in combinations(vertices(N), 2):
            # This routine is called only on triangle-free graphs.
            anti = allv & ~((1 << v) | (1 << a) | (1 << b) | N | adj[a] | adj[b])
            if not dissociated(adj, anti):
                return False
    return True


def independent_validation(adj):
    n = len(adj)
    assert all(x.bit_count() >= 2 for x in adj)
    assert all(not (x >> i & 1) for i, x in enumerate(adj))
    assert all((adj[i] >> j & 1) == (adj[j] >> i & 1) for i in range(n) for j in range(n))
    assert all(sum(adj[i] >> j & 1 for i, j in combinations(T, 2)) != 3
               for T in combinations(range(n), 3))
    assert all((adj[i] & adj[j]).bit_count() <= 1 for i, j in combinations(range(n), 2))
    paths = []
    for T in combinations(range(n), 3):
        if sum(adj[i] >> j & 1 for i, j in combinations(T, 2)) == 2:
            mask = sum(1 << v for v in T)
            closed = mask
            for v in T:
                closed |= adj[v]
            paths.append((mask, closed))
    assert all(a & d for (a, _), (_, d) in combinations(paths, 2))


def enumerate_cores():
    """Exhaustive rooted generation.  Never prune 2P3 on a partial edge set."""
    accepted = []
    base_count = 0
    for sizes in product(range(3), repeat=5):
        adj = [0] * (5 + sum(sizes))
        for i in range(5):
            edge(adj, i, (i + 1) % 5)
        S = []
        typ = {}
        nxt = 5
        for i, size in enumerate(sizes):
            group = tuple(range(nxt, nxt + size))
            nxt += size
            S.append(group)
            for v in group:
                typ[v] = i
                edge(adj, i, v)

        def ears(available):
            if not available:
                if all(N.bit_count() >= 2 for N in adj):
                    accepted.append(tuple(adj))
                return
            a, *rest = available
            if adj[a].bit_count() >= 2:
                ears(rest)
            for b in rest:
                if (typ[a] - typ[b]) % 5 not in (2, 3) or adj[a] >> b & 1:
                    continue
                e = len(adj)
                adj.append(0)
                edge(adj, e, a)
                edge(adj, e, b)
                if girth5(adj) and no_2p3(adj):
                    ears([v for v in rest if v != b])
                edge(adj, e, a)
                edge(adj, e, b)
                adj.pop()

        def direct(k):
            nonlocal base_count
            if k == 5:
                if no_2p3(adj):
                    base_count += 1
                    ears(list(range(5, len(adj))))
                return
            # The five unordered pairs at cyclic distance two.
            A, B = S[k], S[(k + 2) % 5]

            def match(i, free):
                if i == len(A):
                    direct(k + 1)
                    return
                match(i + 1, free)
                a = A[i]
                for b in free:
                    edge(adj, a, b)
                    if girth5(adj):
                        match(i + 1, tuple(v for v in free if v != b))
                    edge(adj, a, b)

            match(0, B)

        direct(0)
    return accepted, base_count


def isomorphic(A, B):
    n = len(A)
    if n != len(B):
        return False
    def signatures(G):
        deg = [x.bit_count() for x in G]
        return [(deg[i], tuple(sorted(deg[j] for j in vertices(G[i])))) for i in range(n)]
    sa, sb = signatures(A), signatures(B)
    if Counter(sa) != Counter(sb):
        return False
    candidates = [[j for j in range(n) if sa[i] == sb[j]] for i in range(n)]
    order = sorted(range(n), key=lambda i: (len(candidates[i]), -sa[i][0]))
    image = {}
    def visit(k, used):
        if k == n:
            return True
        i = order[k]
        for j in candidates[i]:
            if used >> j & 1:
                continue
            if any((A[i] >> u & 1) != (B[j] >> v & 1) for u, v in image.items()):
                continue
            image[i] = j
            if visit(k + 1, used | 1 << j):
                return True
            del image[i]
        return False
    return visit(0, 0)


def induced(adj, chosen):
    return tuple(sum((adj[v] >> w & 1) << j for j, w in enumerate(chosen)) for v in chosen)


def has(adj, H):
    return any(isomorphic(induced(adj, T), H) for T in combinations(range(len(adj)), len(H)))


def from_edges(n, edges):
    adj = [0] * n
    for a, b in edges:
        edge(adj, a, b)
    return tuple(adj)


def cycle(n):
    return from_edges(n, [(i, (i + 1) % n) for i in range(n)])


def unit_rank(A, ncols):
    """Integer unimodular elimination; each nonzero pivot must be +/-1.
    A zero trailing block certifies rank over every field and Smith entries all 1.
    """
    m, n = len(A), ncols
    r = 0
    while r < min(m, n):
        p = next(((i, j) for i in range(r, m) for j in range(r, n)
                  if abs(A[i][j]) == 1), None)
        if p is None:
            assert all(A[i][j] == 0 for i in range(r, m) for j in range(r, n)), 'nonunit remainder'
            break
        i, j = p
        A[i], A[r] = A[r], A[i]
        for row in A:
            row[j], row[r] = row[r], row[j]
        for i in range(r + 1, m):
            q = A[i][r] * A[r][r]
            if q:
                for j in range(r + 1, n):
                    A[i][j] -= q * A[r][j]
                A[i][r] = 0
        r += 1
    return r


def homology(adj):
    n = len(adj)
    faces = [[] for _ in range(n + 1)]
    for s in range(1 << n):
        if dissociated(adj, s):
            faces[s.bit_count()].append(s)
    ranks = [0] * (n + 2)
    for k in range(1, n + 1):
        if not faces[k]:
            break
        pos = {s: i for i, s in enumerate(faces[k - 1])}
        A = [[0] * len(faces[k]) for _ in faces[k - 1]]
        for j, s in enumerate(faces[k]):
            for a, v in enumerate(vertices(s)):
                A[pos[s ^ 1 << v]][j] = (-1) ** a
        ranks[k] = unit_rank(A, len(faces[k]))
    betti = {k - 1: len(faces[k]) - ranks[k] - ranks[k + 1]
             for k in range(n + 1) if len(faces[k]) != ranks[k] + ranks[k + 1]}
    assert all(x > 0 for x in betti.values())
    return betti, tuple(map(len, faces)), tuple(ranks)


# graph6, rooted labelled multiplicity, expected nonzero reduced Betti numbers.
REPS = [
    ('Dhc', 1, {1: 1}),
    ('Fhc_W', 5, {2: 1}),
    ('Ghc_OK', 5, {3: 1}),
    ('Ghd?gW', 5, {2: 1}),
    ('Hhc_WOD', 30, {3: 1}),
    ('Hhc`?WI', 10, {3: 1}),
    ('Hhd?_WE', 10, {3: 1}),
    ('Hhd@?gM', 5, {}),
    ('Ihc`?WI?o', 80, {3: 1}),
    ('Ihd@?_M@O', 10, {}),
    ('IheA@GUAo', 1, {3: 1}),
    ('Jhc`?WI@GE?', 50, {}),
]


def main():
    graphs, base_count = enumerate_cores()
    assert base_count == 673
    assert len(graphs) == len(set(graphs)) == 212
    assert Counter(map(len, graphs)) == {5: 1, 7: 5, 8: 10, 9: 55, 10: 91, 11: 50}
    reps = [graph6(s) for s, _, _ in REPS]
    for i, j in combinations(range(len(reps)), 2):
        assert not isomorphic(reps[i], reps[j])
    counts = Counter()
    for G in graphs:
        independent_validation(G)
        matches = [i for i, H in enumerate(reps) if isomorphic(G, H)]
        assert len(matches) == 1
        counts[matches[0]] += 1
    C6, C7 = cycle(6), cycle(7)
    T3 = from_edges(8, [(0, a) for a in (2, 4, 6)] + [(a, a + 1) for a in (2, 4, 6)] + [(a, 1) for a in (3, 5, 7)])
    Petersen = from_edges(10, [(i, (i + 1) % 5) for i in range(5)] + [(i, i + 5) for i in range(5)] + [(i + 5, (i + 2) % 5 + 5) for i in range(5)])
    assert isomorphic(Petersen, graph6('IheA@GUAo'))
    assert homology(C6)[0] == {2: 1}
    assert homology(C7)[0] == {3: 1}
    assert homology(T3)[0] == {3: 1}
    assert homology(Petersen)[0] == {3: 1}
    assert not has(Petersen, C7) and not has(Petersen, T3)
    for i, (s, count, expected) in enumerate(REPS):
        G = reps[i]
        assert counts[i] == count
        b, f, r = homology(G)
        assert b == expected
        marks = tuple(has(G, H) for H in (C6, C7, T3, Petersen))
        assert all(k <= 3 for k in b)
        assert 3 not in b or any(marks[1:])
        print(s, count, b, marks, 'faces', f, 'ranks', r)
    print('PASS: 673 completed direct graphs, 212 rooted cores, 12 isomorphism classes; exact integral unit ranks.')


if __name__ == '__main__':
    main()
