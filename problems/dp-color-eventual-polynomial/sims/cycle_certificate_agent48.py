"""Independent exact short-cycle census for the explicit DP31 face graph.

No author code is imported. This corroborates the optional coefficient 315;
the analytic nonpolynomiality proof requires only the displayed odd-sign cycle.
"""
from itertools import combinations
import json

FACETS = ("123", "124", "135", "146", "156", "236", "245", "256", "345", "346")
NEGATIVE = {frozenset(map(int, e)) for e in ("25", "26", "34", "36", "45")}
faces = sorted({frozenset(c) for f in FACETS for k in (1, 2, 3)
                for c in combinations(map(int, f), k)},
               key=lambda a: (len(a), tuple(sorted(a))))
adj = [[] for _ in faces]
sign = {}
for i, a in enumerate(faces):
    for j in range(i + 1, len(faces)):
        b = faces[j]
        if a < b or b < a:
            adj[i].append(j)
            adj[j].append(i)
            sign[i, j] = sign[j, i] = int(frozenset((min(a), min(b))) in NEGATIVE)

counts = {k: [0, 0] for k in range(3, 7)}
for root in range(len(faces)):
    def visit(path, parity):
        last = path[-1]
        if len(path) >= 3 and root in adj[last] and path[1] < last:
            counts[len(path)][parity ^ sign[last, root]] += 1
        if len(path) == 6:
            return
        for nxt in adj[last]:
            if nxt > root and nxt not in path:
                visit(path + [nxt], parity ^ sign[last, nxt])
    visit([root], 0)

expected = {3: [60, 0], 4: [105, 0], 5: [240, 0], 6: [680, 315]}
assert len(faces) == 31
assert sum(map(len, adj)) // 2 == 90
assert counts == expected, counts
print(json.dumps({"vertices": len(faces), "edges": sum(map(len, adj)) // 2,
                  "cycles_balanced_unbalanced": counts,
                  "leading_difference_degree": 25,
                  "leading_difference_coefficient": counts[6][1],
                  "status": "PASS"}, indent=2))
