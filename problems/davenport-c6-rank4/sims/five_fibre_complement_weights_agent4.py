#!/usr/bin/env python3
"""Exhaustive F_5 classification of complementary 2-/3-subset weights.

For five projected values lambda_i, seek weights omega_J on 2-subsets J
such that the weighted selected 2-product and complementary 3-product both
have exterior degree at most one.  The four constraints are exact linear
equations over F_5.  This checks all 5^5 projection tuples and the residual
high-multiplicity classification.
"""
from collections import Counter
from itertools import combinations, product

P = 5
PAIRS = tuple(combinations(range(5), 2))


def rank_mod5(rows):
    a = [[x % P for x in row] for row in rows]
    if not a:
        return 0
    m, n, r = len(a), len(a[0]), 0
    for j in range(n):
        pivot = next((i for i in range(r, m) if a[i][j] % P), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        inv = pow(a[r][j], -1, P)
        a[r] = [(x * inv) % P for x in a[r]]
        for i in range(m):
            if i != r and a[i][j]:
                q = a[i][j]
                a[i] = [(x - q*y) % P for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def constraint_rows(values):
    selected, complement_product, complement_pair_sum = [], [], []
    for pair in PAIRS:
        complement = tuple(i for i in range(5) if i not in pair)
        selected.append(values[pair[0]] * values[pair[1]] % P)
        prod = 1
        for i in complement:
            prod = prod * values[i] % P
        complement_product.append(prod)
        complement_pair_sum.append(
            sum(values[i] * values[j]
                for i, j in combinations(complement, 2)) % P
        )
    return [selected, complement_product, complement_pair_sum]


def has_normalized_weights(values):
    rows = constraint_rows(values)
    # A vector annihilating the three rows but not the all-ones row can be
    # rescaled to have total weight one.
    return rank_mod5(rows + [[1] * len(PAIRS)]) > rank_mod5(rows)


def multiplicity_pattern(values):
    return tuple(sorted(Counter(values).values(), reverse=True))


def predicted_weights_exist(values):
    pattern = multiplicity_pattern(values)
    if max(pattern) <= 2 or pattern == (3, 1, 1):
        return True
    counts = Counter(values)
    if pattern == (3, 2):
        a = next(x for x, n in counts.items() if n == 3)
        b = next(x for x, n in counts.items() if n == 2)
        return a == 0 or b == (-a) % P
    if pattern == (4, 1):
        a = next(x for x, n in counts.items() if n == 4)
        return a == 0
    if pattern == (5,):
        return values[0] == 0
    raise AssertionError((values, pattern))


def verify_weights(values, weights):
    rows = constraint_rows(values)
    assert sum(weights) % P == 1
    assert all(sum(x*y for x, y in zip(row, weights)) % P == 0
               for row in rows)


def explicit_exceptional_weights(values):
    counts = Counter(values)
    pattern = multiplicity_pattern(values)
    weights = [0] * len(PAIRS)
    if pattern == (3, 2):
        a = next(x for x, n in counts.items() if n == 3)
        b = next(x for x, n in counts.items() if n == 2)
        if a == 0:
            for j, (i, k) in enumerate(PAIRS):
                if (values[i] == a) != (values[k] == a):
                    weights[j] = 1
        elif b == (-a) % P:
            for j, (i, k) in enumerate(PAIRS):
                vi, vk = values[i], values[k]
                weights[j] = 3 if vi == a and vk == a else (
                    4 if vi == b and vk == b else 3
                )
        else:
            return None
    elif pattern == (4, 1):
        a = next(x for x, n in counts.items() if n == 4)
        if a != 0:
            return None
        b = next(x for x, n in counts.items() if n == 1)
        for j, (i, k) in enumerate(PAIRS):
            if {values[i], values[k]} == {a, b}:
                weights[j] = 1
                break
    elif pattern == (5,) and values[0] == 0:
        weights[0] = 1
    elif pattern == (3, 1, 1):
        a = next(x for x, n in counts.items() if n == 3)
        if a != 0:
            return None  # The nonzero case is covered by a nonsingular 4x4 system.
        b = next(x for x, n in counts.items() if n == 1)
        for j, (i, k) in enumerate(PAIRS):
            if (values[i] == a) != (values[k] == a) and b in (values[i], values[k]):
                weights[j] = 2
    else:
        return None
    verify_weights(values, weights)
    return weights


def main():
    counts = Counter()
    nonsolvable = Counter()
    for values in product(range(P), repeat=5):
        actual = has_normalized_weights(values)
        predicted = predicted_weights_exist(values)
        assert actual == predicted, (values, multiplicity_pattern(values),
                                     actual, predicted)
        pattern = multiplicity_pattern(values)
        counts[(pattern, actual)] += 1
        if not actual:
            nonsolvable[pattern] += 1

    assert sum(nonsolvable.values()) == 204
    assert dict(nonsolvable) == {(3, 2): 120, (4, 1): 80, (5,): 4}
    assert counts[((3, 1, 1), True)] == 600
    assert counts[((3, 2), True)] == 80
    assert counts[((4, 1), True)] == 20
    assert counts[((5,), True)] == 1

    # Check explicit constructions on each exceptional solvable stratum.
    examples = [
        (0, 0, 0, 1, 2),  # 3+1+1 with repeated value zero
        (0, 0, 0, 1, 1),  # 3+2 with repeated value zero
        (1, 1, 1, 4, 4),  # 3+2 with opposite nonzero values
        (0, 0, 0, 0, 1),  # 4+1 with repeated value zero
        (0, 0, 0, 0, 0),  # 5 equal zero values
    ]
    for values in examples:
        weights = explicit_exceptional_weights(values)
        assert weights is not None
        verify_weights(values, weights)

    print("F5 five-fibre complementary-weight classification: PASS")
    print("solvable tuples: 2921 / 3125")
    print("nonsolvable patterns: (3,2)=120, (4,1)=80, (5)=4")
    print("3+2 is solvable exactly when the repeated value is zero or the two values are opposites")
    print("4+1 is solvable exactly when the repeated value is zero")
    print("5 equal values are solvable exactly when their common value is zero")
    print("all explicit exceptional-stratum weight vectors verified")


if __name__ == "__main__":
    main()
