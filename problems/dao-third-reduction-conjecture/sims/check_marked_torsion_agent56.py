#!/usr/bin/env python3
"""Finite diagnostics for the marked three-corner linear presentation.

The proof is uniform; this enumerates multidegrees only to test it.
"""
from itertools import product


def instance(n, e):
    u = (e, e, e) + (0,) * (n - 3)
    center = (e,) + (0,) * (n - 1)
    deficits = [center]
    edges = []
    corner = {0: 0}
    for j in (1, 2):
        prev = 0
        for k in range(1, e + 1):
            v = [0] * n
            v[0], v[j] = e - k, k
            nxt = len(deficits)
            deficits.append(tuple(v))
            edges.append((prev, nxt))
            prev = nxt
        corner[j] = prev
    gens = [tuple(a - b for a, b in zip(u, delta)) for delta in deficits]
    marks = [(0, corner[1]), (1, corner[2]), (2, corner[0])]
    marks += [(j, corner[0]) for j in range(3, n)]
    kills = [tuple(a + (k == i) for k, a in enumerate(gens[v])) for i, v in marks]
    assert len(gens) == 2 * e + 1 and len(edges) + len(marks) == 2 * e + n
    def le(a, b):
        return all(x <= y for x, y in zip(a, b))
    def step(c, i, r=1):
        return tuple(v + (r if k == i else 0) for k, v in enumerate(c))
    def alive(c):
        return any(le(v, c) for v in gens) and not any(le(v, c) for v in kills)
    count = 0
    torsion = []
    for c in product(*(range(v + 3) for v in u)):
        active = {i for i, v in enumerate(gens) if le(v, c)}
        if not active:
            continue
        count += 1
        seen = {next(iter(active))}
        while True:
            nxt = seen | {b for a, b in edges if a in seen and b in active} | {a for a, b in edges if b in seen and a in active}
            if nxt == seen:
                break
            seen = nxt
        assert seen == active, (n, e, c, active, seen)
        dead = any(le(k, c) for k in kills)
        if dead:
            continue
        if all(not alive(step(c, i, e + 3)) for i in range(n)):
            torsion.append(c)
    assert torsion == [u], (n, e, torsion)
    assert all(not alive(step(u, i)) for i in range(n))
    return count


def main():
    total = cases = 0
    for n, maxe in [(3, 10), (4, 8), (5, 6), (6, 4)]:
        for e in range(2, maxe + 1):
            total += instance(n, e)
            cases += 1
    print(f'PASS {cases} cases, {total} nonempty multidegrees; H^0 exactly the marked top.')


if __name__ == '__main__':
    main()
