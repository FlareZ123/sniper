"""Pure exact replay of the frozen47-ray sextic square-graph certificate."""

from collections import defaultdict
from fractions import Fraction
from itertools import permutations
from math import factorial, prod
import json

import sympy as sp

import quintic_graph_search_agent60 as q
from sextic_n8_laman_search_agent60 import frontier_coefficients


data = json.loads((q.ROOT / "sextic_n8_henneberg_primal_agent60.json").read_text())
assert len(data) == 47
certificate = [((row["graph"][0], tuple(row["graph"][1])), Fraction(row["coefficient"])) for row in data]
assert all(c > 0 for graph, c in certificate)
full_target = q.target_coefficients(n=8, r=6, include_ones=True)
full_actual = defaultdict(Fraction)
for graph, coefficient in certificate:
    assert graph[0] == 8 and sum(graph[1]) == 15
    assert max(map(sum, q.matrix(graph))) <= 5
    for lam, value in frontier_coefficients(graph, include_ones=True).items():
        full_actual[lam] += coefficient * value
rows = set(full_target) | set(full_actual)
assert len(rows) == 924
assert all(full_target.get(lam, 0) == full_actual.get(lam, 0) for lam in rows)
print("PASS47 strictly positive rational rays and all924 monomial-symmetric coefficient equalities", flush=True)

xs = (0, 0, 0, 1, 1, 1, 2, 2)
assignments = set(permutations(xs))
assert len(assignments) == 560
duplicate = factorial(3) * factorial(3) * factorial(2)
observed = Fraction(0)
for graph, coefficient in certificate:
    adjacency = q.matrix(graph)
    edges = [(i, j, adjacency[i][j]) for i in range(8) for j in range(i + 1, 8) if adjacency[i][j]]
    value = sum(prod((values[i] - values[j]) ** (2 * e) for i, j, e in edges) for values in assignments) * duplicate
    observed += coefficient * value
t = sp.Symbol("t")
P = sp.prod(t - x for x in xs)
expected = Fraction(sp.discriminant(sp.diff(P, t, 2) / 56, t))
assert observed == expected == Fraction(45415971, 165288374272)
print("PASS independent direct560-assignment orbit sum and product/differentiation discriminant:", expected, flush=True)
print("PASS Δ_(8,6) belongs to the full square-graph cone; the separate complete simple separator proves repeated edges are necessary", flush=True)
