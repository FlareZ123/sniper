#!/usr/bin/env python3
"""Exact equality-core diagnostic for alternating-chord entropy.

No numerical eigenvalues. The accompanying proof characterizes equality by
closed balanced states and excludes them for all odd t >= 5.
"""
from itertools import combinations
from collections import defaultdict, Counter


def equality_core(palette):
    p = tuple(palette)
    t = len(p)
    assert t >= 3 and t % 2 == 1 and len(set(p)) == t
    m = (t - 1) // 2
    P = set(p)
    states = [(i, a, b) for i in range(2) for a in p for b in p if a != b]
    out = {}
    inc = defaultdict(set)
    for i, a, b in states:
        x = i, a, b
        out[x] = {(1-i, b, c) for c in p if c != b
                  and ((a-b+c in P) == (i == 0))}
        for y in out[x]:
            inc[y].add(x)
    assert all(len(out[x]) + len(inc[x]) == 2*m for x in states)
    core = {x for x in states if len(out[x]) == len(inc[x]) == m}
    initial = len(core)
    rounds = 0
    while True:
        keep = {x for x in core if out[x] <= core and inc[x] <= core}
        if keep == core:
            break
        core = keep
        rounds += 1
    assert all((1-i,b,a) in core for i,a,b in core)
    return core, initial, rounds


def census(maxvalue=15, sizes=(3,5,7,9)):
    for t in sizes:
        stats = Counter()
        for tail in combinations(range(1,maxvalue+1),t-1):
            p = (0,) + tail
            core, initial, rounds = equality_core(p)
            stats['palettes'] += 1
            stats['nonempty'] += bool(core)
            stats['balanced'] += bool(initial)
            stats['max_rounds'] = max(stats['max_rounds'],rounds)
            if t == 3:
                assert bool(core) == (p[1]-p[0] == p[2]-p[1]), p
            else:
                assert not core, (p,core)
        print(t, dict(stats), flush=True)

if __name__ == '__main__':
    census()
