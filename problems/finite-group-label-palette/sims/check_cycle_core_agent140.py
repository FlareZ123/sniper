#!/usr/bin/env python3
"""Exhaustive finite regression for the decorated cycle-core list argument.

Checks every local even-parity zero/one-hub list pattern through n=7, every
admissible odd-parity passive-edge phase/loop pattern through n=8, and every
all-genuine odd-parity even cycle through n=12. This is finite evidence only;
the all-order argument is the accompanying analytic manuscript.
"""
from itertools import product

C = range(4)
THREE = [tuple(x for x in C if x != miss) for miss in C]
SMALL = [tuple(x for x in C if mask & (1 << x))
         for mask in range(1, 16) if mask.bit_count() in (1, 2)]


def pair(phase, nu):
    a = (1 + 2 * phase + 2 * nu) % 4
    return (a, (a + 1) % 4)


def path_color(lists, order, root=0):
    out = [None] * len(order)
    out[root] = lists[order[root]][0]
    for direction in (-1, 1):
        k = root + direction
        while 0 <= k < len(order):
            prev = out[k - direction]
            out[k] = next(c for c in lists[order[k]] if c != prev)
            k += direction
    return out


def check_path(lists, order, colors):
    assert len(order) == len(colors)
    assert all(colors[k] in lists[order[k]] for k in range(len(order)))
    assert all(colors[k] != colors[k + 1] for k in range(len(order) - 1))


def even_cycle(lists, hub=None, passive=None):
    n = len(lists)
    if passive is not None:
        order = [(passive + 1 + k) % n for k in range(n)]
        root = order.index(hub) if hub is not None else 0
        colors = path_color(lists, order, root)
        check_path(lists, order, colors)
        return
    if hub is not None:
        order = [(hub + k) % n for k in range(n)]
        colors = [None] * n
        colors[0] = lists[hub][0]
        for k in range(1, n - 1):
            colors[k] = next(c for c in lists[order[k]]
                             if c not in (colors[k - 1], colors[0]))
        colors[-1] = next(c for c in lists[order[-1]]
                          if c not in (colors[-2], colors[0]))
        check_path(lists, order, colors)
        assert colors[-1] != colors[0]
        return
    order = list(range(n))
    colors = [lists[0][0], next(c for c in lists[1] if c != lists[0][0])]
    for k in range(2, n - 1):
        colors.append(next(c for c in lists[k] if c != colors[-1]))
    colors.append(next(c for c in lists[-1] if c not in (colors[-1], colors[0])))
    check_path(lists, order, colors)
    assert colors[-1] != colors[0]


def odd_cycle(lists, nus, passive=None):
    n = len(lists)
    if passive is not None:
        order = [(passive + 1 + k) % n for k in range(n)]
        check_path(lists, order, path_color(lists, order))
        return
    if len(set(nus)) == 1:
        assert n % 2 == 0
        a, b = lists[0]
        colors = [a if k % 2 == 0 else b for k in range(n)]
        assert all(colors[k] in lists[k] for k in range(n))
        assert all(colors[k] != colors[(k + 1) % n] for k in range(n))
        return
    cut = next(i for i in range(n) if nus[i] != nus[(i + 1) % n])
    assert set(lists[cut]).isdisjoint(lists[(cut + 1) % n])
    order = [(cut + 1 + k) % n for k in range(n)]
    colors = path_color(lists, order)
    check_path(lists, order, colors)
    assert colors[-1] != colors[0]


def phases_from_edges(edges, passive, sigma):
    n = len(edges)
    return [edges[(i - 1) % n] ^ (sigma if (i - 1) % n == passive else 0) ^ edges[i]
            for i in range(n)]


def edges_from_phases(phases, passive, sigma):
    assert sum(phases) % 2 == sigma
    edges = [0] * len(phases)
    for i in range(1, len(phases)):
        edges[i] = phases[i] ^ edges[i - 1] ^ (sigma if i - 1 == passive else 0)
    assert phases_from_edges(edges, passive, sigma) == list(phases)
    return edges


def main():
    even = 0
    for n in range(3, 8):
        for hub in (None, *range(n)):
            positions = [i for i in range(n) if i != hub]
            for relay in product(THREE, repeat=len(positions)):
                base = [None] * n
                for i, xs in zip(positions, relay):
                    base[i] = xs
                for ulist in (SMALL if hub is not None else (None,)):
                    lists = list(base)
                    if hub is not None:
                        lists[hub] = ulist
                    for passive in (None, *range(n)):
                        even_cycle(lists, hub, passive)
                        even += 1

    odd_passive = 0
    phase_realizations = 0
    for n in range(3, 9):
        for passive in range(n):
            for sigma in (0, 1):
                for phases in product((0, 1), repeat=n):
                    if sum(phases) % 2 != sigma:
                        continue
                    edges_from_phases(phases, passive, sigma)
                    for nus in product((0, 1), repeat=n):
                        lists = [pair(phases[i], nus[i]) for i in range(n)]
                        odd_cycle(lists, nus, passive)
                        odd_passive += 1
                for edges in product((0, 1), repeat=n):
                    phases = phases_from_edges(edges, passive, sigma)
                    assert sum(phases) % 2 == sigma
                    edges_from_phases(phases, passive, sigma)
                    phase_realizations += 1

    odd_all_genuine = 0
    for n in range(4, 13, 2):
        for nus in product((0, 1), repeat=n):
            lists = [pair(0, nus[i]) for i in range(n)]
            odd_cycle(lists, nus)
            odd_all_genuine += 1

    print(f"PASS even zero/one-hub cases: {even}")
    print(f"PASS odd passive-edge cases: {odd_passive}")
    print(f"PASS odd all-genuine even cycles: {odd_all_genuine}")
    print(f"PASS cycle phase realizations: {phase_realizations}")


if __name__ == "__main__":
    main()
