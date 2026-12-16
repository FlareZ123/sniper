"""Exact, standard-library reproduction of the 56-vertex counterexample."""
from itertools import combinations

BLOCKS = [
    1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,
    84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,
    296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,
    655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,
    1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,
    1366016,1385984,1575712,1578176,1597446,1671192]
MATCHING = [
    (0,54),(1,55),(2,51),(3,47),(4,49),(5,48),(6,53),(7,19),(8,44),(9,45),
    (10,52),(11,42),(12,46),(13,38),(14,40),(15,41),(16,39),(17,36),(18,37),
    (20,34),(21,35),(22,33),(23,32),(24,31),(25,43),(26,30),(27,29),(28,50)]
assert len(BLOCKS) == len(set(BLOCKS)) == 56
assert all(x > 0 and x.bit_count() == 6 for x in BLOCKS)
V = range(56)
adj = [{j for j in V if i != j and not BLOCKS[i] & BLOCKS[j]} for i in V]
closed = [r | {i} for i,r in enumerate(adj)]
assert all(len(r) == 10 for r in adj)
assert all((j in adj[i]) == (i in adj[j]) for i in V for j in V)
assert all(len(closed[i] & closed[j]) == (11 if i == j else 2) for i in V for j in V)
assert all(not adj[i] & adj[j] for i,j in combinations(V,2) if j in adj[i])
assert all(j in adj[i] for i,j in MATCHING)
assert sorted(x for e in MATCHING for x in e) == list(V)
assert 4 * 26**2 + 81 * 26 > 4536
print("PASS: explicit triangle-free graph, closed-neighborhood counts, perfect matching 28, residual bound 25")
