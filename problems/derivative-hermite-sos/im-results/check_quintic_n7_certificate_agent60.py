"""Verify the exported fifteen-ray quintic certificate by exact arithmetic."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations
from math import factorial, prod
import json
import sys
import sympy as sp

import quintic_graph_search_agent60 as q


filename = sys.argv[1] if len(sys.argv) > 1 else "quintic_n7_primal_agent60.json"
data = json.loads((q.ROOT / filename).read_text())
if isinstance(data, dict):
    data = data["exact_primal"]
certificate = [((row["graph"][0], tuple(row["graph"][1])), Fraction(row["coefficient"])) for row in data]
assert len(certificate) == 15
assert all(c > 0 for g, c in certificate)
target = q.target_coefficients(include_ones=True)
actual = defaultdict(Fraction)
for graph, coefficient in certificate:
    assert sum(graph[1]) == 10
    assert max(map(sum, q.matrix(graph))) <= 4
    for lam, value in q.graph_coefficients(graph, include_ones=True).items():
        actual[lam] += coefficient * value
all_rows = set(target) | set(actual)
assert all(target.get(lam, 0) == actual.get(lam, 0) for lam in all_rows)
print(f"PASS complete monomial-symmetric coefficient identity: {len(all_rows)} partitions, including parts equal to one")


def direct_orbit(graph, xs):
    v, flat = graph
    a = q.matrix(graph)
    edges = [(i, j, a[i][j]) for i in range(v) for j in range(i + 1, v) if a[i][j]]
    total = 0
    for perm in permutations(range(len(xs))):
        total += prod((xs[perm[i]] - xs[perm[j]]) ** (2 * e) for i, j, e in edges)
    return total


t = sp.Symbol("t")
tuples = [(-3, -2, -1, 0, 1, 2, 4), (0, 0, 0, 1, 2, 3, 5), (0, 0, 0, 0, 1, 2, 3), (2, 2, 3, 5, 5, 7, 11)]
for xs in tuples:
    P = sp.prod(t - x for x in xs)
    derivative = sp.diff(P, t, 2) / 42
    expected = Fraction(sp.discriminant(derivative, t))
    observed = sum(c * direct_orbit(g, xs) for g, c in certificate)
    assert expected == observed
print(f"PASS independent direct 7! orbit summation and product/differentiation discriminant at {len(tuples)} integer tuples")
print("PASS strictly positive rational 15-ray square-graph certificate for disc(P_7''/42)")
