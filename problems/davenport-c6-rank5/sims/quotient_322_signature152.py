#!/usr/bin/env python3
"""Exact compression of the canonical (3,2,2) quotient-only pair census."""
from collections import Counter, defaultdict
from itertools import product, combinations_with_replacement
from six_cofactor152 import Q, phi4, rank_two, cofactor_matrix, solve_mod3, partition_witness


def main():
    signatures = defaultdict(Counter)
    ordered = 0
    for z in product(Q, repeat=6):
        if tuple(sum(v[k] for v in z) % 3 for k in range(2)) != (0, 0):
            continue
        if not rank_two(z):
            continue
        solutions = solve_mod3(cofactor_matrix(z), [2] * 6)
        if not solutions:
            continue
        assert all(partition_witness(z, a) is not None for a in solutions)
        scalar_totals = {sum(a) % 3 for a in solutions}
        assert len(scalar_totals) == 1
        s = next(iter(scalar_totals))
        c = phi4(z[2:])
        # The twelve quotient-only identities see only c and the distinguished
        # unordered pair. Keep the scalar-total histogram as a weight per key.
        signature = (c, tuple(sorted(z[:2])))
        signatures[signature][s] += 1
        ordered += 1

    assert ordered == 23280
    assert len(signatures) == 104
    assert max(sum(v.values()) for v in signatures.values()) == 432
    keys_by_c = Counter(c for c, _ in signatures)
    assert keys_by_c == Counter({0: 32, 1: 36, 2: 36})
    all_pairs = set(combinations_with_replacement(Q, 2))
    opposite_pairs = {tuple(sorted((v, ((-v[0]) % 3, (-v[1]) % 3))) for v in Q}
    by_c = {c: {pair for cc, pair in signatures if cc == c} for c in range(3)}
    assert by_c[1] == all_pairs and by_c[2] == all_pairs
    assert by_c[0] == all_pairs - opposite_pairs
    scalar_support = Counter((c, tuple(sorted(hist))) for (c, _), hist in signatures.items())
    assert scalar_support == Counter({(0, (1,)): 32, (1, (0, 1)): 24,
                                      (1, (1,)): 8, (1, (0,)): 4,
                                      (2, (0, 1)): 24, (2, (1,)): 12})
    by_local_type = Counter()
    for (c, _), scalar_counts in signatures.items():
        for s, multiplicity in scalar_counts.items():
            by_local_type[s, c] += multiplicity
    assert by_local_type == Counter({(1, 2): 8064, (1, 1): 7344,
                                     (1, 0): 4992, (0, 1): 1728,
                                     (0, 2): 1152})

    items = list(signatures.items())
    pair_counts = Counter()
    signature_pairs = 0
    signature_pairs_by_c = Counter()
    for i, (left, left_weight) in enumerate(items):
        c, pair = left
        if c not in (1, 2):
            continue
        for right, right_weight in items[i:]:
            c2, pair2 = right
            if c2 != c or phi4((*pair, *pair2)) != (c - 1) % 3:
                continue
            signature_pairs += 1
            signature_pairs_by_c[c] += 1
            for s, wa in left_weight.items():
                for s2, wb in right_weight.items():
                    weight = wa * wb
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
    assert signature_pairs == 450
    assert signature_pairs_by_c == Counter({1: 216, 2: 234})
    assert sum(pair_counts.values()) == 50932800
    print('ordered six-tuples:', ordered)
    print('distinct quotient signatures:', len(signatures))
    print('max signature multiplicity:', max(signatures.values()))
    print('unordered compatible signature pairs:', signature_pairs, dict(sorted(signature_pairs_by_c.items())))
    print('represented ordered tuple pairs:', sum(pair_counts.values()))
    print('exact scalar/census table:', dict(sorted(pair_counts.items())))
    print('PASS')


if __name__ == '__main__':
    main()
