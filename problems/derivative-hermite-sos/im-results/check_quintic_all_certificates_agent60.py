"""Full-coordinate and independent binary-tuple checks of exported certificates."""

from collections import defaultdict
from fractions import Fraction
from math import comb, factorial
import json

import sympy as sp

import quintic_graph_search_agent60 as q


def binary_orbit(graph, n, zeros):
    a = q.matrix(graph)
    v = len(a)
    colors = {}
    polynomial = {0: 1}
    for seed in range(v):
        if seed in colors:
            continue
        colors[seed] = 0
        stack = [seed]
        sizes = [0, 0]
        while stack:
            i = stack.pop()
            sizes[colors[i]] += 1
            for j, weight in enumerate(a[i]):
                if not weight:
                    continue
                if j in colors:
                    if colors[j] == colors[i]:
                        return 0
                else:
                    colors[j] = 1 - colors[i]
                    stack.append(j)
        nxt = defaultdict(int)
        for degree, coefficient in polynomial.items():
            for s in sizes:
                nxt[degree + s] += coefficient
        polynomial = nxt
    count = sum(c * comb(n - v, zeros - d) for d, c in polynomial.items() if 0 <= zeros - d <= n - v)
    return count * factorial(zeros) * factorial(n - zeros)


t = sp.Symbol("t")
bundle = json.loads((q.ROOT / "quintic_threshold_certificates_agent60.json").read_text())
assert bundle["terminal_degree"] == 5
cases = sorted(bundle["certificates"], key=lambda case: case["n"])
assert [case["n"] for case in cases] == list(range(5, 24))
total_coordinates = 0
for case in cases:
    n = case["n"]
    data = case["terms"]
    certificate = [((row["graph"][0], tuple(row["graph"][1])), Fraction(row["coefficient"])) for row in data]
    assert all(c > 0 for g, c in certificate)
    target = q.target_coefficients(n=n, include_ones=True)
    actual = defaultdict(Fraction)
    for graph, coefficient in certificate:
        assert graph[0] <= n and sum(graph[1]) == 10
        assert max(map(sum, q.matrix(graph))) <= 4
        for lam, value in q.graph_coefficients(graph, include_ones=True).items():
            actual[lam] += coefficient * value
    rows = set(target) | set(actual)
    assert all(target.get(lam, 0) == actual.get(lam, 0) for lam in rows), n
    total_coordinates += len(rows)
    zeros = n // 2
    P = t**zeros * (t - 1)**(n - zeros)
    qn = sp.diff(P, t, n - 5) * sp.Rational(factorial(5), factorial(n))
    expected = Fraction(sp.discriminant(qn, t))
    observed = sum(c * binary_orbit(g, n, zeros) for g, c in certificate)
    assert expected == observed, n
    print(f"PASS n={n}: {len(certificate)} positive rational rays; {len(rows)} full coordinates; exact binary-root orbit diagnostic", flush=True)
print(f"PASS {len(cases)} complete quintic certificates, {total_coordinates} full coefficient equalities", flush=True)
