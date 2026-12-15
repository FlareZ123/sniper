#!/usr/bin/env python3
"""Independent exhaustive check of the direct earliest-donor formula.

The candidate's implementation scans donor blocks. This test derives the
closed-form earliest donor from Agent22's lemma, then compares the resulting
successor with the scan for every valid tuple in every barrier region over all
positive odd cyclic block compositions through total size 11. The scan is only
the comparison target; literal subset-oracle checks live in regional_review22.py.
"""
from itertools import combinations
from region_algorithm import Cyclic


def compositions(n, q):
    for cuts in combinations(range(1, n), q - 1):
        p = (0,) + cuts + (n,)
        yield tuple(b - a for a, b in zip(p, p[1:]))


def direct_successor(c, A, s):
    """Closed-form first donor and its minimal wrapped successor."""
    k, r = c.k, c.r
    assert k >= 2 and c.in_region(A, s)
    left = c.left(s)
    donor = max(c.block(A[-1]), c.block(A[-2]) + 1,
                c.block(left) + r + 1)
    if donor > c.block(c.R(s)):
        return None
    h = c.start(donor - r)
    prefix = [max(A[0], h)]
    for i in range(1, k - 1):
        prefix.append(max(A[i], prefix[-1] + 1))
    recipient = max(left, c.start(c.block(prefix[-1]) - r))
    # These are consequences of the direct-donor lemma; assert them rather
    # than silently treating a failed candidate as an absent donor.
    assert prefix[0] <= s, (c.sizes, k, A, s, donor, prefix)
    assert prefix[-1] < c.start(donor), (c.sizes, k, A, s, donor, prefix)
    assert recipient < h, (c.sizes, k, A, s, donor, recipient, h)
    answer = (recipient, *prefix)
    assert c.in_region(answer, s), (c.sizes, k, A, s, answer)
    return answer


def main():
    instances = tuples = defined = 0
    for n in range(3, 12):
        for q in range(3, min(n, 9) + 1, 2):
            for sizes in compositions(n, q):
                probe = Cyclic(sizes, 2)
                alpha = probe.alpha
                for k in range(2, alpha + 1):
                    c = Cyclic(sizes, k)
                    for s in c.barriers:
                        left = c.left(s)
                        for A in combinations(range(left, s + k), k):
                            if not c.in_region(A, s):
                                continue
                            closed = direct_successor(c, A, s)
                            scanned = c.F(A, s)
                            assert closed == scanned, (
                                "direct donor mismatch", sizes, k, s, A,
                                closed, scanned
                            )
                            tuples += 1
                            defined += closed is not None
                    instances += 1
    print("PASS direct earliest-donor theorem",
          "instances=", instances,
          "region-tuples=", tuples,
          "defined-successors=", defined)


if __name__ == "__main__":
    main()
