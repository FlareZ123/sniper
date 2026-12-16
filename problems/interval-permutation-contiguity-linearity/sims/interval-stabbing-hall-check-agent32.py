#!/usr/bin/env python3
"""Finite diagnostics for the length-class stabbing and universal Hall lemmas."""
from collections import defaultdict
from itertools import combinations
from random import Random


def class_orders(intervals, L, B):
    out = []
    for color in range(B + 1):
        blocks = defaultdict(lambda: [[], [], []])
        unused = []
        for i, (l, r) in enumerate(intervals):
            assert L <= r - l < B * L
            js = [j for j in range(l // L, r // L + 1) if j % (B + 1) == color]
            assert len(js) <= 1
            if not js:
                unused.append(i)
                continue
            j = js[0]
            a, b = j * L, (j + 1) * L - 1
            assert l <= b and r >= a
            assert not (l > a and r < b)
            typ = 0 if l > a else 2 if r < b else 1
            blocks[j][typ].append(i)
        order = []
        for j in sorted(blocks):
            left, full, right = blocks[j]
            order += sorted(left, key=lambda i: -intervals[i][0])
            order += full
            order += sorted(right, key=lambda i: -intervals[i][1])
        order += unused
        assert sorted(order) == list(range(len(intervals)))
        out.append(order)
    return out


def is_interval(order, selected):
    p = [i for i, x in enumerate(order) if x in selected]
    return not p or p[-1] - p[0] + 1 == len(p)


def universal(partitions, K):
    g = len(partitions)
    masks = [[sum(1 << x for x in part) for part in p] for p in partitions]
    for t in range(g):
        for T in combinations(range(K), t):
            mask = sum(1 << x for x in T)
            count = sum(any(S & mask == S for S in parts) for parts in masks)
            if count > t:
                return False
    return True


def matching(choices):
    assigned = {}
    def augment(i, seen):
        for j in choices[i]:
            if j in seen:
                continue
            seen.add(j)
            if j not in assigned or augment(assigned[j], seen):
                assigned[j] = i
                return True
        return False
    assert all(augment(i, set()) for i in range(len(choices)))
    return {i: j for j, i in assigned.items()}


def main():
    cases = 0
    for B in range(2, 8):
        for L in range(1, 21):
            m = 80
            intervals = [(l, r) for l in range(m + 1) for r in range(l + L, min(m + 1, l + B * L))]
            orders = class_orders(intervals, L, B)
            for q in range(-1, m + 2):
                selected = {i for i, (l, r) in enumerate(intervals) if l <= q <= r}
                assert is_interval(orders[(q // L) % (B + 1)], selected)
                cases += 1
    rng = Random(32421)
    g, B, K = 6, 2, 12
    trials = 0
    while True:
        trials += 1
        parts = []
        for _ in range(g):
            arr = rng.sample(range(K), K)
            parts.append([arr[i:i + 4] for i in range(0, K, 4)])
        if universal(parts, K):
            break
        assert trials < 10000
    graphs, queries = 300, 0
    for _ in range(graphs):
        n = rng.randint(1, 15)
        ep = rng.sample(range(2, 2 ** g, 2), 2 * n)
        intervals = [tuple(sorted(ep[2*i:2*i+2])) for i in range(n)]
        groups = [[i for i, (l, r) in enumerate(intervals) if 2 ** t <= r-l < 2 ** (t+1)] for t in range(g)]
        orders = [[] for _ in range(K)]
        for t, ids in enumerate(groups):
            modes = class_orders([intervals[i] for i in ids], 2 ** t, B)
            for color, slots in enumerate(parts[t]):
                for slot in slots:
                    orders[slot] += [ids[i] for i in modes[color]]
        assert all(sorted(o) == list(range(n)) for o in orders)
        start_order = sorted(range(n), key=lambda i: intervals[i][0])
        for x, (l, r) in enumerate(intervals):
            q = l - 1
            chosen = matching([parts[t][(q // (2 ** t)) % (B+1)] for t in range(g)])
            stabbing = set()
            for t, ids in enumerate(groups):
                selected = {i for i in ids if intervals[i][0] <= q <= intervals[i][1]}
                assert is_interval(orders[chosen[t]], selected)
                stabbing.update(selected)
            for closed in [False, True]:
                startset = {i for i, (a,b) in enumerate(intervals) if l <= a <= r and (closed or i != x)}
                assert is_interval(start_order, startset)
                neigh = {i for i, (a,b) in enumerate(intervals) if a <= r and l <= b and (closed or i != x)}
                assert stabbing | startset == neigh
                queries += 1
    print(f'{cases} exhaustive length-class queries; universal partitions after {trials} trials; {graphs} randomized graphs, {queries} neighborhood queries; all passed')


if __name__ == '__main__':
    main()
