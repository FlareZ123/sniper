#!/usr/bin/env python3
"""Exact compression of the canonical (3,2,2) quotient-only pair census."""
from collections import Counter
from itertools import product
from six_cofactor152 import Q, phi4, rank_two, cofactor_matrix, solve_mod3


def main():
    signatures = Counter()
    ordered = 0
    for z in product(Q, repeat=6):
        if tuple(sum(v[k] for v in z) % 3 for k in range(2)) != (0, 0):
            continue
        if not rank_two(z):
            continue
        solutions = solve_mod3(cofactor_matrix(z), [2] * 6)
        if not solutions:
            continue
        scalar_totals = {sum(a) % 3 for a in solutions}
        assert len(scalar_totals) == 1
        s = next(iter(scalar_totals))
        c = phi4(z[2:])
        # The twelve quotient-only identities see only the distinguished
        # unordered pair, the multiset of the other four, and (s,c).
        signature = (s, c, tuple(sorted(z[:2])), tuple(sorted(z[2:])))
        signatures[signature] += 1
        ordered += 1

    assert ordered == 23280
    assert len(signatures) == 940
    assert max(signatures.values()) == 48
    by_local_type = Counter()
    for (s, c, _, _), multiplicity in signatures.items():
        by_local_type[s, c] += multiplicity
    assert by_local_type == Counter({(1, 2): 8064, (1, 1): 7344,
                                     (1, 0): 4992, (0, 1): 1728,
                                     (0, 2): 1152})

    items = list(signatures.items())
    pair_counts = Counter()
    signature_pairs = 0
    for i, (left, left_weight) in enumerate(items):
        s, c, pair, _ = left
        if c not in (1, 2):
            continue
        for right, right_weight in items[i:]:
            s2, c2, pair2, _ = right
            if c2 != c or phi4((*pair, *pair2)) != (c - 1) % 3:
                continue
            signature_pairs += 1
            weight = left_weight * right_weight
            pair_counts[c, s, s2] += weight
            if left != right:
                pair_counts[c, s2, s] += weight

    expected = Counter({
        (1, 0, 0): 967680, (1, 0, 1): 3697920,
        (1, 1, 0): 3697920, (1, 1, 1): 12211776,
        (2, 0, 0): 552960, (2, 0, 1): 3428352,
        (2, 1, 0): 3428352, (2, 1, 1): 22947840,
    })
    assert pair_counts == expected
    assert signature_pairs == 37104
    assert sum(pair_counts.values()) == 50932800
    print('ordered six-tuples:', ordered)
    print('distinct quotient signatures:', len(signatures))
    print('max signature multiplicity:', max(signatures.values()))
    print('unordered compatible signature pairs:', signature_pairs)
    print('represented ordered tuple pairs:', sum(pair_counts.values()))
    print('exact scalar/census table:', dict(sorted(pair_counts.items())))
    print('PASS')


if __name__ == '__main__':
    main()
