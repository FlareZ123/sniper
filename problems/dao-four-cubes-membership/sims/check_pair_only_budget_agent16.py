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
              f"simple triples={count}; profile classes={len(profiles)}")
    assert profile_classes(16) == EXPECTED_K16
    print(f"PASS: {total} ordered simple-degree triples and the exact five-class k=16 profile list")


if __name__ == "__main__":
    main()
