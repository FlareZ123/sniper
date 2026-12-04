"""Pure exact full-coordinate replay of nineteen simple quartic certificates."""

from collections import defaultdict
from fractions import Fraction
import json

import quintic_graph_search_agent60 as q


certificates = json.loads((q.ROOT / "quartic_simple_certificates_agent60.json").read_text())
assert [entry["n"] for entry in certificates] == list(range(4, 23))
total = 0
for entry in certificates:
    n = entry["n"]
    assert entry["kind"] == "positive"
    target = q.target_coefficients(n=n, r=4, include_ones=True)
    actual = defaultdict(Fraction)
    for row in entry["terms"]:
        graph = (row["graph"][0], tuple(row["graph"][1]))
        coefficient = Fraction(row["coefficient"])
        assert coefficient > 0 and graph[0] <= n
        assert sum(graph[1]) == 6 and max(graph[1]) == 1
        assert max(map(sum, q.matrix(graph))) <= 3
        for lam, value in q.graph_coefficients(graph, include_ones=True).items():
            actual[lam] += coefficient * value
    rows = set(target) | set(actual)
    assert all(target.get(lam, 0) == actual.get(lam, 0) for lam in rows), n
    total += len(rows)
    print(f"PASS n={n}: {len(entry['terms'])} positive simple rays; all{len(rows)} full monomial coordinates", flush=True)
print(f"PASS all19 simple terminal-quartic certificates, {total} full exact coordinate equalities", flush=True)
