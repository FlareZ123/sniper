#!/usr/bin/env python3
"""Exact necessary-condition census for 11 congruent spherical triangles.

This is a conservative finite enumeration. Rank-deficient systems are retained;
they must be absent before the four displayed full-rank candidates can be
regarded as exhaustive.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for rest in compositions(n - a, k - 1):
            yield (a,) + rest


def rref(rows, k):
    """RREF of an augmented system; None means inconsistent."""
    matrix = [list(map(F, row)) for row in rows]
    pivot_row = 0
    for col in range(k):
        pivot = next((r for r in range(pivot_row, len(matrix))
                      if matrix[r][col]), None)
        if pivot is None:
            continue
        matrix[pivot_row], matrix[pivot] = matrix[pivot], matrix[pivot_row]
        scale = matrix[pivot_row][col]
        matrix[pivot_row] = [x / scale for x in matrix[pivot_row]]
        for r in range(len(matrix)):
            if r != pivot_row and matrix[r][col]:
                scale = matrix[r][col]
                matrix[r] = [x - scale * y
                             for x, y in zip(matrix[r], matrix[pivot_row])]
        pivot_row += 1
    if any(row[-1] for row in matrix[pivot_row:]):
        return None
    return tuple(tuple(row) for row in matrix[:pivot_row])


def in_row_span(basis, row, k):
    vector = list(map(F, row))
    for pivot_row in basis:
        pivot_col = next(j for j in range(k) if pivot_row[j])
        scale = vector[pivot_col]
        vector = [x - scale * y for x, y in zip(vector, pivot_row)]
    return not any(vector)


def find_witness(allowed, p, k):
    """Find a multiset of vertex rows with p copies of each angle label."""
    target = p * (k - 2) + 4
    initial = (p,) * k

    @lru_cache(None)
    def search(remaining, t_count, vertex_count, start):
        if not any(remaining):
            return () if t_count > 0 and 2 * vertex_count - t_count == target else None
        if vertex_count >= 2 * p - 4 or 2 * vertex_count - t_count >= target:
            return None
        for j in range(start, len(allowed)):
            row, q = allowed[j]
            if all(x <= y for x, y in zip(row, remaining)):
                next_remaining = tuple(y - x for x, y in zip(row, remaining))
                rest = search(next_remaining, t_count + int(q == 1),
                              vertex_count + 1, j)
                if rest is not None:
                    return ((row, q),) + rest
        return None

    return search(initial, 0, 0, 0)


def census(p=11, k=3):
    angle_sum = F(k - 2) + F(4, p)
    lower_angle = F(2, p)
    target = p * (k - 2) + 4

    # q=1: a T-junction, genuine angles sum to pi.
    # q=2: an ordinary vertex, genuine angles sum to 2pi.
    patterns = tuple(
        (vector, q)
        for q in (1, 2)
        for count in range(q + 1, (q * p - 1) // 2 + 1)
        for vector in compositions(count, k)
    )
    t_patterns = tuple((v, q) for v, q in patterns if q == 1)
    base = (1,) * k + (angle_sum,)
    seen = set()
    survivors = []

    # The tile-sum row and any T-row are independent. At most k-2
    # further independent vertex equations are needed.
    for t_row, q in t_patterns:
        for extra_count in range(k - 1):
            for extra in combinations(patterns, extra_count):
                rows = ((base), (t_row + (q,))) + tuple(
                    vector + (q_value,) for vector, q_value in extra
                )
                basis = rref(rows, k)
                if basis is None or basis in seen:
                    continue
                seen.add(basis)

                rank = len(basis)
                solution = None
                if rank == k:
                    solution = tuple(row[-1] for row in basis)
                    if tuple(sorted(solution)) != solution:
                        continue
                    if not all(lower_angle < x < 1 for x in solution):
                        continue

                allowed = tuple(
                    (vector, q_value)
                    for vector, q_value in patterns
                    if in_row_span(basis, vector + (q_value,), k)
                )
                witness = find_witness(allowed, p, k)
                if witness is None:
                    continue

                totals = tuple(sum(row[i] for row, _ in witness) for i in range(k))
                t_count = sum(q_value == 1 for _, q_value in witness)
                vertex_count = len(witness)
                assert totals == (p,) * k
                assert t_count > 0
                assert 2 * vertex_count - t_count == target
                if solution is not None:
                    assert all(
                        sum(F(row[i]) * solution[i] for i in range(k)) == q_value
                        for row, q_value in witness
                    )
                survivors.append((rank, solution, Counter(witness)))

    print(f"p={p}, k={k}, patterns={len(patterns)}, "
          f"T-patterns={len(t_patterns)}, distinct_bases={len(seen)}")
    print("survivors by rank:", Counter(rank for rank, _, _ in survivors))
    for rank, solution, witness in survivors:
        print("rank", rank, "angles", solution, "vertex rows", dict(witness))


if __name__ == "__main__":
    census()
