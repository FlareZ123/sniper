#!/usr/bin/env python3
"""Exact synchronous complement-matching replay for the A12 triple theorem.
No external packages. Small exceptions r=3,4 are also checked by a literal
enumeration of all unordered perfect triple partitions. The general theorem
is analytic; replay for r>=5 is diagnostic only.
"""
from itertools import combinations
from functools import lru_cache


def triples(n):
    return [sum(1 << x for x in t) for t in combinations(range(n), 3)]


def encode(t):
    return sum(1 << x for x in t)


def source_schedule(r):
    assert r >= 3
    if r == 3:
        return [encode(t) for t in [
            (0,1,6), (2,3,7), (0,1,7), (0,1,8),
            (0,3,6), (0,5,6), (0,2,6), (0,6,7),
            (6,7,8), (0,2,4)]]
    # X_i=2i, Y_i=2i+1, H_i=2r+i (zero-based indexing).
    seq = [encode((2*i, 2*i+1, 2*r+i)) for i in range(r-1)]
    seq += [encode((0, 1, 2*r+j)) for j in range(1,r)]
    seq += [encode((2*i, 1, 2*r)) for i in range(1,r)]
    seq += [encode((2*(r-1), 2*(r-2), 2*r+1)),
            encode((2*r, 2*r+2, 0)),
            encode((2*r, 2*r+1, 2*r+2)), None]
    assert len(seq) == 3*r+1
    return seq


def replay_matching(r):
    n = 3*r
    V = triples(n)
    all_points = (1 << n)-1
    B = set()
    counts = []
    for source in source_schedule(r):
        by_point = [[] for _ in range(n)]
        for a in B:
            for i in range(n):
                if (a >> i) & 1:
                    by_point[i].append(a)
        @lru_cache(None)
        def pack(m):
            if not m:
                return True
            i = (m & -m).bit_length()-1
            return any(a & m == a and pack(m ^ a) for a in by_point[i])
        C = B | {a for a in V if a not in B and pack(all_points ^ a)}
        if source is not None:
            C.add(source)
        B = C
        counts.append(len(B))
    assert B == set(V), (r, len(B), len(V))
    return counts


def replay_literal(r):
    n = 3*r
    V = triples(n)
    ix = {a:i for i,a in enumerate(V)}
    by_point = [[a for a in V if a & (1 << i)] for i in range(n)]
    def partitions(m):
        if not m:
            yield ()
            return
        i = (m & -m).bit_length()-1
        for a in by_point[i]:
            if a & m == a:
                for rest in partitions(m ^ a):
                    yield (a,) + rest
    E = [sum(1 << ix[a] for a in p) for p in partitions((1 << n)-1)]
    B = 0
    counts = []
    for source in source_schedule(r):
        C = B
        for e in E:
            gap = e & ~B
            if gap and gap & (gap-1) == 0:
                C |= gap
        if source is not None:
            C |= 1 << ix[source]
        B = C
        counts.append(B.bit_count())
    assert B == (1 << len(V))-1
    return len(E), counts


if __name__ == '__main__':
    import sys
    cases = list(map(int, sys.argv[1:])) or [3,4,5,6,7]
    for r in cases:
        counts = replay_matching(r)
        if r <= 4:
            edges, other = replay_literal(r)
            assert other == counts
            print(f'r={r}: literal partitions={edges}; matching and literal agree')
        print(f'r={r}: round counts={counts}; PASS')
    print('PASS: all specified schedules complete by 3r+1')
