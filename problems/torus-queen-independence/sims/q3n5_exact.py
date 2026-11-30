#!/usr/bin/env python3
"""Exact Q_3(5) computation; Python standard library only.

Vertices are Z_5^3. A pair conflicts iff its difference is t*e (mod 5)
for nonzero t and nonzero e in {-1,0,1}^3. A placement is a clique in
the complementary safe-difference graph.
"""
from itertools import product

P = 5
VERTICES = list(product(range(P), repeat=3))
DIRECTIONS = set()
for e in product((-1, 0, 1), repeat=3):
    if e == (0, 0, 0):
        continue
    first = next(x for x in e if x)
    DIRECTIONS.add(e if first > 0 else tuple(-x for x in e))
assert len(DIRECTIONS) == 13

QUEEN_DISPLACEMENTS = {
    tuple((t * e[j]) % P for j in range(3))
    for e in DIRECTIONS for t in range(1, P)
}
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

# Search 1: maximum-clique branch-and-bound with a greedy coloring bound.
best = 0
best_clique = []
recursive_nodes = branches = color_prunes = 0

def greedy_color_order(candidates):
    order, bounds = [], []
    uncolored = candidates
    color = 0
    while uncolored:
        color += 1
        available = uncolored
        while available:
            bit = available & -available
            v = bit.bit_length() - 1
            order.append(v)
            bounds.append(color)
            uncolored ^= bit
            available ^= bit
            available &= ~ADJ[v]
    return order, bounds

def expand(clique, candidates):
    global best, best_clique, recursive_nodes, branches, color_prunes
    recursive_nodes += 1
    order, bounds = greedy_color_order(candidates)
    for i in range(len(order) - 1, -1, -1):
        if len(clique) + bounds[i] <= best:
            color_prunes += 1
            return
        v = order[i]
        bit = 1 << v
        if not (candidates & bit):
            continue
        branches += 1
        next_clique = clique + [v]
        next_candidates = candidates & ADJ[v]
        if next_candidates:
            expand(next_clique, next_candidates)
        elif len(next_clique) > best:
            best = len(next_clique)
            best_clique = next_clique
        candidates &= ~bit

expand([], (1 << N) - 1)
witness = [VERTICES[i] for i in best_clique]
for i, x in enumerate(witness):
    for y in witness[i + 1:]:
        d = tuple((y[k] - x[k]) % P for k in range(3))
        assert d not in QUEEN_DISPLACEMENTS

# Search 2: independent exhaustive search for an 8-clique, with increasing
# vertex order and cardinality pruning only (no coloring upper bound).
direct_nodes = 0
def has_clique_of_size(candidates, need):
    global direct_nodes
    direct_nodes += 1
    if need == 0:
        return True
    if candidates.bit_count() < need:
        return False
    while candidates:
        bit = candidates & -candidates
        v = bit.bit_length() - 1
        candidates ^= bit
        next_candidates = candidates & ADJ[v]
        if next_candidates.bit_count() >= need - 1:
            if has_clique_of_size(next_candidates, need - 1):
                return True
    return False

has_eight = has_clique_of_size((1 << N) - 1, 8)
assert best == 7
assert not has_eight

print(f"Q_3(5) = {best}")
print(f"witness = {witness}")
print("queen_graph_degree = 52; safe_graph_degree = 72")
print(f"coloring_solver_recursive_nodes = {recursive_nodes}")
print(f"coloring_solver_branches = {branches}; color_prunes = {color_prunes}")
print(f"independent_no_8_clique_search_nodes = {direct_nodes}; found = {has_eight}")
