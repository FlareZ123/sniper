#!/usr/bin/env python3
"""Exact quotient-only reduction for the rank-three (3,2,2) pure-label split."""
from collections import Counter
from itertools import combinations, product
from six_cofactor152 import Q, phi4, rank_two, cofactor_matrix, solve_mod3


def make_es():
    gb = []
    for i in range(24):
        j, k = divmod(i, 8)
        gb.append((4 * (j + 1)) ^ (k if k < 4 else (28 ^ (k - 4))))
    where = {v: i for i, v in enumerate(gb)}
    E = [[], []]
    for p in range(8):
        for q in range(8, 16):
            r = where[gb[p] ^ gb[q]]
            ps = [p, q, r]
            for i in range(3):
                J = ps.copy()
                op = ((ps[i] % 8) ^ 4) & 4
                J.extend(8 * i + op + a for a in range(4))
                K = [ps[i]]
                for t in range(3):
                    if t != i:
                        fs = (ps[t] % 8) & 4
                        K.extend(8 * t + fs + a for a in range(4)
                                 if 8 * t + fs + a != ps[t])
                assert len(J) == len(K) == 7
                E[0].append(J)
                E[1].append(K)
    assert len(E[0]) == len(E[1]) == 192
    return gb, E


def main():
    gb, E = make_es()
    pure = {0, 1, 2, 8, 9, 16, 17}
    mixed_triples = set()
    type_counts = Counter()
    three_four_patterns = set()
    three_three_patterns = set()
    for i in range(192):
        sides = [set(E[j][i]) for j in range(2)]
        npure = [len(side & pure) for side in sides]
        type_counts[tuple(npure)] += 1
        if min(npure) >= 3:
            data = []
            for side in sides:
                pp = tuple(sorted(side & pure))
                qq = tuple(sorted(side - pure))
                if len(pp) == 3:
                    mixed_triples.add(pp)
                data.append((pp, qq))
            if tuple(npure) == (3, 4):
                three_four_patterns.add(data[0])
                assert len(data[1][0]) == 4 and len(data[1][1]) == 3
            elif tuple(npure) == (3, 3):
                three_three_patterns.add((data[0], data[1]))
    assert type_counts[(3, 4)] == 8 and type_counts[(3, 3)] == 4
    assert sum(v for k, v in type_counts.items() if min(k) >= 3) == 12
    expected_triples = {(0, 8, 16), (0, 9, 17), (1, 8, 17), (1, 9, 16)}
    assert mixed_triples == expected_triples
    assert three_four_patterns == {(t, q) for t in expected_triples
                                   for q in ((12, 13, 14, 15), (20, 21, 22, 23))}
    expected_33 = {
        (((0, 8, 16), (4, 5, 6, 7)), ((0, 9, 17), (10, 11, 18, 19))),
        (((0, 9, 17), (4, 5, 6, 7)), ((0, 8, 16), (10, 11, 18, 19))),
        (((1, 8, 17), (4, 5, 6, 7)), ((1, 9, 16), (10, 11, 18, 19))),
        (((1, 9, 16), (4, 5, 6, 7)), ((1, 8, 17), (10, 11, 18, 19))),
    }
    assert three_three_patterns == expected_33

    a5 = []
    for z in product(Q, repeat=5):
        if tuple(sum(v[k] for v in z) % 3 for k in range(2)) != (0, 0):
            continue
        zero_proper = any(
            all(sum(z[j][k] for j in I) % 3 == 0 for k in range(2))
            for r in range(1, 5) for I in combinations(range(5), r)
        )
        if not zero_proper:
            a5.append(z)
    assert len(a5) == 720
    assert all(phi4([z[j] for j in range(5) if j != i]) == 1
               for z in a5 for i in range(5))

    by_cs = {c: {s: Counter() for s in (0, 1)} for c in (1, 2)}
    total = 0
    scalar_census = Counter()
    for z in product(Q, repeat=6):
        if tuple(sum(v[k] for v in z) % 3 for k in range(2)) != (0, 0):
            continue
        if not rank_two(z):
            continue
        sols = solve_mod3(cofactor_matrix(z), [2] * 6)
        if not sols:
            continue
        total += 1
        sset = {sum(a) % 3 for a in sols}
        assert len(sset) == 1
        s = next(iter(sset))
        c = phi4(z[2:])
        scalar_census[(c, s)] += 1
        if c in (1, 2):
            by_cs[c][s][z[:2]] += 1
    assert total == 23280
    assert scalar_census == Counter({(2, 1): 8064, (1, 1): 7344, (0, 1): 4992,
                                     (1, 0): 1728, (2, 0): 1152})

    pair_census = Counter()
    for c in (1, 2):
        target = (c - 1) % 3
        for s1 in (0, 1):
            for s2 in (0, 1):
                n = 0
                for p, np in by_cs[c][s1].items():
                    for q, nq in by_cs[c][s2].items():
                        if phi4((*p, *q)) == target:
                            n += np * nq
                pair_census[(c, s1, s2)] = n
    expected = {
        (1, 0, 0): 967680, (1, 0, 1): 3697920,
        (1, 1, 0): 3697920, (1, 1, 1): 12211776,
        (2, 0, 0): 552960, (2, 0, 1): 3428352,
        (2, 1, 0): 3428352, (2, 1, 1): 22947840,
    }
    assert pair_census == Counter(expected)
    # Global pair-free scalar conservation is s1+s2+s3=1.
    # The five-atom block contributes s1=2, so both six-tuple blocks
    # must have scalar total 1 (their local classification gives s in {0,1}).
    assert pair_census[(1, 1, 1)] == 12211776
    assert pair_census[(2, 1, 1)] == 22947840
    scalar_filtered_pairs = pair_census[(1, 1, 1)] + pair_census[(2, 1, 1)]
    assert scalar_filtered_pairs == 35159616
    candidate_pairs = sum(pair_census.values())
    assert candidate_pairs == 50932800 and 23280**2 == 541958400

    print("E-set pure-counts", dict(sorted(type_counts.items())))
    print("5-atoms", len(a5), "all deletion Phi4=1")
    print("six-tuples", total, "(c,s) census", dict(sorted(scalar_census.items())))
    print("3+2+2 candidate ordered projection pairs", dict(sorted(pair_census.items())))
    print("after global scalar conservation (s2=s3=1)", scalar_filtered_pairs)
    print("PASS", candidate_pairs, "of", 23280**2,
          "pairs survive quotient-only conditions (", round(candidate_pairs / (23280**2), 6), ")")


if __name__ == "__main__":
    main()
