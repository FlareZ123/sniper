"""Exact certificate check: Python 3.8+, standard library only."""
from pathlib import Path
from collections import Counter

root = Path(__file__).resolve().parents[1] / "im-results"
M = 10567**3
U = list(range(3697, 4326))

def read(name):
    return [tuple(map(int, row.split())) for row in
            (root / name).read_text().splitlines() if row.strip()]

A = read("partition-87-agent7.txt")
B = A[:82] + read("partition-87-alternative-tail-agent7.txt")
for label, P in [("A", A), ("B", B)]:
    assert len(P) == 87 and all(P)
    assert sorted(x for block in P for x in block) == U
    assert all(sum(pow(x, -1, M) for x in block) % M == 0
               for block in P)
    print(label, "PASS", sorted(Counter(map(len, P)).items()))
assert {frozenset(b) for b in A} != {frozenset(b) for b in B}
