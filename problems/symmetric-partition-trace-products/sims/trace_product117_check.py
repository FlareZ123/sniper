#!/usr/bin/env python3
"""Exact diagnostics for trace_product117.md, using only the Python standard library.

This is not a finite substitute for the universal proof. It independently checks
small sparse words and constructs literal rational matrix tuples for the Euler
lower bound, including exact odd-bound equality examples.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
import json


def atoms(n):
    return [(u, v) for u in range(n) for v in range(u, n)]


def identity(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def multiply_atom(matrix, edge):
    """Ordinary matrix multiplication by E_uu or E_uv+E_vu."""
    n = len(matrix)
    u, v = edge
    out = [[0] * n for _ in range(n)]
    for i in range(n):
        if u == v:
            out[i][u] = matrix[i][u]
        else:
            out[i][u] = matrix[i][v]
            out[i][v] = matrix[i][u]
    return out


def trace(matrix):
    return sum(matrix[i][i] for i in range(len(matrix)))


def check_sparse_words():
    count = 0
    trace_two = 0
    for n in range(1, 5):
        letters = atoms(n)
        for k in range(1, 6):
            for word in product(letters, repeat=k):
                mat = identity(n)
                for edge in word:
                    mat = multiply_atom(mat, edge)
                tr = trace(mat)
                exceptional = (
                    k % 2 == 0
                    and word[0][0] != word[0][1]
                    and all(edge == word[0] for edge in word)
                )
                assert tr == 2 if exceptional else tr in (0, 1)
                assert all(sum(x != 0 for x in row) <= 1 for row in mat)
                assert all(sum(mat[i][j] != 0 for i in range(n)) <= 1 for j in range(n))
                count += 1
                trace_two += tr == 2
    return {"words": count, "trace_two_words": trace_two}


def rounded_multiplicities(n, k):
    letters = atoms(n)
    M = len(letters)
    assert k >= 2 * M
    q, R = divmod(k, 2 * M)
    b, epsilon = divmod(R, 2)
    counts = {edge: 2 * q for edge in letters}
    reserve = (0, 0)
    eligible = [edge for edge in letters if not epsilon or edge != reserve]
    for edge in eligible[:b]:
        counts[edge] += 2
    if epsilon:
        counts[reserve] += 1
    assert sum(counts.values()) == k
    t = Fraction(k, M)
    variance_sum = sum((Fraction(r) - t) ** 2 for r in counts.values())
    assert variance_sum == 2 * R - epsilon - Fraction(R * R, M)
    assert variance_sum <= M
    assert all(r > 0 for r in counts.values())
    assert all(r % 2 == 0 for (u, v), r in counts.items() if u != v)
    return counts


def euler_word(n, counts):
    """Hierholzer's algorithm with individual edge IDs, including loops."""
    adjacency = [[] for _ in range(n)]
    edges = []
    for (u, v), r in sorted(counts.items()):
        for _ in range(r):
            edge_id = len(edges)
            edges.append((u, v))
            adjacency[u].append((v, edge_id))
            adjacency[v].append((u, edge_id))
    for row in adjacency:
        assert len(row) % 2 == 0
    used = [False] * len(edges)
    stack = [(0, None)]
    reverse_vertices = []
    reverse_ids = []
    while stack:
        v, entry_id = stack[-1]
        while adjacency[v] and used[adjacency[v][-1][1]]:
            adjacency[v].pop()
        if adjacency[v]:
            w, edge_id = adjacency[v].pop()
            assert not used[edge_id]
            used[edge_id] = True
            stack.append((w, edge_id))
        else:
            reverse_vertices.append(v)
            if entry_id is not None:
                reverse_ids.append(entry_id)
            stack.pop()
    vertices = list(reversed(reverse_vertices))
    word = [edges[i] for i in reversed(reverse_ids)]
    assert all(used)
    assert len(vertices) == len(word) + 1
    assert vertices[0] == vertices[-1]
    assert Counter(word) == Counter(counts)
    for i, edge in enumerate(word):
        assert tuple(sorted((vertices[i], vertices[i + 1]))) == edge
    return word, vertices


def check_witness(n, counts):
    word, vertices = euler_word(n, counts)
    total = [[Fraction(0) for _ in range(n)] for _ in range(n)]
    mat = identity(n)
    scale = Fraction(1)
    for u, v in word:
        weight = Fraction(1, counts[(u, v)])
        total[u][v] += weight
        if u != v:
            total[v][u] += weight
        mat = multiply_atom(mat, (u, v))
        scale *= weight
    assert all(x == 1 for row in total for x in row)
    assert trace(mat) == 1
    expected = Fraction(1)
    for r in counts.values():
        expected *= Fraction(1, r) ** r
    assert scale * trace(mat) == expected
    return expected, word, vertices


def matrix_product(a, b):
    n = len(a)
    return [[sum(a[i][h] * b[h][j] for h in range(n))
             for j in range(n)] for i in range(n)]


def check_triple(matrices):
    n = len(matrices[0])
    assert len(matrices) == 3
    for a in matrices:
        assert all(a[i][j] == a[j][i] and a[i][j] >= 0
                   for i in range(n) for j in range(n))
    assert all(sum(a[i][j] for a in matrices) == 1
               for i in range(n) for j in range(n))
    return trace(matrix_product(matrix_product(*matrices[:2]), matrices[2]))


def four_block_triple(matrices):
    """Proper K4 edge coloring: distinct block labels have color xor-1."""
    m = len(matrices[0])
    n = 4 * m
    out = [[[Fraction(0) for _ in range(n)] for _ in range(n)]
           for _ in range(3)]
    for i in range(n):
        u, a = divmod(i, m)
        for j in range(n):
            v, b = divmod(j, m)
            if u == v:
                for c in range(3):
                    out[c][i][j] = matrices[c][a][b]
            else:
                out[(u ^ v) - 1][i][j] = Fraction(1)
    return out


def check_rainbow_witnesses():
    results = []
    for base_n in (1, 2):
        if base_n == 1:
            matrices = [[[Fraction(1, 3)]] for _ in range(3)]
            defect_per_vertex = Fraction(4, 135)
        else:
            matrices = [identity(2)] + [
                [[Fraction(int(i != j), 2) for j in range(2)] for i in range(2)]
                for _ in range(2)
            ]
            defect_per_vertex = Fraction(1, 60)
        for t in range(3):
            n = len(matrices[0])
            value = check_triple(matrices)
            expected = Fraction(n ** 3, 15) - n * defect_per_vertex
            assert value == expected
            results.append({"n": n, "k": 3, "trace": str(value)})
            if t < 2:
                previous = value
                matrices = four_block_triple(matrices)
                assert check_triple(matrices) == 4 * previous + 4 * n ** 3
    return results


def main():
    sparse = check_sparse_words()
    rounded_cases = 0
    for n in range(1, 10):
        M = n * (n + 1) // 2
        for k in range(2 * M, 4 * M):
            counts = rounded_multiplicities(n, k)
            value, _, _ = check_witness(n, counts)
            assert value > 0
            rounded_cases += 1
    exact = []
    for n, r in [(1, 3), (5, 1), (5, 3), (9, 1), (13, 1)]:
        M = n * (n + 1) // 2
        k = M * r
        assert k % 2 == 1
        value, word, vertices = check_witness(n, {edge: r for edge in atoms(n)})
        assert value == Fraction(M, k) ** k
        entry = {"n": n, "k": k, "r": r, "trace": str(value)}
        if n == 5 and r == 1:
            entry["vertex_circuit_zero_based"] = vertices
            entry["factor_edges_zero_based"] = word
        exact.append(entry)
    print(json.dumps({
        "status": "PASS",
        "scope": "Exact bounded sparse-word diagnostics and literal Euler witnesses; universal theorem is analytic.",
        "sparse_word_diagnostic": sparse,
        "rounded_witnesses": rounded_cases,
        "exact_odd_upper_equality_examples": exact,
        "three_factor_rainbow_construction_examples": check_rainbow_witnesses(),
    }, indent=2))


if __name__ == "__main__":
    main()
