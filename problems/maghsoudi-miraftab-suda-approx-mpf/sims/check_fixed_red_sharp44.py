#!/usr/bin/env python3
"""Literal integer checks for Agent44's sharp fixed-red theorem.

No solver, float arithmetic, or inherited generator is used.  This verifies
the attaining construction and its transport identities; it is not an
exhaustive proof over all blue factors for unbounded order.
"""
from collections import Counter
import hashlib
import itertools
import json


def add_edge(rows, i, j):
    assert i != j and not (rows[i] >> j) & 1
    rows[i] |= 1 << j
    rows[j] |= 1 << i


def construct(sizes):
    assert sizes and all(r >= 4 and r % 2 == 0 for r in sizes)
    vertices = []
    blocks = []
    for r in sizes:
        block = [[None] * r for _ in range(2)]
        for side in range(2):
            for t in range(r):
                block[side][t] = len(vertices)
                vertices.append((len(blocks), side, t))
        blocks.append(block)
    n = len(vertices)
    B, C = [0] * n, [0] * n
    for r, block in zip(sizes, blocks):
        for side in range(2):
            for t in range(r):
                for u in range(t + 1, r):
                    if u != (t ^ 1):
                        add_edge(B, block[side][t], block[side][u])
        add_edge(B, block[0][0], block[1][0])
    for i, j in itertools.combinations(range(len(blocks)), 2):
        if sizes[i] != sizes[j]:
            continue
        for s in range(2):
            for t in range(2):
                for u in range(sizes[i]):
                    add_edge(C, blocks[i][s][u], blocks[j][t][u])
    for t in range(0, sizes[0], 2):
        add_edge(C, blocks[0][1][t], blocks[0][1][t + 1])
    return B, C, vertices, blocks


def verify(sizes):
    B, C, vertices, blocks = construct(sizes)
    n = len(B)
    assert all(not (B[i] & C[i]) for i in range(n))
    assert all(not (B[i] >> i) & 1 and not (C[i] >> i) & 1 for i in range(n))
    assert all(((B[i] >> j) & 1) == ((B[j] >> i) & 1) for i in range(n) for j in range(n))
    assert all(((C[i] >> j) & 1) == ((C[j] >> i) & 1) for i in range(n) for j in range(n))
    P = [[(B[i] & C[j]).bit_count() for j in range(n)] for i in range(n)]
    assert all(v in (0, 1) for row in P for v in row)
    assert all(P[i][i] == 0 for i in range(n))
    x, y, w = blocks[0][0][0], blocks[0][1][1], blocks[0][1][0]
    assert [(i, j) for i in range(n) for j in range(n) if P[i][j] > P[j][i]] == [(x, y)]
    A = [sum(v << j for j, v in enumerate(row)) for row in P]
    A[y] |= 1 << x
    assert all(((A[i] >> j) & 1) == ((A[j] >> i) & 1) for i in range(n) for j in range(n))
    errors = [(i, j) for i in range(n) for j in range(n) if P[i][j] != ((A[i] >> j) & 1)]
    assert errors == [(y, x)]
    b = [v.bit_count() for v in B]
    c = [v.bit_count() for v in C]
    d = [v.bit_count() for v in A]
    counts = Counter(sizes)
    expected = min((r - 2) * (2 * m - 2) for r, m in counts.items())
    assert min(d) == expected
    for r, m in counts.items():
        class_degrees = [d[i] for i, (block, _, _) in enumerate(vertices) if sizes[block] == r]
        assert min(class_degrees) == (r - 2) * (2 * m - 2)
    for i in range(n):
        assert d[i] == b[i] * c[i] + (i == x) + (i == y) - (i == w)
        for j in range(n):
            if (B[i] >> j) & 1:
                assert c[j] - c[i] == ((i == x) and (j == w)) - ((j == x) and (i == w))
            if (C[i] >> j) & 1:
                assert b[j] - b[i] == ((i == y) and (j == w)) - ((j == y) and (i == w))
            if sizes[vertices[i][0]] != sizes[vertices[j][0]]:
                assert P[i][j] == 0 and not (C[i] >> j) & 1 and not (A[i] >> j) & 1
    edges = sum(d) // 2
    edge_formula = sum(m * (m - 1) // 2 * 4 * (r * (r - 2) + 1) for r, m in counts.items())
    edge_formula += sizes[0] * (sizes[0] - 2) // 2 + 1
    assert edges == edge_formula and edges % 2 == 1
    if len(counts) == 1:
        r, h = sizes[0], len(sizes)
        deficit = n - 1 - min(d)
        assert deficit == 2 * r + 4 * h - 5
        assert (deficit + 5) ** 2 >= 16 * n
    else:
        assert min(d) <= n // 2 - 1
    # The same Boolean product also admits a spurious-error target.  Its
    # factorization distance is deliberately not inferred from that witness.
    A0 = A.copy()
    A0[x] &= ~(1 << y)
    A0[y] &= ~(1 << x)
    assert [(i, j) for i in range(n) for j in range(n)
            if P[i][j] != ((A0[i] >> j) & 1)] == [(x, y)]
    d0 = [v.bit_count() for v in A0]
    assert min(d0) == expected
    assert all(d0[i] == b[i] * c[i] - (i == w) for i in range(n))
    return {'sizes': sizes, 'n': n, 'edges': edges, 'delta': min(d),
            'D': n - 1 - min(d), 'ordered_entries': n * n,
            'missing_error': [y, x], 'spurious_error': [x, y]}


def main():
    cases = [[r] * h for r in range(4, 18, 2) for h in range(1, 8)]
    cases += [list(rs) for k in range(2, 5)
              for rs in itertools.combinations_with_replacement([4, 6, 8], k)
              if len(set(rs)) > 1]
    cases += [[4, 4, 6, 6], [6, 6, 8, 8, 10, 10], [4, 6, 4, 6, 4, 6]]
    results = [verify(case) for case in cases]
    encoded = json.dumps(results, sort_keys=True, separators=(',', ':')).encode()
    print(json.dumps({'status': 'PASS', 'cases': len(results),
                      'ordered_entries_per_target_type': sum(x['ordered_entries'] for x in results),
                      'maximum_n': max(x['n'] for x in results),
                      'result_sha256': hashlib.sha256(encoded).hexdigest(),
                      'results': results}, indent=2))


if __name__ == '__main__':
    main()
