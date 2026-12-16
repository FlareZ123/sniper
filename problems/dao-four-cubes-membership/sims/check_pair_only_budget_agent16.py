#!/usr/bin/env python3
"""Independent exact-integer audit of Agent 51's pair-only budget floors."""

from itertools import product

EXPECTED = {
    12: (32, 48, 5, 11, 11, 2),
    13: (31, 46, 3, 13, 12, 3),
    14: (31, 46, 3, 13, 12, 3),
    15: (31, 46, 3, 13, 12, 3),
    16: (30, 45, 2, 14, 13, 4),
}
EXPECTED_PROFILE_COUNTS = {12: 45, 13: 13, 14: 13, 15: 13, 16: 5}
EXPECTED_K16 = {
    (0, ((15, 5, 0), (15, 5, 0), (13, 6, 0))),
    (0, ((15, 5, 0), (15, 5, 0), (14, 6, 1))),
    (0, ((15, 6, 2), (15, 5, 0), (15, 5, 0))),
    (0, ((17, 4, 0), (13, 6, 0), (13, 6, 0))),
    (2, ((15, 5, 0), (15, 5, 0), (15, 5, 0))),
}
REFINED_K16 = (2, ((15, 5, 0), (15, 5, 0), (15, 5, 0)))


def audit_contact(k):
    tmax = (3012 - 33 * k) // 81
    smax = (3 * tmax) // 2
    slack = smax - 43
    feasible_support = []
    for lam in range(33):
        if (32 - lam) % 2:
            continue
        d = (32 - lam) // 2
        for h2 in range(max(-1, slack - lam) + 1):
            if h2 + lam <= slack:
                feasible_support.append(d - h2)
    support = min(feasible_support)
    smallest_simple = 43 - tmax
    sigma_upper = tmax - smallest_simple
    per_partition_repeat = (25 - sigma_upper + 1) // 2

    triples = []
    for s1 in range(tmax + 1):
        for s2 in range(s1 + 1):
            if s1 + s2 > tmax:
                continue
            for s3 in range(s2 + 1):
                if s1 + s2 + s3 >= 43:
                    triples.append((s1, s2, s3))
    assert triples, (k, tmax)
    assert min(t[2] for t in triples) == smallest_simple
    assert max(t[0] for t in triples) <= sigma_upper

    actual = (tmax, smax, slack, support, smallest_simple, per_partition_repeat)
    assert actual == EXPECTED[k], (k, actual, EXPECTED[k])
    assert 81 * tmax + 33 * k <= 3012
    assert 81 * (tmax + 1) + 33 * k > 3012
    return actual, len(triples)


def profile_classes(k):
    """Enumerate partition-wise integer profiles modulo partition order."""
    tmax = (3012 - 33 * k) // 81
    slack = (3 * tmax) // 2 - 43
    dmin = 2 if k == 12 else 3 if k <= 15 else 4
    profiles = set()
    for lam in range(0, 33, 2):
        total_d = (32 - lam) // 2
        for ds in product(range(dmin, total_d + 1), repeat=3):
            if sum(ds) != total_d:
                continue
            for hs in product(*(range(d + 1) for d in ds)):
                total_h = sum(hs)
                if total_h + lam > slack:
                    continue
                sigmas = tuple(25 + h - 2 * d for h, d in zip(hs, ds))
                if min(sigmas) < 0 or sum(sigmas) < 43:
                    continue
                if sum(sorted(sigmas, reverse=True)[:2]) > tmax:
                    continue
                profiles.add((lam, tuple(sorted(zip(sigmas, ds, hs), reverse=True))))
    return profiles


def main():
    total = 0
    for k in range(12, 17):
        result, count = audit_contact(k)
        total += count
        profiles = profile_classes(k)
        assert len(profiles) == EXPECTED_PROFILE_COUNTS[k], (k, len(profiles))
        print(f"k={k}: T<={result[0]}, S<={result[1]}, H2+Lambda<={result[2]}, "
              f"D-H2>={result[3]}, sigma_min>={result[4]}, D_s>={result[5]}; "
              f"simple triples={count}; scalar profile classes={len(profiles)}")

    k16 = profile_classes(16)
    assert k16 == EXPECTED_K16
    # The residual-Jacobian argument gives deg(E0)=Lambda/2-Omega >= 1,
    # hence Lambda >= 2. Intersecting this with H2+Lambda <= 2 leaves
    # exactly one profile, with all three partitions identical.
    refined = {profile for profile in k16 if profile[0] >= 2}
    assert refined == {REFINED_K16}, refined
    lam, parts = REFINED_K16
    assert lam == 2 and sum(x[2] for x in parts) == 0
    assert all((sigma, d, h) == (15, 5, 0) for sigma, d, h in parts)
    # For the distinguished pair sum, its restriction to L_i has order 16.
    # In the a=4,5 branch every simple component through p is transverse,
    # so 15 total simple degree cannot account for all 16 intersection units.
    assert parts[0][0] == 15 < 16
    feasible_local = set()
    for q in range(16):
        for repeated_contact in range(9):
            if 16 == q + 2 * repeated_contact and (15 - q) % 3 == 0 and q <= 5:
                feasible_local.add((q, repeated_contact))
    assert feasible_local == {(0, 8)}, feasible_local

    feasible_onpoint = set()
    for onpoint_degree in range(1, 6):
        for offpoint_degree in range(6):
            if onpoint_degree + offpoint_degree == 5 and offpoint_degree % 3 == 0:
                feasible_onpoint.add(onpoint_degree)
    assert feasible_onpoint == {2, 5}, feasible_onpoint
    print(f"PASS: {total} ordered simple-degree triples; unique residual-Jacobian k=16 profile; five-flex-line local pattern {sorted(feasible_local)}")
    

if __name__ == "__main__":
    main()


# Component-wide divisor congruence, with branch counts on the residual scheme.
def possible_common_degrees(degree, contact_at_p, branch_cap):
    return [c for c in range(branch_cap + 1)
            if (contact_at_p + c - degree) % 3 == 0]

# Lines have one branch; an irreducible rational cubic has at most two.
assert possible_common_degrees(1, 1, 1) == [0]   # k=14/15 line through p
assert possible_common_degrees(1, 0, 1) == [1]   # k=14/15 line away from p
assert possible_common_degrees(3, 1, 2) == [2]   # k=15 cubic through p: nodal at q
assert possible_common_degrees(3, 0, 2) == [0]   # k=15 cubic away from p
assert possible_common_degrees(3, 1, 4) == [2]   # k=14 cubic through p
assert possible_common_degrees(3, 0, 4) == [0, 3] # k=14 cubic away from p
assert possible_common_degrees(1, 1, 0) == [0]   # k=16 line through p
assert possible_common_degrees(3, 1, 0) == []    # k=16 cubic through p
assert possible_common_degrees(3, 0, 0) == [0]   # k=16 cubic away from p
assert possible_common_degrees(1, 0, 0) == []    # k=16 line away from p


# Scalar-collapse simple-degree profiles and line/cubic consequences.
profiles45 = [
    (a, b, c)
    for a in range(14, 18)
    for b in range(a, 18)
    for c in range(b, 18)
    if a + b + c == 45 and b + c <= 31
]
profiles46 = [
    (a, b, c)
    for a in range(15, 18)
    for b in range(a, 18)
    for c in range(b, 18)
    if a + b + c == 46 and b + c <= 31
]
assert profiles45 == [(14, 14, 17), (14, 15, 16), (15, 15, 15)]
assert profiles46 == [(15, 15, 16)]
for sigma in (14, 15, 16, 17):
    assert min(c for c in range(10) if sigma <= 10 + 3*c) >= 2
assert all(sigma <= 15 or min(c for c in range(6) if sigma <= 15 + 3*c) >= 1
           for sigma in (14, 15, 16, 17))
