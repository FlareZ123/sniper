#!/usr/bin/env python3
"""Exact boundary games for the 18 balanced oriented subdivided-K4 cell types."""
from collections import Counter
from itertools import combinations, permutations, product

E = tuple(combinations(range(4), 2))
PERMS = [tuple(E.index(tuple(sorted((p[a], p[b])))) for a, b in E)
         for p in permutations(range(4))]


def matchings(a):
    if not a:
        yield ()
        return
    x, *rest = a
    for i, y in enumerate(rest):
        for z in matchings(rest[:i] + rest[i+1:]):
            yield tuple(sorted(((x, y),) + z))


def canon(M, O):
    return min((tuple(sorted(tuple(sorted((p[x], p[y]))) for x, y in M)),
                tuple(sorted(p[x] for x in O))) for p in PERMS)


def cell_types():
    C = set()
    for m in range(4):
        for A in combinations(range(6), 2*m):
            for M in matchings(list(A)):
                for O in combinations([i for i in range(6) if i not in A], 3-m):
                    C.add(canon(M, O))
    assert Counter(len(M) for M, O in C) == {0: 3, 1: 6, 2: 6, 3: 3}
    return C


def boundary_table(M, O):
    n = 13
    adj = [set() for _ in range(n)]
    def add(a, b):
        adj[a].add(b)
        adj[b].add(a)
    for i, (a, b) in enumerate(E, 4):
        add(i, a)
        add(i, b)
    for p, (x, y) in enumerate(M, 10):
        add(p, 4+x)
        add(p, 4+y)
    for p, x in enumerate(O, 10+len(M)):
        add(p, 4+x)
    P = tuple(i for i in range(n) if len(adj[i]) < 3)
    N = [sum(1 << j for j in a | {i}) for i, a in enumerate(adj)]
    F = (1 << n) - 1
    val = [0] * (F+1)
    for U in range(1, F+1):
        best = n
        for u in range(n):
            if U >> u & 1:
                worst = max(val[U & ~N[x]] for x in adj[u] | {u})
                if u in P:
                    worst = max(worst, val[U & ~(1 << u)])
                best = min(best, 1+worst)
        val[U] = best
    H = Counter()
    for pat in product(range(3), repeat=len(P)):
        U = F
        for p, t in zip(P, pat):
            U &= ~(N[p] if t == 2 else (1 << p) if t == 1 else 0)
        H[val[U]] += 1
    return val[F], H


def main():
    C = cell_types()
    bad = {(((0, 1),), (4, 5)), (((0, 5),), (1, 4))}
    all_bad = set()
    for M, O in sorted(C, key=lambda z: (len(z[0]), z)):
        full, H = boundary_table(M, O)
        assert max(H) <= 8
        if len(M) == 1 and max(H) == 8:
            all_bad.add((M, O))
        if len(M) >= 2:
            assert max(H) <= 7
        if not M and O in {(0, 1, 2), (0, 1, 3)}:
            assert max(H) == 8 and H[8] == 1 and full == 8
        print(M, O, full, max(H), dict(sorted(H.items())))
    assert all_bad == bad
    # The prescribed transition pairs at degree-four cores make every
    # locally permitted outgoing set good, including under relabeling.
    for M, pair_groups in [(((0, 1),), ((4, 5), (2, 3))),
                           (((0, 5),), ((1, 4), (2, 3)))]:
        for O in product(*pair_groups):
            assert canon(M, O) not in bad
    # At degree-six cores opposite-edge transition pairs force star or triangle.
    for O in product((0, 5), (1, 4), (2, 3)):
        assert canon((), O)[1] in {(0, 1, 2), (0, 1, 3)}
    print('PASS: all 18 cell types, orientation constraints, and boundary states')


if __name__ == '__main__':
    main()
