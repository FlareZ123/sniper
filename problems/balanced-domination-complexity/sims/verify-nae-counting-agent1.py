"""Exact local certificate for the Darmann-Doecker E(x,y) counting reduction.
No dependencies; does not claim to implement the published PMC planarization.
"""
from collections import Counter
from itertools import product

V = tuple("xyabcdefghi")
CLAUSES = tuple(tuple(s.split()) for s in (
    "x a b", "y c d", "y e f", "a c g", "a e d", "a h i",
    "b e h", "b f h", "b g i", "c e i", "c f g", "d g h", "d f i"))

def connected_after_deletion(gone=None):
    nodes = set(V) | set(range(len(CLAUSES)))
    nodes.discard(gone)
    adj = {v: set() for v in nodes}
    for k, clause in enumerate(CLAUSES):
        for v in clause:
            if v != gone:
                adj[v].add(k)
                adj[k].add(v)
    seen = {next(iter(nodes))}
    queue = list(seen)
    for v in queue:
        for w in adj[v] - seen:
            seen.add(w)
            queue.append(w)
    return seen == nodes

def main():
    deg = Counter(v for c in CLAUSES for v in c)
    assert deg["x"] == 1 and deg["y"] == 2
    assert all(deg[v] == 4 for v in "abcdefghi")
    assert len(set(map(frozenset, CLAUSES))) == 13
    assert all(len(set(c)) == 3 for c in CLAUSES)
    table = {}
    for x, y in product((0, 1), repeat=2):
        matches = []
        for bits in product((0, 1), repeat=9):
            b = dict(zip(V, (x, y, *bits)))
            if all(0 < sum(b[v] for v in c) < 3 for c in CLAUSES):
                matches.append("".join(map(str, bits)))
        table[x, y] = matches
    assert table == {(0, 0): ["111101000"], (0, 1): [],
                     (1, 0): [], (1, 1): ["000010111"]}
    for gone in (None, *V):
        assert connected_after_deletion(gone), gone
    print("All 2048 assignments and 12 connectivity checks PASS:", table)

if __name__ == "__main__":
    main()
