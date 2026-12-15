#!/usr/bin/env python3
"""Exact symmetric-square compression of the (3,2,2) quotient pair census."""
from collections import Counter, defaultdict
from itertools import product, combinations_with_replacement
from six_cofactor152 import Q, phi4, rank_two, cofactor_matrix, solve_mod3, partition_witness


def pair_q(a, b):
    return (a[0] * b[0] % 3, a[1] * b[1] % 3,
            (a[0] * b[1] + a[1] * b[0]) % 3)


def pair_pairing(u, v):
    return (u[0] * v[1] + u[1] * v[0] + u[2] * v[2]) % 3


def main():
    # Independently exhaust all 8^4 inputs for the symmetric-square identity.
    for a, b, c, d in product(Q, repeat=4):
        assert phi4((a, b, c, d)) == pair_pairing(pair_q(a, b), pair_q(c, d))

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
        signature = (c, pair_q(z[0], z[1]))
        signatures[signature][s] += 1
        ordered += 1

    assert ordered == 23280
    assert len(signatures) == 56
    assert max(sum(v.values()) for v in signatures.values()) == 648
    keys_by_c = Counter(c for c, _ in signatures)
    assert keys_by_c == Counter({0: 16, 1: 20, 2: 20})
    all_q = {pair_q(a, b) for a, b in combinations_with_replacement(Q, 2)}
    assert len(all_q) == 20
    by_c = {c: {q for cc, q in signatures if cc == c} for c in range(3)}
    assert len(by_c[0]) == 16 and by_c[1] == all_q and by_c[2] == all_q
    scalar_support = Counter((c, tuple(sorted(hist))) for (c, _), hist in signatures.items())
    assert scalar_support == Counter({(0, (1,)): 16, (1, (0, 1)): 12,
                                      (1, (1,)): 4, (1, (0,)): 4,
                                      (2, (0, 1)): 12, (2, (1,)): 8})

    items = list(signatures.items())
    pair_counts = Counter()
    signature_pairs = 0
    signature_pairs_by_c = Counter()
    for i, (left, left_weight) in enumerate(items):
        c, q = left
        if c not in (1, 2):
            continue
        for right, right_weight in items[i:]:
            c2, q2 = right
            if c2 != c or pair_pairing(q, q2) != (c - 1) % 3:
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
    assert signature_pairs == 144
    assert signature_pairs_by_c == Counter({1: 72, 2: 72})
    assert sum(pair_counts.values()) == 50932800
    print('ordered six-tuples:', ordered)
    print('distinct symmetric-square quotient signatures:', len(signatures))
    print('max signature multiplicity:', max(sum(v.values()) for v in signatures.values()))
    print('unordered compatible symmetric-square signature pairs:', signature_pairs,
          dict(sorted(signature_pairs_by_c.items())))
    print('represented ordered tuple pairs:', sum(pair_counts.values()))
    print('exact scalar/census table:', dict(sorted(pair_counts.items())))
    print('PASS')


if __name__ == '__main__':
    main()
