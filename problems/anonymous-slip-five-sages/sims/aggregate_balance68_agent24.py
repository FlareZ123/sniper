#!/usr/bin/env python3
"""Exact aggregate color-balance polytope for one observer's 80 other views.

Each of the observer's 20 local views has six compatible seatings. Their six
residual four-slip histograms are distinct, so their total color-count vector
is one of the 160 local profiles. Each of the other 80 local views occurs in
exactly six residual slots across the 20 observer views. This script computes
all 20-fold sums of the 160 local profiles with exact Python-integer bitsets,
then verifies that after division by six the attainable 80-view color counts
are exactly those satisfying the three symmetric linear inequalities.
"""
from itertools import combinations
import hashlib
import json

D4 = [(a, b, 4-a-b) for a in range(5) for b in range(5-a)]
LOCAL = sorted({tuple(map(sum, zip(*ss))) for ss in combinations(D4, 6)})
assert len(D4) == 15
assert len(list(combinations(D4, 6))) == 5005
assert len(LOCAL) == 160


def reachable_aggregate():
    # Row x is a bitset of attainable y values for a partial sum (x,y,z).
    dp = [1]
    for _ in range(20):
        nd = [0] * (len(dp) + 24)
        for a, b, c in LOCAL:
            for x, bits in enumerate(dp):
                if bits:
                    nd[x+a] |= bits << b
        dp = nd
    out = set()
    for x, bits in enumerate(dp):
        y = 0
        while bits:
            if bits & 1:
                z = 480-x-y
                if x % 6 == y % 6 == z % 6 == 0:
                    out.add((x//6, y//6, z//6))
            bits >>= 1
            y += 1
    return out


def linear_aggregate():
    out = set()
    for x in range(81):
        for y in range(81-x):
            z = 80-x-y
            v = (x, y, z)
            if min(v) < 4:
                continue
            if any(3*v[c] + v[d] < 44 or 3*v[c] + 2*v[d] < 67
                   for c in range(3) for d in range(3) if c != d):
                continue
            out.add(v)
    return out


if __name__ == "__main__":
    exact = reachable_aggregate()
    linear = linear_aggregate()
    print("four-slip types:", len(D4))
    print("six-subsets:", 5005)
    print("local profiles:", len(LOCAL))
    print("reachable 80-view count vectors:", len(exact))
    print("linear-inequality vectors:", len(linear))
    print("exact equality:", exact == linear)
    print("minimum coordinate:", min(min(v) for v in exact))
    print("max coordinate:", max(max(v) for v in exact))
    assert exact == linear
    payload = {
        "local_profiles": LOCAL,
        "aggregate_count": len(exact),
        "aggregate_sha256": hashlib.sha256(
            json.dumps(sorted(exact)).encode()
        ).hexdigest(),
    }
    print("aggregate sha256:", payload["aggregate_sha256"])
