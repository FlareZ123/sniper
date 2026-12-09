#!/usr/bin/env python3
"""Exact diagnostics for the polarity-subdivision theorem (no dependencies)."""
from itertools import combinations, product

P = tuple(range(1, 8))
ECLASS = (1, 2, 4)
HC = 7
DCLASS = (3, 5, 6)
LINES = ({1, 2, 3}, {1, 4, 5}, {2, 4, 6}, {3, 5, 6})


def q2_dot(x, y):
    return (x & y).bit_count() & 1


def mask_rank(pmask):
    classes = {p for p in P if pmask >> p & 1}
    if len(classes) <= 2:
        return len(classes)
    return 2 if any(classes <= line for line in LINES) else 3


RANK = [mask_rank(s) for s in range(256)]


def bits(mask):
    while mask:
        x = mask & -mask
        yield x.bit_length() - 1
        mask ^= x


def components(A, adj):
    count = 0
    while A:
        count += 1
        frontier = A & -A
        A ^= frontier
        while frontier:
            reach = 0
            for u in bits(frontier):
                reach |= adj[u]
            frontier = reach & A
            A ^= frontier
    return count


def base_graph(m):
    vs = [p for p, k in zip(P, m) for _ in range(k)]
    adj = [0] * len(vs)
    F = []
    for i, j in combinations(range(len(vs)), 2):
        u, v = vs[i], vs[j]
        if u == v or q2_dot(u, v):
            adj[i] |= 1 << j
            adj[j] |= 1 << i
            if {u, v} in ({1, 7}, {2, 7}, {4, 7}):
                F.append((i, j))
    return vs, adj, F


def check_q2_patterns():
    npat = nfort = ntests = npairs = 0
    for m in product((1, 2), repeat=7):
        if any(m[a - 1] > 1 and m[b - 1] > 1 and not q2_dot(a, b)
               for a in DCLASS for b in (*ECLASS, HC)):
            continue
        npat += 1
        vs, adj, F = base_graph(m)
        n = len(vs)
        pmask = [0] * (1 << n)
        for A in range(1, 1 << n):
            lsb = A & -A
            pmask[A] = pmask[A ^ lsb] | (1 << vs[lsb.bit_length() - 1])
        rank = [RANK[s] for s in pmask]
        bad_pairs = set()
        for A in range(1, 1 << n):
            ra = rank[A]
            if any(rank[A ^ (1 << i)] != ra for i in bits(A)):
                continue
            nfort += 1
            inA = [e for e in F if all(A >> i & 1 for i in e)]
            if not inA:
                continue
            ca = components(A, adj)
            upto = len(inA) if m[-1] == 1 else min(2, len(inA))
            for k in range(1, upto + 1):
                for I in combinations(inA, k):
                    ntests += 1
                    vertices = 0
                    reduced = adj[:]
                    for i, j in I:
                        vertices |= (1 << i) | (1 << j)
                        reduced[i] ^= 1 << j
                        reduced[j] ^= 1 << i
                    endpoint_rank = vertices.bit_count() - ra + rank[A ^ vertices]
                    if endpoint_rank <= k and components(A, reduced) == ca:
                        assert m[-1] > 1 and k == 2, (m, A, I)
                        bad_pairs.add(I)
        if m[-1] == 2:
            assert bad_pairs == set(combinations(F, 2)), (m, bad_pairs)
            npairs += len(bad_pairs)
    print('q=2 permitted multiplicity patterns', npat, 'cyclic residuals', nfort,
          'rank/deletion tests', ntests, 'forbidden pairs witnessed', npairs)


def subdivide(adj, F):
    adj = adj[:]
    for i, j in F:
        k = len(adj)
        adj[i] ^= (1 << j) | (1 << k)
        adj[j] ^= (1 << i) | (1 << k)
        adj.append((1 << i) | (1 << j))
    return adj


def closure(A, adj):
    n = len(adj)
    V = (1 << n) - 1
    while True:
        white = V ^ A
        remaining = white
        new = 0
        while remaining:
            C = remaining & -remaining
            frontier = C
            while frontier:
                reach = 0
                for u in bits(frontier):
                    reach |= adj[u]
                frontier = reach & white & ~C
                C |= frontier
            remaining ^= C
            for u in bits(A):
                hit = adj[u] & C
                if hit and hit & (hit - 1) == 0:
                    new |= hit
        if not new:
            return A
        A |= new


def literal_matroid(adj):
    n = len(adj)
    V = (1 << n) - 1
    cl = [closure(A, adj) for A in range(1 << n)]
    for A in range(1 << n):
        for x in bits(V ^ cl[A]):
            for y in bits(cl[A | (1 << x)] & ~cl[A]):
                if not cl[A | (1 << y)] >> x & 1:
                    return False
    return True


def check_literal():
    total = 0
    for m in [(1,) * 7, (2, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 2),
              (2, 1, 1, 1, 1, 1, 2), (1, 1, 2, 1, 1, 1, 1)]:
        vs, adj, F = base_graph(m)
        if m[-1] == 1:
            supports = [I for k in range(len(F) + 1) for I in combinations(F, k)]
        else:
            supports = [(), *[(e,) for e in F], *list(combinations(F, 2))]
        for I in supports:
            assert literal_matroid(subdivide(adj, I)) == (m[-1] == 1 or len(I) <= 1), (m, I)
            total += 1
        # All other edge types, including true-twin edges, fail singly.
        for i, j in combinations(range(len(adj)), 2):
            if adj[i] >> j & 1 and (i, j) not in F:
                assert not literal_matroid(subdivide(adj, ((i, j),))), (m, i, j)
                total += 1
    print('independent literal PSD closure-exchange cases', total)


def check_prime_geometry(q):
    points = []
    for x in product(range(q), repeat=3):
        if not any(x):
            continue
        if next(v for v in x if v) == 1:
            points.append(x)
    n = len(points)
    def dot(u, v):
        return sum(a * b for a, b in zip(u, v)) % q
    def det(u, v, w):
        return (u[0] * (v[1] * w[2] - v[2] * w[1])
                - u[1] * (v[0] * w[2] - v[2] * w[0])
                + u[2] * (v[0] * w[1] - v[1] * w[0])) % q
    edges = 0
    for u, v in combinations(points, 2):
        if not dot(u, v):
            continue
        edges += 1
        x = next(x for x in points if det(u, v, x) and dot(u, x) and dot(v, x))
        y = next(y for y in points if det(u, v, y) and det(u, x, y) and det(v, x, y))
        assert len({u, v, x, y}) == 4
    for a in points:
        w = next(w for w in points if w != a and dot(a, w))
        line = [b for b in points if b != w and not dot(w, b)]
        assert len(line) >= 3 and a not in line and any(dot(a, b) for b in line)
    print('prime q', q, 'points', n, 'four-circuit edge witnesses', edges,
          'internal-class line witnesses', n)


if __name__ == '__main__':
    check_q2_patterns()
    check_literal()
    for q in (3, 5, 7):
        check_prime_geometry(q)
    print('PASS')
