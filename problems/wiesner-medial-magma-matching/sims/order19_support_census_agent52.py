#!/usr/bin/env python3
"""Exact support-family census for the M=309 and M=310 all-heavy (19,8) branches.

A support S_b is a subset of the eight colours, contains its own owner b,
and has size e_b+1. Pairwise B-row overlap <= 1 forces |S_b intersect
S_c| <= 1 for distinct b,c. This enumerates every possible e-vector and
then every support family, modulo relabelling of the seven nonstar colours.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from math import comb

N = 8


def valid_vectors(target):
    # A9 proves 0 <= e_b <= 5. Relabel colours 1,...,7 to sort their e_b.
    for e0 in range(6):
        for tail in combinations_with_replacement(range(6), N - 1):
            e = (e0, *tail)
            M = sum(comb(N + 3 - x, 2) for x in e)  # h_b = 11-e_b
            Q = sum(comb(x + 1, 2) for x in e)
            if M == target and Q <= comb(N, 2):
                yield e


def count_supports(e):
    # Enumerate columns with largest e first; this is only a search ordering.
    order = sorted(range(N), key=lambda b: -e[b])
    options = {
        b: [frozenset((b, *others))
            for others in combinations((x for x in range(N) if x != b), e[b])]
        for b in range(N)
    }
    # The only nontrivial relabellings fix the star 0 and preserve equal e_b.
    groups = [[b for b in range(1, N) if e[b] == v]
              for v in sorted(set(e[1:]))]
    symmetries = []
    for blocks in product(*(list(permutations(g)) for g in groups)):
        p = list(range(N))
        for g, q in zip(groups, blocks):
            for old, new in zip(g, q):
                p[old] = new
        symmetries.append(p)

    nodes = leaves = 0
    orbit_reps = set()

    def visit(k, chosen):
        nonlocal nodes, leaves
        nodes += 1
        if k == N:
            leaves += 1
            row = [None] * N
            for b, S in chosen:
                row[b] = tuple(sorted(S))
            images = []
            for p in symmetries:
                image = [None] * N
                for b in range(N):
                    image[p[b]] = tuple(sorted(p[x] for x in row[b]))
                images.append(tuple(image))
            orbit_reps.add(min(images))
            return
        b = order[k]
        for S in options[b]:
            if all(len(S & T) <= 1 for _, T in chosen):
                visit(k + 1, chosen + [(b, S)])

    visit(0, [])
    # Every transformed family is itself among the enumerated labelled families.
    assert len(orbit_reps) <= leaves
    return nodes, leaves, len(orbit_reps)


def main():
    expected_309 = [95, 177, 0, 368, 272, 283, 187, 0, 97]
    for target in (309, 310):
        vectors = list(valid_vectors(target))
        total_nodes = total_leaves = total_orbits = 0
        orbit_counts = []
        for e in vectors:
            nodes, leaves, orbit_count = count_supports(e)
            total_nodes += nodes
            total_leaves += leaves
            total_orbits += orbit_count
            orbit_counts.append(orbit_count)
            print("M=%d e=%s nodes=%d labelled=%d orbits=%d" %
                  (target, ",".join(map(str, e)), nodes, leaves, orbit_count))
        if target == 309:
            assert len(vectors) == 9, len(vectors)
            assert orbit_counts == expected_309, orbit_counts
            assert total_orbits == 1479, total_orbits
        else:
            assert len(vectors) == 15, len(vectors)
            assert total_leaves == 0, total_leaves
            assert total_orbits == 0, total_orbits
            assert total_nodes == 20874, total_nodes
        print("SUMMARY M=%d vectors=%d nodes=%d labelled=%d orbits=%d" %
              (target, len(vectors), total_nodes, total_leaves, total_orbits))


if __name__ == "__main__":
    main()
