#!/usr/bin/env python3
"""Exhaustive integer check of the five-label matching obstruction.
No external libraries; the potential was discovered by LP, but the
checker uses neither a solver nor numerical arithmetic.
"""
from itertools import product

TABLE = {10: -2, 26: -1, 42: -6, 43: -4, 61: 2, 69: 4,
         75: -1, 85: 8, 89: 4, 139: -2, 171: -6}


def pack(states):
    return sum(s * 4**i for i, s in enumerate(states))


def canon_face(s):
    return min(pack(s), pack((s[0], s[2], s[1], s[3])))


def swap(s):
    return 2 * (s & 1) + (s >> 1)


def potential(s):
    rev = tuple(swap(v) for v in reversed(s))
    return TABLE.get(canon_face(s), 0) - TABLE.get(canon_face(rev), 0)


def check():
    cube = list(product(range(2), repeat=3))
    idx = {u: i for i, u in enumerate(cube)}
    targets = [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 1)]
    edges = []
    for i, u in enumerate(cube):
        for f in targets:
            v = tuple(a+b for a, b in zip(u, f))
            if v in idx:
                edges.append((i, idx[v]))
    faces = [([i for i, u in enumerate(cube) if u[j] == 0],
              [i for i, u in enumerate(cube) if u[j] == 1]) for j in range(3)]
    assert len(edges) == 21
    valid = tight = 0
    min_slack = None
    for w in range(4**8):
        s = tuple((w // 4**i) % 4 for i in range(8))
        indeg, outdeg = [0]*8, [0]*8
        for i, j in edges:
            if (s[i] & 2) and (s[j] & 1):
                outdeg[i] += 1
                indeg[j] += 1
        if max(indeg + outdeg) > 1:
            continue
        valid += 1
        excess = sum((v & 1) + (v >> 1) - 1 for v in s)
        rhs = sum(potential(tuple(s[i] for i in lo)) -
                  potential(tuple(s[i] for i in hi)) for lo, hi in faces)
        slack = rhs - 6 * excess
        assert slack >= 0, (w, s, excess, rhs)
        min_slack = slack if min_slack is None else min(min_slack, slack)
        tight += slack == 0
    assert valid == 9375
    print(f'PASS: {4**8} words, {valid} legal, {tight} tight, minimum slack {min_slack}')


if __name__ == '__main__':
    check()
