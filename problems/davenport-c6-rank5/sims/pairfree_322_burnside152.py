#!/usr/bin/env python3
"""Independent Burnside verification of the coupled C2^3 candidate orbits.

The first six-tuple is acted on by g and the second by phi(g), where
phi(u0,u1,u2)=(u2,u0+u1+u2,u0).  Fixed candidate-pair counts are computed
from exact local tuple/signature/scalar histograms, then Burnside's lemma
gives the orbit count without using the stabilizer-intersection formula.
"""
from collections import Counter
from itertools import combinations_with_replacement, permutations, product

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

    # Möbius inversion on the full subgroup lattice refines the orbit-size
    # histogram into exact stabilizer-subgroup types.
    subgroups = []
    for mask in range(1 << 8):
        subgroup = frozenset(g for g in range(8) if (mask >> g) & 1)
        if 0 in subgroup and all((g ^ h) in subgroup for g in subgroup for h in subgroup):
            subgroups.append(subgroup)
    assert len(subgroups) == 16

    def fixed_histogram(subgroup, second=False):
        acting_elements = {coupled_second(g) for g in subgroup} if second else subgroup
        hist = Counter()
        for z, scalar in tuples.items():
            if all(act_tuple(z, h) == z for h in acting_elements):
                hist[(signature(z), scalar)] += 1
        return hist

    def fixed_pairs_for_subgroup(subgroup):
        left = fixed_histogram(subgroup, False)
        right = fixed_histogram(subgroup, True)
        count = 0
        for (key, _scalar), n_left in left.items():
            c, q = key
            if c not in (1, 2):
                continue
            for (key2, _scalar2), n_right in right.items():
                c2, q2 = key2
                if c2 == c and pair_pairing(q, q2) == (c - 1) % 3:
                    count += n_left * n_right
        return count

    fixed_by_subgroup = {
        subgroup: fixed_pairs_for_subgroup(subgroup) for subgroup in subgroups
    }
    for g in range(8):
        assert fixed_by_subgroup[frozenset((0, g))] == fixed_pairs[g]

    # F(H) = sum_{K >= H} E(K), where E(K) counts points with exact
    # stabilizer K. Descending inclusion-order inversion gives E(H).
    exact_stabilizer_points = {}
    for subgroup in sorted(subgroups, key=len, reverse=True):
        exact_stabilizer_points[subgroup] = fixed_by_subgroup[subgroup] - sum(
            exact_stabilizer_points[larger]
            for larger in exact_stabilizer_points if subgroup < larger
        )
    assert all(n >= 0 for n in exact_stabilizer_points.values())
    assert sum(exact_stabilizer_points.values()) == 50932800

    exact_stabilizer_orbits = {
        tuple(sorted(subgroup)): exact_stabilizer_points[subgroup] * len(subgroup) // 8
        for subgroup in subgroups if exact_stabilizer_points[subgroup]
    }
    assert all(
        exact_stabilizer_points[subgroup] * len(subgroup) % 8 == 0
        for subgroup in subgroups
    )
    expected_stabilizer_orbits = {
        (0,): 6265728,
        (0, 1): 22176,
        (0, 2): 123264,
        (0, 3): 10944,
        (0, 4): 10944,
        (0, 5): 576,
        (0, 6): 22176,
        (0, 1, 2, 3): 10944,
        (0, 1, 4, 5): 576,
        (0, 2, 4, 6): 10944,
        (0, 3, 5, 6): 576,
        (0, 1, 2, 3, 4, 5, 6, 7): 576,
    }
    assert exact_stabilizer_orbits == expected_stabilizer_orbits

    orbit_size_histogram = Counter()
    for subgroup in subgroups:
        orbit_size_histogram[8 // len(subgroup)] += exact_stabilizer_orbits.get(
            tuple(sorted(subgroup)), 0
        )
    assert orbit_size_histogram == Counter({
        8: 6265728, 4: 190080, 2: 23040, 1: 576
    })
    assert sum(exact_stabilizer_orbits.values()) == orbit_count

    # GL_2(3) acts simultaneously on all six F_3^2 vectors in both
    # blocks. It commutes with the pair swaps, so the product group has
    # order 8*48=384. Check the full finite invariance before using Burnside.
    def mat_vec(A, v):
        a, b, c, d = A
        x, y = v
        return ((a*x + b*y) % 3, (c*x + d*y) % 3)

    def mat_mul(A, B):
        a, b, c, d = A
        e, f, g, h = B
        return ((a*e + b*g) % 3, (a*f + b*h) % 3,
                (c*e + d*g) % 3, (c*f + d*h) % 3)

    def mat_inv(A):
        a, b, c, d = A
        det = (a*d - b*c) % 3
        invdet = 1 if det == 1 else 2
        return (d*invdet % 3, (-b*invdet) % 3,
                (-c*invdet) % 3, a*invdet % 3)

    def act_tuple_gl(z, g, A):
        return tuple(mat_vec(A, v) for v in act_tuple(z, g))

    gl2 = [
        (a, b, c, d)
        for a, b, c, d in product(range(3), repeat=4)
        if (a*d - b*c) % 3 != 0
    ]
    assert len(gl2) == 48

    for A in gl2:
        for z in product(Q, repeat=4):
            assert phi4(tuple(mat_vec(A, v) for v in z)) == phi4(z)
        for z, scalar in tuples.items():
            w = tuple(mat_vec(A, v) for v in z)
            assert tuples[w] == scalar
        for a, b, c, d in product(Q, repeat=4):
            assert pair_pairing(
                pair_q(mat_vec(A, a), mat_vec(A, b)),
                pair_q(mat_vec(A, c), mat_vec(A, d))
            ) == pair_pairing(pair_q(a, b), pair_q(c, d))

    # GL_2(3) conjugacy classes; fixed-pair counts are constant on each
    # class because conjugation is implemented by the same value action
    # on both blocks and commutes with all position swaps.
    remaining = set(gl2)
    conjugacy_classes = []
    while remaining:
        A = min(remaining)
        conjugates = {
            mat_mul(mat_mul(B, A), mat_inv(B)) for B in gl2
        }
        assert conjugates <= remaining
        conjugacy_classes.append((A, conjugates))
        remaining -= conjugates
    assert sorted(len(C) for _, C in conjugacy_classes) == [1, 1, 6, 6, 6, 8, 8, 12]

    def fixed_pair_count_gl(g, A):
        left = Counter()
        right = Counter()
        for z, scalar in tuples.items():
            if act_tuple_gl(z, g, A) == z:
                left[(signature(z), scalar)] += 1
            if act_tuple_gl(z, coupled_second(g), A) == z:
                right[(signature(z), scalar)] += 1
        count = 0
        for (key, _scalar), n_left in left.items():
            c, q = key
            if c not in (1, 2):
                continue
            for (key2, _scalar2), n_right in right.items():
                c2, q2 = key2
                if c2 == c and pair_pairing(q, q2) == (c - 1) % 3:
                    count += n_left * n_right
        return count

    identity_matrix = (1, 0, 0, 1)
    negative_identity = (2, 0, 0, 2)
    identity_fixed = [50932800, 112320, 537408, 67392, 67392, 5184, 112320, 576]
    involution_fixed = [0, 0, 0, 0, 0, 256, 0, 4416]
    negative_identity_fixed = [0, 0, 0, 0, 0, 0, 0, 9216]
    product_fixed_sum = 0
    gl2_fixed_orbits = {}
    class_rows = []
    for A, conjugates in conjugacy_classes:
        counts = [fixed_pair_count_gl(g, A) for g in range(8)]
        if A == identity_matrix:
            assert len(conjugates) == 1 and counts == identity_fixed
        elif A == negative_identity:
            assert len(conjugates) == 1 and counts == negative_identity_fixed
        elif len(conjugates) == 12:
            assert mat_mul(A, A) == identity_matrix and A not in (identity_matrix, negative_identity)
            assert counts == involution_fixed
        else:
            assert counts == [0] * 8
        class_sum = sum(counts)
        product_fixed_sum += len(conjugates) * class_sum
        gl2_fixed_orbits[A] = class_sum // 8
        class_rows.append((len(conjugates), A, counts))

    assert product_fixed_sum == 51900672
    assert product_fixed_sum % 384 == 0
    product_orbits = product_fixed_sum // 384
    assert product_orbits == 135158

    # Equivalently GL_2(3) acts on the 6,479,424 C2^3-orbits.
    gl2_burnside_sum = sum(
        len(C) * gl2_fixed_orbits[A] for A, C in conjugacy_classes
    )
    assert gl2_burnside_sum == 6487584
    assert gl2_burnside_sum // 48 == product_orbits
    assert gl2_fixed_orbits[identity_matrix] == 6479424
    assert gl2_fixed_orbits[negative_identity] == 1152
    for A, C in conjugacy_classes:
        if len(C) == 12:
            assert gl2_fixed_orbits[A] == 584
        elif A not in (identity_matrix, negative_identity):
            assert gl2_fixed_orbits[A] == 0

    print("GL2(3) conjugacy-class fixed-pair counts:", class_rows)
    print("product-group fixed-pair sum:", product_fixed_sum)
    print("exact C2^3 x GL2(3) orbit count:", product_orbits)
    print("GL2(3) Burnside sum on C2^3-orbits:", gl2_burnside_sum)

    print("fixed local tuple counts:", dict(sorted(fixed_tuple_counts.items())))
    print("fixed ordered candidate-pair counts:", dict(sorted(fixed_pairs.items())))
    print("Burnside fixed-point sum:", burnside_sum)
    print("exact C2^3 orbit count:", orbit_count)
    print("exact stabilizer-subgroup orbit counts:", dict(sorted(exact_stabilizer_orbits.items())))
    print("orbit-size histogram:", dict(sorted(orbit_size_histogram.items())))
    print("PASS")


if __name__ == "__main__":
    main()
