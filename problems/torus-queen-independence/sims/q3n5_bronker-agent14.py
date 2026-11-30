#!/usr/bin/env python3
"""Independent standard-library Bron-Kerbosch replay of Q_3(5).

Builds the safe-difference graph directly from the torus-queen definition,
then enumerates every maximal clique with pivoted Bron-Kerbosch. No code from
the original coloring-bound branch-and-bound implementation is imported.
"""
from itertools import product

P = 5
VERTICES = list(product(range(P), repeat=3))
DIRECTIONS = []
for e in product((-1, 0, 1), repeat=3):
    if e == (0, 0, 0):
        continue
    if next(x for x in e if x) > 0:
        DIRECTIONS.append(e)

QUEEN_DISPLACEMENTS = {
    tuple((t * e[j]) % P for j in range(3))
    for e in DIRECTIONS
    for t in range(1, P)
}
assert len(DIRECTIONS) == 13
assert len(QUEEN_DISPLACEMENTS) == 52

N = len(VERTICES)
ADJ = [0] * N
for i, x in enumerate(VERTICES):
    for j in range(i + 1, N):
        y = VERTICES[j]
        d = tuple((y[k] - x[k]) % P for k in range(3))
        if d not in QUEEN_DISPLACEMENTS:
            ADJ[i] |= 1 << j
            ADJ[j] |= 1 << i
assert all(mask.bit_count() == 72 for mask in ADJ)

best = []
nodes = 0
maximal_cliques = 0


def bron_kerbosch(R, Pset, Xset):
    """Enumerate all maximal cliques in R union Pset union Xset."""
    global best, nodes, maximal_cliques
    nodes += 1
    if not Pset and not Xset:
        maximal_cliques += 1
        if len(R) > len(best):
            best = R.copy()
        return

    union = Pset | Xset
    if union:
        pivot = max(
            (v for v in range(N) if (union >> v) & 1),
            key=lambda v: (Pset & ADJ[v]).bit_count(),
        )
        candidates = Pset & ~ADJ[pivot]
    else:
        candidates = Pset

    while candidates:
        bit = candidates & -candidates
        v = bit.bit_length() - 1
        bron_kerbosch(R + [v], Pset & ADJ[v], Xset & ADJ[v])
        Pset &= ~bit
        Xset |= bit
        candidates &= ~bit


bron_kerbosch([], (1 << N) - 1, 0)

witness = [VERTICES[v] for v in best]
for i, x in enumerate(witness):
    for y in witness[i + 1:]:
        d = tuple((y[k] - x[k]) % P for k in range(3))
        assert d not in QUEEN_DISPLACEMENTS

assert len(best) == 7
print(f"Q_3(5) = {len(best)}")
print(f"vertices = {N}; safe_degree = 72; safe_edges = {sum(x.bit_count() for x in ADJ)//2}")
print(f"maximal_cliques = {maximal_cliques}; recursion_nodes = {nodes}")
print(f"witness = {witness}")
