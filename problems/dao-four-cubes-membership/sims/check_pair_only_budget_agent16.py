#!/usr/bin/env python3
"""Independent exact-integer audit of Agent 51's pair-only budget floors."""

EXPECTED = {
    12: (32, 48, 5, 11, 11, 2),
    13: (31, 46, 3, 13, 12, 3),
    14: (31, 46, 3, 13, 12, 3),
    15: (31, 46, 3, 13, 12, 3),
    16: (30, 45, 2, 14, 13, 4),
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

    # Exhaust every ordered integer simple-degree triple allowed by the
    # global bounds. This independently checks the smallest-degree floor.
    triples = []
    for s1 in range(tmax + 1):
        for s2 in range(s1 + 1):
            t = s1 + s2
            if t > tmax:
                continue
            for s3 in range(s2 + 1):
                if s1 + s2 + s3 >= 43:
                    triples.append((s1, s2, s3))
    assert triples, (k, tmax)
    assert min(t[2] for t in triples) == smallest_simple, (k, min(t[2] for t in triples))
    assert max(t[0] for t in triples) <= sigma_upper, (k, max(t[0] for t in triples))

    actual = (tmax, smax, slack, support, smallest_simple, per_partition_repeat)
    assert actual == EXPECTED[k], (k, actual, EXPECTED[k])
    assert 81 * tmax + 33 * k <= 3012
    assert 81 * (tmax + 1) + 33 * k > 3012
    return actual, len(triples)


def main():
    total = 0
    for k in range(12, 17):
        result, count = audit_contact(k)
        total += count
        print(f"k={k}: T<={result[0]}, S<={result[1]}, H2+Lambda<={result[2]}, "
              f"D-H2>={result[3]}, sigma_min>={result[4]}, D_s>={result[5]}; "
              f"ordered simple triples={count}")
    print(f"PASS: exact floors and {total} ordered simple-degree triples checked")


if __name__ == "__main__":
    main()
