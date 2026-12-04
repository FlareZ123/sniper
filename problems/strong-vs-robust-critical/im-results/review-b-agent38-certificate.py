"""Independent checks of the finite certificates in Agent22's frozen proof.

Target Git blob: 5eaae7deeb4f63566a532b72b5bf619da2d753f6.
This verifies supplied witnesses, not the discovery search or a palette cutoff.
The arbitrary-palette reduction and bad-cover contradiction are analytic.
"""

from collections import Counter
import json

V = frozenset(range(9))
E = tuple(tuple(map(int, e)) for e in
          "02 04 06 12 18 13 28 23 26 24 35 36 45 57 67 78".split())
N = {v: {u for e in E if v in e for u in e if u != v} for v in V}
assert len(E) == len(set(E)) == 16
assert sum(map(len, N.values())) == 32
assert all(N[v] for v in V)

four_coloring = tuple(map(int, "001220312"))
assert all(four_coloring[u] != four_coloring[v] for u, v in E)

deletion_colorings = (
    "010221102", "012001120", "001220012", "011021202",
    "012012101", "001021202", "012012102", "001120212",
    "001221102", "012021120", "012010120", "001220212",
    "012011120", "012012120", "012012110", "012012100",
)
for missing, word in zip(E, deletion_colorings, strict=True):
    coloring = tuple(map(int, word))
    assert len(coloring) == len(V) and set(coloring) <= {0, 1, 2}
    assert {e for e in E if coloring[e[0]] == coloring[e[1]]} == {missing}

rows = (
    ({2}, 8, (8, 1, 7, 5, 3, 4, 0, 6)),
    ({2}, 4, (4, 0, 5, 7, 6, 3, 1, 8)),
    ({2}, 1, (1, 8, 7, 5, 3, 4, 0, 6)),
    ({2}, 0, (0, 4, 5, 7, 6, 3, 1, 8)),
    ({4}, 5, (5, 7, 8, 1, 3, 6, 0, 2)),
    ({2, 5}, 7, (4, 0, 7, 6, 3, 1, 8)),
    ({2, 5}, 6, (4, 0, 6, 3, 1, 7, 8)),
    ({2, 5}, 3, (3, 1, 4, 0, 6, 7, 8)),
)

trace = []
checks = 0
for index, (I, omitted, order) in enumerate(rows, start=1):
    assert omitted not in I
    assert all(not (N[v] & I) for v in I)
    assert len(order) == len(set(order)) and set(order) == V - I
    remaining = set(order)
    actual, bounds = [], []
    for v in order:
        degree = len(N[v] & remaining)
        residual_list_bound = 3 - int(v != omitted and bool(N[v] & I))
        assert degree < residual_list_bound, (index, v, degree, residual_list_bound)
        actual.append(degree)
        bounds.append(residual_list_bound)
        remaining.remove(v)
        checks += 1
    trace.append({"row": index, "I": sorted(I), "omitted": omitted,
                  "order": order, "remaining_degrees": actual,
                  "residual_list_bounds": bounds})

first_matching_row = Counter()
for mask in range(1 << 9):
    P = {v for v in V if mask & (1 << v)}
    if 2 not in P or P == V:
        continue
    for index, (I, omitted, _) in enumerate(rows, start=1):
        if I <= P and omitted not in P:
            first_matching_row[index] += 1
            break
    else:
        raise AssertionError(("uncovered support", P))
assert sum(first_matching_row.values()) == 255
assert [first_matching_row[j] for j in range(1, 9)] == [128, 64, 32, 16, 8, 4, 2, 1]

print(json.dumps({
    "result": "PASS",
    "vertices": len(V), "edges": len(E),
    "valid_four_colorings": 1,
    "valid_edge_deletion_colorings": len(deletion_colorings),
    "valid_peeling_rows": len(rows), "strict_peeling_inequalities": checks,
    "proper_supports_containing_2": 255,
    "first_matching_row_counts": dict(first_matching_row),
    "row_traces": trace,
}, indent=2))
