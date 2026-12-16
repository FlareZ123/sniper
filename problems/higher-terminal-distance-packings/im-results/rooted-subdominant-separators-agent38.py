"""Exact arithmetic certificate for the rooted subdominant separator theorem."""
import json
from itertools import combinations
from pathlib import Path

data = json.loads(Path(__file__).with_name("metric-cone-rays-5-7-agent38.json").read_text())

def twice_length(d, a):
    u = [i for i in range(len(d)) if i != a]
    h = [d[a][i] for i in u]
    # Maximum spanning-tree weight in doubled Gromov-product weights.
    n = len(u)
    visited = {0}
    best = [h[0] + h[i] - d[u[0]][u[i]] for i in range(n)]
    weight = 0
    while len(visited) < n:
        j = max((i for i in range(n) if i not in visited), key=lambda i: best[i])
        weight += best[j]
        visited.add(j)
        for i in range(n):
            best[i] = max(best[i], h[j] + h[i] - d[u[j]][u[i]])
    return 2 * sum(h) - weight

for n, count, orbits in [(5, 25, 3), (6, 296, 8), (7, 55226, 46)]:
    rows = data[str(n)]["rays"]
    assert len(rows) == orbits and sum(x["orbit_size"] for x in rows) == count
    slacks = []
    for row in rows:
        d = [[0] * n for _ in range(n)]
        values = row["d"]
        assert len(values) == n * (n - 1) // 2
        k = 0
        for j in range(n):
            for i in range(j):
                d[i][j] = d[j][i] = values[k]
                k += 1
        assert min(values) >= 0 and max(values) > 0
        assert all(d[i][j] <= d[i][k] + d[k][j] for i in range(n) for j in range(n) for k in range(n))
        slack = (n*n//4) * sum(twice_length(d,a) for a in range(n)) - 2*n*sum(values)
        assert slack >= 0, (n, row, slack)
        slacks.append(slack)
    print(n, "orbits", orbits, "rays", count, "minimum slack", min(slacks))
