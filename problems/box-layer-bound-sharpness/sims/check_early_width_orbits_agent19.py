"""Exact verification of early-width six-colour grid certificates."""
import json
from collections import Counter
from pathlib import Path
from math import comb

data = json.loads(Path(__file__).with_name("early-width-orbit-agent19.json").read_text())
for width, d in data.items():
    b = int(width)
    p, q, g = d["column_permutation"], d["color_permutation"], d["order"]
    assert sorted(p) == list(range(b)) and sorted(q) == list(range(6))
    rows = []
    for word in d["base_rows"]:
        row = tuple(map(int, word))
        assert len(row) == b and set(row) <= set(range(6))
        initial = row
        for _ in range(g):
            rows.append(row)
            nxt = [-1] * b
            for i, c in enumerate(row):
                nxt[p[i]] = q[c]
            row = tuple(nxt)
        assert row == initial
    a, r = divmod(b, 6)
    F = 6 * comb(a, 2) + r * a
    assert len(rows) == d["height"] == 6 * comb(b, 2) // F
    pairs = Counter()
    for row in rows:
        footprint = [(i, j, row[i]) for i in range(b) for j in range(i+1, b) if row[i] == row[j]]
        assert len(footprint) == F
        pairs.update(footprint)
    assert max(pairs.values()) == 1
    unused = sorted(set((i,j,c) for i in range(b) for j in range(i+1,b) for c in range(6)) - set(pairs))
    print(f"PASS width={b}, height={len(rows)}, distinct={len(pairs)}, unused={unused}")
