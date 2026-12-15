#!/usr/bin/env python3
"""Independent exact reconstruction of the six-projection cofactor lemma.

Enumerates every rank-two six-multiset of nonzero F_3^2 vectors with total 0,
forms the off-diagonal socle matrix, solves M a = 2*1 over F_3, gauges out
linear functions of the projections, and checks the required zero-sum partition.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import defaultdict, Counter
from math import factorial, prod

Q = [(a, b) for a, b in product(range(3), repeat=2) if (a, b) != (0, 0)]


def phi4(z):
    """Coefficient of X^2 Y^2 in product_i (z_i[0] X + z_i[1] Y)."""
    return sum(
        prod(v[0] if j in I else v[1] for j, v in enumerate(z))
        for I in combinations(range(4), 2)
    ) % 3


def rank_two(z):
    return any((x[0] * y[1] - x[1] * y[0]) % 3 for x, y in combinations(z, 2))


def solve_mod3(M, rhs):
    A = [[v % 3 for v in row] + [b % 3] for row, b in zip(M, rhs)]
    m, n = len(A), len(M[0])
    pivots, r = [], 0
    for c in range(n):
        p = next((i for i in range(r, m) if A[i][c]), None)
        if p is None:
            continue
        A[r], A[p] = A[p], A[r]
        if A[r][c] == 2:
            A[r] = [(2 * x) % 3 for x in A[r]]
        for i in range(m):
            if i != r and A[i][c]:
                f = A[i][c]
                A[i] = [(A[i][j] - f * A[r][j]) % 3 for j in range(n + 1)]
        pivots.append(c)
        r += 1
    if any(not any(A[i][j] for j in range(n)) and A[i][n] for i in range(r, m)):
        return []
    free = [j for j in range(n) if j not in pivots]
    out = []
    for vals in product(range(3), repeat=len(free)):
        x = [0] * n
        for j, v in zip(free, vals):
            x[j] = v
        for i, c in enumerate(pivots):
            x[c] = (A[i][n] - sum(A[i][j] * x[j] for j in free)) % 3
        out.append(tuple(x))
    return out


def cofactor_matrix(z):
    return [[0 if i == j else phi4([z[k] for k in range(6) if k not in (i, j)])
             for j in range(6)] for i in range(6)]


def gauge(z, a):
    """Set a_i=a_j=0 at the first independent pair of projected positions."""
    for i, j in combinations(range(6), 2):
        x, y = z[i], z[j]
        det = (x[0] * y[1] - x[1] * y[0]) % 3
        if det:
            inv = 1 if det == 1 else 2
            alpha = ((a[i] * y[1] - a[j] * x[1]) * inv) % 3
            beta = ((x[0] * a[j] - y[0] * a[i]) * inv) % 3
            return tuple((a[k] - alpha * z[k][0] - beta * z[k][1]) % 3 for k in range(6))
    raise AssertionError("rank-two tuple had no independent pair")


def gl_matrices():
    for a, b, c, d in product(range(3), repeat=4):
        if (a * d - b * c) % 3:
            yield ((a, b), (c, d))


GL = tuple(gl_matrices())


def canonical_gl(z):
    return min(
        tuple(sorted(((M[0][0]*x + M[0][1]*y) % 3,
                      (M[1][0]*x + M[1][1]*y) % 3) for x, y in z))
        for M in GL
    )


def mask_sum(z, mask):
    return (sum(z[i][0] for i in range(6) if mask >> i & 1) % 3,
            sum(z[i][1] for i in range(6) if mask >> i & 1) % 3)


def scalar_sum(a, mask):
    return sum(a[i] for i in range(6) if mask >> i & 1) % 3


def partition_witness(z, a):
    s, full = sum(a) % 3, 63
    if s == 1:
        for m in range(1, full):
            if m.bit_count() in (2, 3) and mask_sum(z, m) == (0, 0):
                if scalar_sum(a, m) == 2 and scalar_sum(a, full ^ m) == 2:
                    return ("2+4" if m.bit_count() == 2 else "3+3", m)
    elif s == 0:
        for m in range(1, full):
            if m.bit_count() != 2 or mask_sum(z, m) != (0, 0) or scalar_sum(a, m) != 1:
                continue
            for n in range(1, full):
                if m & n or n.bit_count() != 2 or mask_sum(z, n) != (0, 0) or scalar_sum(a, n) != 1:
                    continue
                if scalar_sum(a, full ^ m ^ n) == 1:
                    return ("2+2+2", m, n)
    return None


def main():
    # The four-form coefficient is invariant under GL(2,3): its multiplier
    # is det(g)^2=1. Check this directly for every four-tuple and every GL map.
    for M in GL:
        det = (M[0][0]*M[1][1] - M[0][1]*M[1][0]) % 3
        assert det in (1, 2) and det * det % 3 == 1
        for q4 in product(Q, repeat=4):
            image = tuple(((M[0][0]*x + M[0][1]*y) % 3,
                           (M[1][0]*x + M[1][1]*y) % 3) for x, y in q4)
            assert phi4(image) == phi4(q4)

    grouped = defaultdict(list)
    multiset_count = ordered_count = 0
    for z in combinations_with_replacement(Q, 6):
        if tuple(sum(v[k] for v in z) % 3 for k in range(2)) != (0, 0) or not rank_two(z):
            continue
        M = cofactor_matrix(z)
        sols = solve_mod3(M, [2] * 6)
        if not sols:
            continue
        assert all(sum(z[i][k] for i in range(6)) % 3 == 0 for k in range(2))
        for k in range(2):
            assert all(sum(M[i][j] * z[j][k] for j in range(6)) % 3 == 0 for i in range(6))
        grouped[canonical_gl(z)].append(z)
        multiset_count += 1
        ordered_count += factorial(6) // prod(factorial(z.count(v)) for v in set(z))
        for a in sols:
            assert partition_witness(z, a) is not None, (z, a)

    assert len(grouped) == 6 and multiset_count == 124 and ordered_count == 23280
    expected_counts, expected_sizes = [9, 9, 3, 1, 1, 1], [24, 16, 48, 8, 24, 4]
    normalized_solutions, ordered_by_sum, partitions = Counter(), Counter(), Counter()
    for rep, expected_count, expected_size in zip(sorted(grouped), expected_counts, expected_sizes):
        sols = solve_mod3(cofactor_matrix(rep), [2] * 6)
        normalized = {gauge(rep, a) for a in sols}
        assert len(normalized) == expected_count and len(grouped[rep]) == expected_size
        orbit_ordered = sum(factorial(6) // prod(factorial(z.count(v)) for v in set(z))
                            for z in grouped[rep])
        s_values = {sum(a) % 3 for a in normalized}
        assert len(s_values) == 1
        ordered_by_sum[next(iter(s_values))] += orbit_ordered
        for a in normalized:
            normalized_solutions[sum(a) % 3] += 1
            witness = partition_witness(rep, a)
            assert witness is not None
            partitions[witness[0]] += 1
        print("ORBIT", rep, "multisets", len(grouped[rep]),
              "ordered_tuples", orbit_ordered, "normalized_solutions", len(normalized),
              "scalar_total", next(iter(s_values)))

    assert normalized_solutions == Counter({1: 23, 0: 1})
    assert ordered_by_sum == Counter({1: 20400, 0: 2880})
    print("PASS", "orbits=6", "multisets=124", "ordered_tuples=23280",
          "ordered_s_by_total=(0:2880,1:20400)",
          "canonical_normalized_solutions=24", "partition_witnesses", dict(partitions))


if __name__ == "__main__":
    main()
