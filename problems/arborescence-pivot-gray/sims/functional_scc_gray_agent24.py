#!/usr/bin/env python3
"""Constructive replay for functional-hub SCC parent-flip Gray paths.
Bits are exits; parent[i] is -1 (hub) or another bit coordinate.
Hub labels are -1 (exit) or an index of a flexible target.
"""
from itertools import product, permutations
from random import Random


def cube_path(coords, start=0, first=None):
    """Translated reflected path; first requested direction is fast."""
    coords = list(coords)
    if first is not None:
        coords.remove(first)
        coords.insert(0, first)
    return [start ^ sum(1 << c for j, c in enumerate(coords)
                        if (i ^ (i >> 1)) >> j & 1)
            for i in range(1 << len(coords))]


def cube_adjacent_path(coords, x, y):
    d = (x ^ y).bit_length() - 1
    assert x ^ y == 1 << d and d in coords
    p = cube_path(coords, x, d)
    # Its first edge is x-y; remove that edge from the cyclic Gray order.
    return [p[0]] + p[:0:-1]


def punctured_path(coords, u, second=None):
    """Hamilton path of cube minus zero, starting at unit u.
    If second is specified, its first edge flips second.
    """
    order = [u] + ([] if second is None else [second])
    order += [c for c in coords if c not in order]
    p = cube_path(order)
    assert p[0] == 0 and p[1] == 1 << u
    if second is not None:
        assert p[2] == (1 << u) | (1 << second)
    return p[1:]


def grid_cycle(a, b):
    """a >= 2, b positive even. Contains first row and first column."""
    assert a >= 2 and b >= 2 and b % 2 == 0
    out = [(i, 0) for i in range(a)]
    for j in range(1, b):
        rows = range(a - 1, 0, -1) if j % 2 else range(1, a)
        out.extend((i, j) for i in rows)
    out.extend((0, j) for j in range(b - 1, 0, -1))
    return out


def cut_cycle(cycle, x, y):
    i = cycle.index(x)
    n = len(cycle)
    if cycle[(i + 1) % n] == y:
        return [cycle[(i - k) % n] for k in range(n)]
    assert cycle[(i - 1) % n] == y
    return [cycle[(i + k) % n] for k in range(n)]


def layer_path(n, S, x, y):
    """For a proper nonempty S, x has a unique 1 on S, y adjacent.
    If changing an S bit, y keeps that 1. Return path x to y.
    Empty S denotes the unconstrained layer.
    """
    if not S:
        return cube_adjacent_path(list(range(n)), x, y)
    S = sorted(S)
    rest = [i for i in range(n) if i not in S]
    mask = sum(1 << i for i in S)
    u = (x & mask).bit_length() - 1
    c = (x ^ y).bit_length() - 1
    assert (x & mask) == 1 << u and rest and c != u
    p = punctured_path(S, u, c if c in S else None)
    q = cube_path(rest, x & ~mask, c if c in rest else None)
    if len(p) == 1:
        return cube_adjacent_path(rest, x, y)
    cycle = [p[i] | q[j] for i, j in grid_cycle(len(p), len(q))]
    return cut_cycle(cycle, x, y)


def paths_to_hub(parent):
    out = []
    for i in range(len(parent)):
        s = set()
        while i != -1:
            assert i not in s
            s.add(i)
            i = parent[i]
        out.append(frozenset(s))
    return out


def gray(parent, labels):
    n = len(parent)
    S = paths_to_hub(parent)
    labels = list(labels)
    assert labels and len(set(labels)) == len(labels)
    if n == 0:
        assert labels == [-1]
        return [(-1, 0)]
    if n == 1:
        if set(labels) == {-1, 0}:
            return [(-1, 0), (-1, 1), (0, 1)]
        return [(labels[0], x) for x in ([0, 1] if labels[0] == -1 else [1])]
    top = [i for i in range(n) if parent[i] == -1]
    t = sum(1 << i for i in top)
    non_top = [i for i in range(n) if parent[i] != -1]
    out = []
    if non_top:
        c = non_top[0]
        t1 = t | (1 << c)
        exceptional = [w for w in labels if w != -1 and len(S[w]) == n]
        assert len(exceptional) <= 1
        if exceptional:
            w = exceptional[0]
            u = t.bit_length() - 1
            out.extend((w, x) for x in reversed(punctured_path(range(n), u)))
            labels.remove(w)
        x, y = t, t1
        for w in labels:
            p = layer_path(n, S[w] if w != -1 else (), t, t1)
            if x == t1:
                p.reverse()
            out.extend((w, z) for z in p)
            x, y = y, x
        return out
    # Star: active layers are facets, full layer optionally present.
    if n == 2 and len(labels) == 3:
        labels = [0, -1, 1]
    joins = []
    for j, (a, b) in enumerate(zip(labels, labels[1:])):
        if j % 2 == 0:
            joins.append(t)
        else:
            c = next(i for i in range(n) if i not in (a, b))
            joins.append(t ^ (1 << c))
    for j, w in enumerate(labels):
        free = [i for i in range(n) if i != w]
        a = joins[j - 1] if j else None
        b = joins[j] if j < len(joins) else None
        if a is None and b is None:
            a = t
            b = t ^ (1 << free[0])
        elif a is None:
            a = b ^ (1 << free[0])
        elif b is None:
            b = a ^ (1 << free[0])
        out.extend((w, x) for x in cube_adjacent_path(free, a, b))
    return out


def literal_valid(parent, hub_label, bits):
    n = len(parent)
    p = [(-2 if bits >> i & 1 else parent[i]) for i in range(n)]
    p.append(-2 if hub_label == -1 else hub_label)
    for i in range(n + 1):
        seen = set()
        while i != -2:
            if i == -1:
                i = n
            if i in seen:
                return False
            seen.add(i)
            i = p[i]
    return True


def check(parent, labels):
    n = len(parent)
    ans = gray(parent, labels)
    truth = {(w, b) for w in labels for b in range(1 << n)
             if literal_valid(parent, w, b)}
    assert len(ans) == len(set(ans)) == len(truth) and set(ans) == truth, (parent, labels, ans, truth)
    for (a, x), (b, y) in zip(ans, ans[1:]):
        assert (a != b and x == y) or (a == b and (x ^ y).bit_count() == 1), (parent, labels, a, x, b, y)
    return len(ans)


def main():
    count = states = 0
    # Every rooted forest has a topological renaming with parent[i] < i.
    # Exhaust all such forests and all nonempty sets of hub labels to n=5.
    for n in range(6):
        for p in product(*(range(-1, i) for i in range(n))):
            for mask in range(1, 1 << (n + 1)):
                labels = [j - 1 for j in range(n + 1) if mask >> j & 1]
                states += check(p, labels)
                count += 1
    print('exhaustive', count, states)
    rng = Random(247591)
    rc = rs = 0
    for _ in range(800):
        n = rng.randrange(1, 10)
        parent = [rng.randrange(-1, i) for i in range(n)]
        perm = list(range(n)); rng.shuffle(perm)
        p = [-1] * n
        for i, a in enumerate(parent):
            p[perm[i]] = -1 if a == -1 else perm[a]
        labels = [j for j in range(-1, n) if rng.random() < 0.6]
        if not labels:
            labels = [rng.randrange(-1, n)]
        rng.shuffle(labels)
        rs += check(p, labels)
        rc += 1
    print('random', rc, rs)


if __name__ == '__main__':
    main()
