"""Verify the fixed exact separator without numerical optimization packages.

Default: reconstruct all608 graph coefficient polynomials (about90 seconds).
Pass --cached to read the already reconstructed exact integer column matrix.
The graph-completeness and collision lemmas are in the companion manuscripts.
"""

from fractions import Fraction
from itertools import combinations
import json
import sys

import quintic_graph_search_agent60 as q
from sextic_n8_laman_search_agent60 import frontier_coefficients


certificate = json.loads((q.ROOT / "sextic_n8_simple_separator_agent60.json").read_text())
rows = [tuple(lam) for lam in certificate["rows"]]
weights = certificate["integer_weights"]
assert len(rows) == len(weights) == 48
assert all(isinstance(w, int) for w in weights)
graphs = [(v, tuple(flat)) for v, flat in json.loads((q.ROOT / "laman_complements_n8_agent60.json").read_text())]
assert len(graphs) == 608
assert len({q.canonical_general(q.matrix(g)) for g in graphs}) == 608
cached = None
if "--cached" in sys.argv:
    data = json.loads((q.ROOT / "sextic_n8_laman_columns_agent60.json").read_text())
    source_rows = [tuple(lam) for lam in data["rows"]]
    indices = [source_rows.index(lam) for lam in rows]
    assert len(data["columns"]) == 608
    cached = [[column[i] for i in indices] for column in data["columns"]]
values = []
for j, graph in enumerate(graphs):
    assert graph[0] == 8 and sum(graph[1]) == 15 and max(graph[1]) == 1
    adjacency = q.matrix(graph)
    # Check every collision inequality, equivalently Laman sparsity of the
    # ordinary complement. This validates every item; completeness is analytic.
    for size in range(2, 9):
        for S in combinations(range(8), size):
            complement_edges = sum(1 - adjacency[a][b] for a, b in combinations(S, 2))
            assert complement_edges <= 2 * size - 3
    if cached is None:
        polynomial = frontier_coefficients(graph)
        column = [polynomial.get(lam, 0) for lam in rows]
    else:
        column = cached[j]
    value = sum(w * c for w, c in zip(weights, column))
    assert value >= 0, j
    values.append(value)
    if j % 100 == 99:
        print(f"verified {j+1}/608 exact graph inequalities", flush=True)
target = q.target_coefficients(n=8, r=6)
target_value = sum(w * target.get(lam, Fraction(0)) for w, lam in zip(weights, rows))
assert target_value == Fraction(certificate["target_value"]) < 0
assert sum(v == 0 for v in values) == 534
print("PASS608 exact graph inequalities,534 zero rays, and strict negative target:", target_value, flush=True)
print("PASS exact finite obstruction; the complete simple-face and descent proofs yield the all-n threshold", flush=True)
