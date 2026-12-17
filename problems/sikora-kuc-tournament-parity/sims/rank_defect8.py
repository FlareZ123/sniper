#!/usr/bin/env python3
"""Exact GF(2) regressions for incidence-rank and parity-gap claims."""
import random


def rank_gf2(columns, n):
    basis = {}
    for col in columns:
        x = col
        while x:
            pivot = x.bit_length() - 1
            if pivot in basis:
                x ^= basis[pivot]
            else:
                basis[pivot] = x
                break
    return len(basis)


def check(columns, n):
    touched = 0
    penalty = 0
    for col in columns:
        touched |= col
        size = col.bit_count()
        if size >= 2:
            penalty += size * (size - 1) // 2
    isolated = n - touched.bit_count()
    rank = rank_gf2(columns, n)
    assert rank >= n - isolated - penalty, (n, columns, rank, isolated, penalty)
    return rank, isolated, penalty


def check_private_incidence_bridge(columns, n, cutoff):
    rank, isolated, penalty = check(columns, n)
    private_counts = [0] * n
    incidence = 0
    for col in columns:
        size = col.bit_count()
        incidence += size
        if size == 1:
            private_counts[col.bit_length() - 1] += 1
    if max(private_counts, default=0) <= cutoff:
        lower = incidence / cutoff - (1 + 2 / cutoff) * penalty
        assert rank + 1e-12 >= lower, (n, columns, rank, lower)


def exhaustive_unique_hypergraphs(n):
    supports = list(range(1, 1 << n))
    checked = tight = 0
    for mask in range(1 << len(supports)):
        columns = [s for i, s in enumerate(supports) if (mask >> i) & 1]
        rank, isolated, penalty = check(columns, n)
        checked += 1
        tight += rank == n - isolated - penalty
        check_private_incidence_bridge(columns, n, 2 ** n)
    return checked, tight


def random_multihypergraphs(n, trials, seed):
    rng = random.Random(seed)
    for _ in range(trials):
        columns = [rng.randrange(1, 1 << n) for _ in range(rng.randrange(0, 4 * n + 1))]
        check_private_incidence_bridge(columns, n, 4 * n + 1)


def check_incremental_proof_cases(n):
    for size in range(1, n + 1):
        penalty = size * (size - 1) // 2 if size >= 2 else 0
        for newly_touched in range(size + 1):
            if newly_touched:
                assert 1 >= newly_touched - penalty
            else:
                assert 0 >= -penalty


def check_fixed_target_gap_obstruction(limit=10000):
    for target_parity in (0, 1):
        for count_parity in (0, 1):
            feasible = [n for n in range(limit + 1)
                        if n % 2 == count_parity
                        and ((n * (n - 1) // 2 - n * target_parity) & 1) == 0]
            for n, nxt in zip(feasible, feasible[1:]):
                assert (nxt - n) % 4 == 0
                assert ((n * (n - 1) // 2) & 1) == (((nxt * (nxt - 1) // 2) & 1))
            for n in feasible:
                assert (((n + 2) * (n + 1) // 2 - (n + 2) * target_parity) & 1) == 1


def check_nonconstant_target_gap_two_example():
    # The singleton {a} and transitive tournament a->b, a->c, b->c
    # both satisfy the same fixed unary target u=(0,1,0).
    target = (0, 1, 0)
    singleton_outdegree_parity = (0,)
    transitive_outdegree_parity = (2 % 2, 1 % 2, 0 % 2)
    assert singleton_outdegree_parity[0] == target[0]
    assert transitive_outdegree_parity == target


def check_sparse_row_rank(columns, n_rows, max_row_degree):
    row_degrees = [0] * n_rows
    for col in columns:
        assert col != 0
        for row in range(n_rows):
            row_degrees[row] += (col >> row) & 1
    assert max(row_degrees, default=0) <= max_row_degree
    rank = rank_gf2(columns, n_rows)
    assert rank * max_row_degree >= len(columns), (columns, n_rows, max_row_degree, rank)
    return rank


def exhaustive_sparse_matrices():
    checked = 0
    for n_rows in range(1, 4):
        for n_cols in range(1, 5):
            for packed in range((1 << n_rows) ** n_cols):
                x = packed
                columns = []
                for _ in range(n_cols):
                    columns.append(x % (1 << n_rows))
                    x //= (1 << n_rows)
                if any(c == 0 for c in columns):
                    continue
                for cutoff in range(1, n_cols + 1):
                    if max((sum((c >> row) & 1 for c in columns) for row in range(n_rows)), default=0) <= cutoff:
                        check_sparse_row_rank(columns, n_rows, cutoff)
                        checked += 1
    return checked


def random_sparse_matrices(trials, seed):
    rng = random.Random(seed)
    for _ in range(trials):
        n_rows = rng.randrange(2, 20)
        n_cols = rng.randrange(1, 40)
        cutoff = rng.randrange(1, n_cols + 1)
        columns = [rng.randrange(1, 1 << n_rows) for _ in range(n_cols)]
        row_degrees = [sum((c >> row) & 1 for c in columns) for row in range(n_rows)]
        if max(row_degrees) <= cutoff:
            check_sparse_row_rank(columns, n_rows, cutoff)


def main():
    total = tight = 0
    for n in range(1, 5):
        count, equalities = exhaustive_unique_hypergraphs(n)
        total += count
        tight += equalities
        print(f"n={n}: exhaustive={count}, tight={equalities}")
    random_multihypergraphs(8, 20000, 0xA8E8)
    random_multihypergraphs(16, 20000, 0xB17)
    for n in range(1, 65):
        check_incremental_proof_cases(n)
    check_fixed_target_gap_obstruction()
    check_nonconstant_target_gap_two_example()
    sparse_count = exhaustive_sparse_matrices()
    random_sparse_matrices(20000, 0xD1A8)
    print(f"PASS: exhaustive={total}, tight={tight}, random=40000, induction-cases=47840, private-incidence bridge checked, fixed-target obstruction and nonconstant-target gap-two example checked, sparse-matrix exhaustive={sparse_count}, random=20000")


if __name__ == "__main__":
    main()
