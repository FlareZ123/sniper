#!/usr/bin/env python3
"""Finite new bridges in the scalar-C3 shared-third-mask proof.

Analytic Fourier/grid assertions are proved in the companion manuscript,
not inferred from these finite checks.
"""

import itertools
import json


PAIRS = tuple(itertools.combinations_with_replacement(range(3), 2))
BB = (1, 1)
# A and B have different colors.  These are all three partitions of
# {A,B,C} satisfying that requirement, up to color renaming.
PARTITIONS = ((0, 1, 0), (0, 1, 1), (0, 1, 2))


def signature(pair, partition):
    return tuple(sorted(partition[x] for x in pair))


def rectangle(dim, columns):
    domains = [set(PAIRS) for _ in range(1 << dim)]
    domains[-1] = {BB}
    changed = True
    while changed:
        changed = False
        for q, part in enumerate(columns):
            for x in range(1 << dim):
                if x & (1 << q):
                    continue
                y = x | (1 << q)
                xs = {signature(pair, part) for pair in domains[x]}
                ys = {signature(pair, part) for pair in domains[y]}
                nx = {pair for pair in domains[x] if signature(pair, part) in ys}
                ny = {pair for pair in domains[y] if signature(pair, part) in xs}
                if nx != domains[x] or ny != domains[y]:
                    changed = True
                    domains[x], domains[y] = nx, ny
    assert all(domains)
    assert all(0 not in pair for domain in domains for pair in domain)


def private_sets(cover):
    return tuple(
        mask & ~sum_union(cover[:i] + cover[i + 1 :]) for i, mask in enumerate(cover)
    )


def sum_union(masks):
    out = 0
    for mask in masks:
        out |= mask
    return out


def main():
    rectangle_counts = {}
    for dim in (1, 2, 3):
        count = 0
        for columns in itertools.product(PARTITIONS, repeat=dim):
            rectangle(dim, columns)
            count += 1
        rectangle_counts[dim] = count

    # Primaries p=0,q=1,r=2,u=3,v=4.  T={r,u,v}.
    T = 28
    r = 4
    pieces = tuple(m for m in range(32) if m & ~T == 0)
    saturation_checks = 0
    for p_part, q_part in itertools.product(pieces, repeat=2):
        if not p_part & (T ^ r):
            continue
        cover = (1 | p_part, 2 | q_part | r, T)
        assert sum_union(cover) == 31
        ps = private_sets(cover)
        assert ps[0] == 1 and ps[1] == 2
        # R is redundant or has a single private owner.  These are
        # respectively the forbidden two-cover and A56's excluded case.
        assert ps[2].bit_count() <= 1
        saturation_checks += 1

    # The same argument with p,q exchanged is symmetric.  Once every
    # owner has T-part contained in {r}, clearing r gives shared p,q;
    # lifting p and clearing T gives the common disjoint (1,2,2) cover.
    common_cover = (2, 1 | r, T ^ r)
    assert sum_union(common_cover) == 31
    assert sorted(x.bit_count() for x in private_sets(common_cover)) == [1, 2, 2]
    assert all(
        not a & b for a, b in itertools.combinations(common_cover, 2)
    )

    # Incomplete-complement cover p,c / q,c / r,b.  Saturation at r
    # produces p,c,r / q,c / b with singleton-private q and b.
    p, q, c, rr, b = (1 << i for i in range(5))
    wedge = (p | c, q | c, rr | b)
    assert sorted(x.bit_count() for x in private_sets(wedge)) == [1, 1, 2]
    new_cover = (p | c | rr, q | c, b)
    assert private_sets(new_cover) == (p | rr, q, b)
    assert sum_union(new_cover) == 31

    # Enumerate every minimal three-cover of five coordinates, and
    # verify the residual geometry used by the final classification.
    cover_counts = {"three_singleton_private": 0, "shared_triple": 0,
                    "wedge": 0, "disjoint": 0}
    for cover in itertools.combinations(range(1, 32), 3):
        if sum_union(cover) != 31:
            continue
        private = private_sets(cover)
        if any(not x for x in private):
            continue
        sizes = sorted(x.bit_count() for x in private)
        if sizes == [1, 1, 1]:
            cover_counts["three_singleton_private"] += 1
        elif sizes == [1, 2, 2]:
            assert all(not a & b for a, b in itertools.combinations(cover, 2))
            cover_counts["disjoint"] += 1
        elif sizes == [1, 1, 3]:
            assert any(mask.bit_count() == 3 for mask in cover)
            cover_counts["shared_triple"] += 1
        else:
            assert sizes == [1, 1, 2]
            third = next(i for i, pr in enumerate(private) if pr.bit_count() == 2)
            if cover[third].bit_count() == 3:
                cover_counts["shared_triple"] += 1
            else:
                assert all(mask.bit_count() == 2 for mask in cover)
                others = [cover[i] for i in range(3) if i != third]
                assert (others[0] & others[1]).bit_count() == 1
                assert not (cover[third] & (others[0] | others[1]))
                cover_counts["wedge"] += 1

    print(json.dumps({
        "status": "PASS",
        "no_A_rectangle_partition_profiles_by_dimension": rectangle_counts,
        "saturated_owner_obstructions": saturation_checks,
        "saturation_common_disjoint_cover": list(common_cover),
        "wedge_new_private_sets": list(private_sets(new_cover)),
        "minimal_three_cover_classification": cover_counts,
        "scope": "new finite cover/residue bridges; analytic Fourier argument separate",
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
