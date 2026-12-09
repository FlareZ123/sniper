"""Exact parity base for the one-triple pendant-tree extension.
No third-party dependencies. Run python3 sims/one_triple_pendant_tree_agent49.py.
"""
from itertools import product, combinations_with_replacement
from collections import defaultdict

# Root 0, leaves 1..ell, all other kernel vertices degree three.
KERNELS = [
    (2, [(0, 1)], 1),
    (4, [(0, 3), (1, 3), (2, 3)], 2),
    (6, [(0, 4), (1, 4), (4, 5), (2, 5), (3, 5)], 3),
]


def tree_table(n, edges, lengths, ell):
    # All unmarked degree-two paths reduced to length one or two.
    new_edges = []
    for (u, v), length in zip(edges, lengths):
        prev = u
        for _ in range(length - 1):
            new_edges.append((prev, n))
            prev = n
            n += 1
        new_edges.append((prev, v))
    m = len(new_edges)
    full = (1 << n) - 1
    leaves = sum(1 << i for i in range(1, ell + 1))
    # Costs of core vertex covers, unconstrained / some terminal selected.
    x = [n + 1, n + 1]
    for mask in range(1 << n):
        if all((mask >> u) & 1 or (mask >> v) & 1
               for u, v in new_edges):
            x[0] = min(x[0], mask.bit_count())
            if mask & leaves:
                x[1] = min(x[1], mask.bit_count())
    # Costs of edge covers with root exempt, and root+all terminal leaves exempt.
    y = [m + 1, m + 1]
    for mask in range(1 << m):
        covered = 0
        for i, (u, v) in enumerate(new_edges):
            if (mask >> i) & 1:
                covered |= (1 << u) | (1 << v)
        if (covered | 1) == full:
            y[0] = min(y[0], mask.bit_count())
        if (covered | 1 | leaves) == full:
            y[1] = min(y[1], mask.bit_count())
    # Table ordered by (w unselected, w selected), then require selected leaf.
    return tuple(tuple(x[t] + y[w] - m for t in (0, 1)) for w in (0, 1))


def main():
    tables = defaultdict(set)
    cases = 0
    for n, edges, ell in KERNELS:
        for lengths in product((1, 2), repeat=len(edges)):
            tables[ell].add(tree_table(n, edges, lengths, ell))
            cases += 1
    assert cases == 42
    forest_cases = 0
    worst = -100
    for p in (1, 2, 3):
        for leaf_counts in combinations_with_replacement((1, 2, 3), p):
            if sum(leaf_counts) > 3:
                continue
            for profile in product(*(sorted(tables[ell]) for ell in leaf_counts)):
                # Choose w state and one tree with a selected terminal.
                excess = min(w + sum(t[w][int(i == chosen)]
                                     for i, t in enumerate(profile))
                             for w in (0, 1) for chosen in range(p))
                assert excess <= 1, (leaf_counts, profile, excess)
                forest_cases += 1
                worst = max(worst, excess)
    print("tree parity cases:", cases)
    print("distinct tables:", {ell: len(ts) for ell, ts in sorted(tables.items())})
    print("forest table combinations:", forest_cases)
    print("maximum best extension excess:", worst)
    print("PASS")


if __name__ == "__main__":
    main()
