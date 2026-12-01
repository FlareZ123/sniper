#!/usr/bin/env python3
"""Exact small-group diagnostics for the homology extension theorem.

No dependency beyond Python's standard library. This is illustrative replay,
not the proof of the arbitrary finite group theorem.
"""
from collections import deque
from math import lcm


def mul(a, b):
    return tuple(a[b[i]] for i in range(len(a)))


def closure(generators):
    e = tuple(range(len(generators[0])))
    seen = {e}
    todo = deque([e])
    while todo:
        x = todo.popleft()
        for s in generators:
            y = mul(s, x)
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return [e] + sorted(seen - {e})


def run(name, generators, p):
    monodromy = closure(generators)
    index = {x: j for j, x in enumerate(monodromy)}
    n = len(monodromy)
    d = len(generators)
    moves = [[index[mul(s, x)] for x in monodromy] for s in generators]
    arcs = [[None] * n for _ in range(d)]
    sizes = []
    dim = 0
    for i, move in enumerate(moves):
        unseen = set(range(n))
        lengths = []
        while unseen:
            x = min(unseen)
            cycle = []
            while x in unseen:
                unseen.remove(x)
                cycle.append(x)
                x = move[x]
            assert x == cycle[0]
            lengths.append(len(cycle))
            basis = []
            for v in cycle[:-1]:
                arcs[i][v] = ((dim, 1),)
                basis.append((dim, -1))
                dim += 1
            arcs[i][cycle[-1]] = tuple(basis)
        size = lcm(*lengths)
        assert all(z == size for z in lengths)
        sizes.append(size)
    beta = dim - n + 1
    assert beta >= 0
    one = (0, (0,) * dim)

    def step(state, i):
        x, old = state
        v = list(old)
        for j, a in arcs[i][x]:
            v[j] = (v[j] + a) % p
        return moves[i][x], tuple(v)

    def generated(colors):
        seen = {one}
        todo = deque([one])
        while todo:
            x = todo.popleft()
            for i in colors:
                y = step(x, i)
                if y not in seen:
                    seen.add(y)
                    todo.append(y)
        return seen

    full = generated(range(d))
    assert len(full) == n * p ** beta
    assert sum(x == 0 for x, _ in full) == p ** beta
    parabolics = [generated([i for i in range(d) if i != j]) for j in range(d)]
    assert set.intersection(*parabolics) == {one}
    for i in range(d):
        cyc = generated([i])
        assert len(cyc) == sizes[i]
        off = [parabolics[j] for j in range(d) if j != i]
        actual = set.intersection(*off) if off else full
        assert actual == cyc
    print(f'{name:17s} p={p} M={n:2d} L={sizes} beta={beta} G={len(full):5d} PASS')


if __name__ == '__main__':
    a = (1, 0)
    for p in (2, 3, 5):
        run('C2 repeated 3', [a, a, a], p)
    s, t, u = (1, 0, 2), (0, 2, 1), (1, 2, 0)
    for p in (2, 3):
        run('S3 two involutions', [s, t], p)
        run('S3 redundant', [s, t, u], p)
        run('C3 repeated', [u, u], p)
    run('single C3', [u], 2)
    run('trivial', [(0,), (0,)], 3)
