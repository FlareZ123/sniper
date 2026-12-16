#!/usr/bin/env python3
"""Independent Burnside verification of the coupled C2^3 candidate orbits.

The first six-tuple is acted on by g and the second by phi(g), where
phi(u0,u1,u2)=(u2,u0+u1+u2,u0).  Fixed candidate-pair counts are computed
from exact local tuple/signature/scalar histograms, then Burnside's lemma
gives the orbit count without using the stabilizer-intersection formula.
"""
from collections import Counter
from itertools import combinations_with_replacement, permutations

from six_cofactor152 import Q, rank_two, cofactor_matrix, solve_mod3
from quotient_322_signature152 import phi4, pair_q, pair_pairing


SWAPS = ((0, 1), (2, 3), (4, 5))


def act_tuple(z, g):
    z = list(z)
    for j, (i, k) in enumerate(SWAPS):
        if (g >> j) & 1:
            z[i], z[k] = z[k], z[i]
    return tuple(z)


def coupled_second(g):
    u0, u1, u2 = (g >> 0) & 1, (g >> 1) & 1, (g >> 2) & 1
    v0, v1, v2 = u2, u0 ^ u1 ^ u2, u0
    return v0 | (v1 << 1) | (v2 << 2)


def signature(z):
    return (phi4(z[2:]), pair_q(z[0], z[1]))


def local_tuple_census():
    scalar_by_tuple = {}
    for z0 in combinations_with_replacement(Q, 6):
        if tuple(sum(v[k] for v in z0) % 3 for k in range(2)) != (0, 0):
            continue
        if not rank_two(z0):
            continue
        solutions = solve_mod3(cofactor_matrix(z0), [2] * 6)
        if not solutions:
            continue
        scalar_totals = {sum(a) % 3 for a in solutions}
        assert len(scalar_totals) == 1
        scalar = next(iter(scalar_totals))
        for perm in permutations(range(6)):
            scalar_by_tuple[tuple(z0[j] for j in perm)] = scalar
    assert len(scalar_by_tuple) == 23280
    return scalar_by_tuple


def main():
    tuples = local_tuple_census()
    assert {coupled_second(g) for g in range(8)} == set(range(8))
    for g in range(8):
        for h in range(8):
            assert coupled_second(g ^ h) == (coupled_second(g) ^ coupled_second(h))

    for z, scalar in tuples.items():
        for g in range(8):
            w = act_tuple(z, g)
            assert tuples[w] == scalar
            assert signature(w) == signature(z)

    fixed_hist = {}
    fixed_tuple_counts = {}
    for g in range(8):
        hist = Counter()
        for z, scalar in tuples.items():
            if act_tuple(z, g) == z:
                hist[(signature(z), scalar)] += 1
        fixed_hist[g] = hist
        fixed_tuple_counts[g] = sum(hist.values())

    fixed_pairs = {}
    for g in range(8):
        left, right = fixed_hist[g], fixed_hist[coupled_second(g)]
        count = 0
        for (key, _scalar), n_left in left.items():
            c, q = key
            if c not in (1, 2):
                continue
            for (key2, _scalar2), n_right in right.items():
                c2, q2 = key2
                if c2 == c and pair_pairing(q, q2) == (c - 1) % 3:
                    count += n_left * n_right
        fixed_pairs[g] = count

    assert fixed_tuple_counts == {
        0: 23280, 1: 2448, 2: 2448, 3: 336,
        4: 2448, 5: 336, 6: 336, 7: 48,
    }
    assert fixed_pairs == {
        0: 50932800, 1: 112320, 2: 537408, 3: 67392,
        4: 67392, 5: 5184, 6: 112320, 7: 576,
    }

    burnside_sum = sum(fixed_pairs.values())
    assert burnside_sum == 51835392
    assert burnside_sum % 8 == 0
    orbit_count = burnside_sum // 8
    assert orbit_count == 6479424

    print("fixed local tuple counts:", dict(sorted(fixed_tuple_counts.items())))
    print("fixed ordered candidate-pair counts:", dict(sorted(fixed_pairs.items())))
    print("Burnside fixed-point sum:", burnside_sum)
    print("exact C2^3 orbit count:", orbit_count)
    print("PASS")


if __name__ == "__main__":
    main()
