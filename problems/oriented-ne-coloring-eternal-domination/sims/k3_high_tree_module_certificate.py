#!/usr/bin/env python3
"""Exact local relaxation certificate for pure high/low degree-four orientations."""
from functools import lru_cache
from itertools import combinations_with_replacement
import argparse

@lru_cache(None)
def size(t):
    return 1 + sum(map(size, t))

@lru_cache(None)
def trees(n):
    if n == 1:
        return ((),)
    arr = sorted((t for k in range(1, n) for t in trees(k)), key=repr)
    return tuple(c for d in (1, 2, 3)
                 for c in combinations_with_replacement(arr, d)
                 if sum(size(t) for t in c) == n - 1)

def certificate(tree):
    child = [[]]
    def add(t):
        i = len(child)
        child.append([])
        for b in t:
            child[i].append(add(b))
        return i
    child[0].append(add(tree))
    n = len(child)
    full = (1 << n) - 1
    par = [0] * n
    for i, cs in enumerate(child):
        for j in cs:
            par[j] = i
    def dom(s):
        return all(s & ((1 << i) | (1 << par[i])) for i in range(1, n))
    states = [s for s in range(1 << n) if dom(s)]
    # For each target mask and entry flag, record the union of possible
    # exiting guard positions across all injective assignments.
    succ = {}
    for s in states:
        opts = {}
        pos = [i for i in range(n) if s >> i & 1]
        def visit(j, t, e):
            if j == len(pos):
                if dom(t):
                    opts[t, False] = opts.get((t, False), 0) | e
                if not t & 1 and dom(t | 1):
                    opts[t | 1, True] = opts.get((t | 1, True), 0) | e
                return
            i = pos[j]
            for k in (i, *child[i]):
                if not t >> k & 1:
                    visit(j + 1, t | (1 << k), e)
            if i and len(child[i]) < 3:
                visit(j + 1, t, e | (1 << i))
        visit(0, 0, 0)
        succ[s] = opts
    alive = set(states)
    while True:
        bad = []
        for s in alive:
            covered = 0
            for t, ent in succ[s]:
                if t in alive:
                    covered |= t
            if covered != full:
                bad.append(s)
        if not bad:
            break
        alive.difference_update(bad)
    assert alive
    maximum = -10**9
    for s in alive:
        exits = noentry = 0
        for (t, ent), e in succ[s].items():
            if t not in alive:
                continue
            exits |= e
            if not ent:
                noentry |= t
        raw = (s & 1) + sum(3 - len(child[i]) for i in range(1, n)
                            if exits >> i & 1)
        discount = int(bool(s & 1) and noentry != full)
        val = raw - discount - 6 * s.bit_count() + 3 * (n - 1)
        maximum = max(maximum, val)
    return maximum

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-size", type=int, default=6)
    args = parser.parse_args()
    expected = [{0: 1}, {0: 1}, {0: 1, 1: 1},
                {0: 3, 1: 1}, {0: 3, 1: 2, 2: 3}, {1: 12, 2: 5}]
    for n in range(1, args.max_size + 1):
        counts = {}
        passed = []
        for t in trees(n):
            value = certificate(t)
            counts[value] = counts.get(value, 0) + 1
            if value <= 0:
                passed.append(t)
        print(n, len(trees(n)), dict(sorted(counts.items())), flush=True)
        print("PASS", passed, flush=True)
        if n <= len(expected):
            assert counts == expected[n - 1], (n, counts)
    print("All expected certificates verified.")

if __name__ == "__main__":
    main()
