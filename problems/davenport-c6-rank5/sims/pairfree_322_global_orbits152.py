#!/usr/bin/env python3
"""Exact C2^3 quotient of the canonical (3,2,2) ordered lift candidates.

Uses the local six-projection cofactor solver and symmetric-square signature
from the adjacent exact scripts. The global incidence stabilizer preserving
P={0,1,2,8,9,16,17} acts on the two 2-pure blocks by coupled pair swaps.
The product-orbit census is computed from exact stabilizers, not by storing
all 50,932,800 candidate pairs.
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, permutations, product

from six_cofactor152 import Q, rank_two, cofactor_matrix, solve_mod3
from quotient_322_signature152 import phi4, pair_q, pair_pairing

PURE = {0, 1, 2, 8, 9, 16, 17}
SWAPS = ((0, 1), (2, 3), (4, 5))


def local_image(h, k):
    a, b, c, t = h
    x, y, z = k & 1, (k >> 1) & 1, (k >> 2) & 1
    return ((x + a*y + b*z + t) % 2) + 2*y + 4*((z + c*y) % 2)


def global_stabilizer():
    group = [((a, b, 0, t0), (a, b, 0, t1), (a, b, 0, t2))
             for a, b in product(range(2), repeat=2)
             for t0, t1, t2 in product(range(2), repeat=3)
             if (t0+t1+t2) % 2 == 0]

    def image(g, i):
        j, k = divmod(i, 8)
        return 8*j + local_image(g[j], k)

    pure_stabilizer = [g for g in group
                       if {image(g, i) for i in PURE} == PURE]
    assert len(group) == 16 and len(pure_stabilizer) == 8
    for g in pure_stabilizer:
        a, b, _, t0 = g[0]
        _, _, _, t1 = g[1]
        _, _, _, t2 = g[2]
        assert t0 == a and t2 == (a+t1) % 2
        # Six-projection order is [4,5,2,3,6,7] in each 2-pure block.
        u = ((b+t1) % 2, (a+t1) % 2, (a+b+t1) % 2)
        v = ((b+t2) % 2, (a+t2) % 2, (a+b+t2) % 2)
        phi_u = (u[2], u[0]^u[1]^u[2], u[0])
        assert v == phi_u
        order = [4, 5, 2, 3, 6, 7]
        for block, flips in ((1, u), (2, v)):
            actual = [local_image(g[block], k) for k in order]
            expected = order.copy()
            for j, (i, k) in enumerate(SWAPS):
                if flips[j]:
                    expected[i], expected[k] = expected[k], expected[i]
            assert actual == expected
    return pure_stabilizer


def act_tuple(z, g):
    z = list(z)
    for j, (i, k) in enumerate(SWAPS):
        if (g >> j) & 1:
            z[i], z[k] = z[k], z[i]
    return tuple(z)


def signature(z):
    return phi4(z[2:]), pair_q(z[0], z[1])


def pairing_key_ok(left, right):
    c, q = left
    c2, q2 = right
    return c in (1, 2) and c2 == c and pair_pairing(q, q2) == (c-1) % 3


def phi(g):
    u0, u1, u2 = (g >> 0) & 1, (g >> 1) & 1, (g >> 2) & 1
    v0, v1, v2 = u2, u0 ^ u1 ^ u2, u0
    return v0 | (v1 << 1) | (v2 << 2)


def pullback_mask(mask):
    return sum(1 << g for g in range(8) if (mask >> phi(g)) & 1)


assert {phi(g) for g in range(8)} == set(range(8))


def main():
    global_stabilizer()

    # Enumerate 23,280 ordered six-tuples via the 124 valid multisets.
    # The cofactor equation's scalar total is unique on each tuple and
    # invariant under coordinate permutations; only the tuple is needed here.
    tuples = set()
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
            z = tuple(z0[j] for j in perm)
            tuples.add(z)
            scalar_by_tuple[z] = scalar

    assert len(tuples) == 23280
    assert len(scalar_by_tuple) == len(tuples)

    # The C2^3 action swaps (z0,z1), (z2,z3), (z4,z5). It preserves the
    # cofactor-solvability, scalar total, and the 56-key quotient signature.
    for z in tuples:
        key, scalar = signature(z), scalar_by_tuple[z]
        for g in range(8):
            w = act_tuple(z, g)
            assert w in tuples
            assert signature(w) == key
            assert scalar_by_tuple[w] == scalar

    # Exact tuple orbits and stabilizers under the first-block C2^3 action.
    seen = set()
    local_orbit_sizes = Counter()
    state_counts = Counter()  # (signature, stabilizer bitmask) -> tuple count
    for z in sorted(tuples):
        if z in seen:
            continue
        orb = {act_tuple(z, g) for g in range(8)}
        seen |= orb
        stab = {g for g in range(8) if act_tuple(z, g) == z}
        assert len(orb) * len(stab) == 8
        mask = sum(1 << g for g in stab)
        assert 0 in stab and all((x ^ y) in stab for x in stab for y in stab)
        local_orbit_sizes[len(orb)] += 1
        state_counts[signature(z), mask] += len(orb)
    assert len(seen) == len(tuples)
    assert local_orbit_sizes == Counter({1: 48, 2: 432, 4: 1368, 8: 2112})
    assert sum(state_counts.values()) == 23280

    # The global pure-set stabilizer is a diagonal C2^3 action: if g swaps
    # the three pairs in block 1, block 2 swaps them by phi(g). For transitive
    # local orbits with stabilizers H1,H2, the product orbit size is
    # 8/|H1 intersect phi^{-1}(H2)| (the group is abelian).
    by_key = defaultdict(list)
    for (key, mask), count in state_counts.items():
        by_key[key].append((mask, count))

    candidate_pairs = 0
    pair_orbit_count = 0
    pair_orbit_sizes = Counter()
    compatible_key_pairs = 0
    for key1, left_classes in by_key.items():
        for key2, right_classes in by_key.items():
            if not pairing_key_ok(key1, key2):
                continue
            compatible_key_pairs += 1
            for h1, n1 in left_classes:
                for h2, n2 in right_classes:
                    n_pairs = n1 * n2
                    intersection_size = (h1 & pullback_mask(h2)).bit_count()
                    assert intersection_size in (1, 2, 4, 8)
                    orbit_size = 8 // intersection_size
                    assert n_pairs % orbit_size == 0
                    n_orbits = n_pairs // orbit_size
                    candidate_pairs += n_pairs
                    pair_orbit_count += n_orbits
                    pair_orbit_sizes[orbit_size] += n_orbits

    assert compatible_key_pairs == 268
    assert candidate_pairs == 50_932_800
    assert pair_orbit_count == 6_479_424
    assert pair_orbit_sizes == Counter({1: 576, 2: 23_040,
                                        4: 190_080, 8: 6_265_728})
    assert sum(size * count for size, count in pair_orbit_sizes.items()) == candidate_pairs

    print("pure-set stabilizer: order 8, isomorphic to C2^3")
    print("block-1/block-2 pair-swap coupling: phi(u0,u1,u2)=(u2,u0+u1+u2,u0)")
    print("ordered local six-tuples:", len(tuples))
    print("local tuple orbits:", sum(local_orbit_sizes.values()),
          "size histogram:", dict(sorted(local_orbit_sizes.items())))
    print("compatible ordered signature-key pairs:", compatible_key_pairs)
    print("candidate ordered tuple pairs:", candidate_pairs)
    print("global diagonal C2^3 orbits:", pair_orbit_count)
    print("global pair orbit-size histogram:", dict(sorted(pair_orbit_sizes.items())))
    print("PASS")


if __name__ == "__main__":
    main()
