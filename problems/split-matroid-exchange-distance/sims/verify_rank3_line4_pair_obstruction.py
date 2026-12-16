#!/usr/bin/env python3
"""Exact monotone-path obstruction for the rank-three split-matroid pair repair.

The displayed linear line system defines a simple rank-three matroid: every
pair not on a displayed line is completed to its own two-point line. The
script checks that source/target bases are not contained in displayed lines,
that the six forced triples are nonbases, and that no monotone six-exchange
path can repair the two distinguished rows.
"""
from itertools import combinations


def mask(xs):
    return sum(1 << x for x in xs)


def bits(x):
    return [i for i in range(x.bit_length()) if (x >> i) & 1]


def rows(m):
    return tuple(mask(range(3 * j, 3 * j + 3)) for j in range(m))


def swap(state, i, j, x, y):
    assert i != j and (state[i] >> x) & 1 and (state[j] >> y) & 1
    z = (1 << x) | (1 << y)
    a = list(state)
    a[i] ^= z
    a[j] ^= z
    return tuple(a), (a[i], a[j])


def main():
    initial = rows(7)
    target = (mask((6, 9, 12)), mask((0, 15, 18)))
    required_bases = set(initial + target)

    # Four three-point lines and five four-point lines.
    lines = [
        mask((0, 4, 15)),
        mask((0, 5, 18)),
        mask((3, 15, 18)),
        mask((3, 19, 20)),
        mask((1, 2, 3, 6)),
        mask((0, 3, 7, 8)),
        mask((0, 1, 10, 11)),
        mask((0, 2, 13, 14)),
        mask((3, 4, 16, 17)),
    ]

    forced = {
        mask((0, 7, 8)),
        mask((0, 10, 11)),
        mask((0, 13, 14)),
        mask((1, 2, 3)),
        mask((3, 16, 17)),
        mask((3, 19, 20)),
    }

    assert all(line.bit_count() in (3, 4) for line in lines)
    assert all((a & b).bit_count() <= 1 for a, b in combinations(lines, 2))
    triple_lines = {line for line in lines if line.bit_count() == 3}
    circuit_hyperplanes = set()
    for triple in combinations(range(21), 3):
        t = mask(triple)
        containing = [line for line in lines if (line & t) == t]
        if containing and all(line.bit_count() == 3 for line in containing):
            circuit_hyperplanes.add(t)
    assert circuit_hyperplanes == triple_lines
    assert all((a & b).bit_count() <= 1
               for a, b in combinations(circuit_hyperplanes, 2))
    assert all(not any((line & basis) == basis for line in lines)
               for basis in required_bases)
    assert all(any((line & triple) == triple for line in lines)
               for triple in forced)

    total_terminal = 0
    legal_terminal = 0
    blocked_prefixes = 0

    def all_paths(state, depth):
        nonlocal total_terminal
        if state[:2] == target:
            total_terminal += 1
            return
        if depth == 6:
            return
        for i in range(2):
            for y in bits(target[i] & ~state[i]):
                donor = next(j for j, row in enumerate(state)
                             if (row >> y) & 1)
                for x in bits(state[i] & ~target[i]):
                    nxt, _ = swap(state, i, donor, x, y)
                    all_paths(nxt, depth + 1)

    def legal_paths(state, depth):
        nonlocal legal_terminal, blocked_prefixes
        if state[:2] == target:
            legal_terminal += 1
            return
        if depth == 6:
            return
        for i in range(2):
            for y in bits(target[i] & ~state[i]):
                donor = next(j for j, row in enumerate(state)
                             if (row >> y) & 1)
                for x in bits(state[i] & ~target[i]):
                    nxt, added = swap(state, i, donor, x, y)
                    dependent = any(
                        (line & triple) == triple
                        for line in lines for triple in added
                    )
                    if dependent:
                        blocked_prefixes += 1
                        continue
                    legal_paths(nxt, depth + 1)

    all_paths(initial, 0)
    legal_paths(initial, 0)

    assert total_terminal == 2160
    assert legal_terminal == 0

    print("source rows:", [bits(x) for x in initial])
    print("distinguished target rows:", [bits(x) for x in target])
    print("forced nonbases:", sorted([bits(x) for x in forced]))
    print("lines:", [bits(x) for x in lines])
    print("line sizes:", sorted(x.bit_count() for x in lines))
    print("maximum pairwise line intersection:",
          max((a & b).bit_count() for a, b in combinations(lines, 2)))
    print("monotone six-exchange terminal paths:", total_terminal)
    print("legal monotone terminal paths:", legal_terminal)
    print("blocked prefixes:", blocked_prefixes)
    print("PASS: the sparse-paving monotone pair-repair certificate has no path")
    print("Scope: arbitrary nonmonotone exchange sequences are not ruled out")


if __name__ == "__main__":
    main()
