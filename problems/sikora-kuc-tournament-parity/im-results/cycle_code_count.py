"""Exhaustively verify the affine cycle-code fibre count for small r.

For a tournament orientation on K_r, record the parity vector of its
outdegrees. Every feasible vector (whose coordinate sum is C(r,2) mod 2)
should have exactly 2^((r-1)(r-2)/2) preimages.
"""

from collections import Counter
from itertools import combinations


def verify(r):
    edges = list(combinations(range(r), 2))
    counts = Counter()
    for mask in range(1 << len(edges)):
        parity = [0] * r
        for k, (i, j) in enumerate(edges):
            if (mask >> k) & 1:
                parity[i] ^= 1
            else:
                parity[j] ^= 1
        counts[tuple(parity)] += 1

    expected_sum = (r * (r - 1) // 2) % 2
    expected_count = 1 << ((r - 1) * (r - 2) // 2)
    feasible = [v for v in counts if sum(v) % 2 == expected_sum]

    assert len(feasible) == 1 << (r - 1)
    assert len(counts) == len(feasible)
    assert set(counts.values()) == {expected_count}

    return {
        "r": r,
        "orientations": 1 << len(edges),
        "feasible_parity_vectors": len(feasible),
        "orientations_per_vector": expected_count,
        "fraction_per_vector": f"1/{1 << (r - 1)}",
    }


if __name__ == "__main__":
    for r in (2, 4, 6):
        print(verify(r))
