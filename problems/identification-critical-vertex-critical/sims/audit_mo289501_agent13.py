from functools import lru_cache
from itertools import combinations

N = 17
V = range(N)

def cw(a, b):
    return (b - a) % N

def dist(a, b):
    return min(cw(a, b), cw(b, a))

def adj(a, b):
    return a != b and dist(a, b) <= 5

def near(a, b):
    return dist(a, b) <= 5

def is_connected(branch, edge=adj):
    if not branch:
        return False
    seen = {branch[0]}
    todo = [branch[0]]
    while todo:
        x = todo.pop()
        for y in branch:
            if y not in seen and edge(x, y):
                seen.add(y)
                todo.append(y)
    return len(seen) == len(branch)

def touches(A, B, edge=adj):
    return any(edge(x, y) for x in A for y in B)

def model_ok(branches, edge=adj, allowed=None):
    flat = [x for B in branches for x in B]
    if len(flat) != len(set(flat)):
        return False
    if allowed is not None and not set(flat) <= set(allowed):
        return False
    if not all(is_connected(B, edge) for B in branches):
        return False
    return all(
        touches(branches[i], branches[j], edge)
        for i in range(len(branches))
        for j in range(i + 1, len(branches))
    )

# An independent triple would require three cyclic gaps of at least six.
independent_triples = [
    (a, b, c)
    for a, b, c in combinations(V, 3)
    if not adj(a, b) and not adj(b, c) and not adj(a, c)
]
assert not independent_triples

# For every deleted vertex, pair the other vertices at offsets i and i+8.
for u in V:
    pairs = [((u + i) % 17, (u + i + 8) % 17) for i in range(1, 9)]
    assert len({x for pair in pairs for x in pair}) == 16
    assert all(not adj(x, y) for x, y in pairs)

base = [
    [0], [1], [2], [3], [4], [5],
    [6, 7, 12], [8, 9, 14], [10, 11, 16],
]
assert model_ok(base)

# Exhaust all nonempty singleton cliques and compute the maximum matching
# of pair branches whose two endpoints touch every singleton.
cliques = []
for mask in range(1, 1 << N):
    S = [v for v in V if (mask >> v) & 1]
    if all(adj(x, y) for x, y in combinations(S, 2)):
        cliques.append(tuple(S))

def max_matching(vertices, edges):
    index = {v: i for i, v in enumerate(vertices)}
    incidence = [0] * len(vertices)
    for x, y in edges:
        i, j = index[x], index[y]
        incidence[i] |= 1 << j
        incidence[j] |= 1 << i

    @lru_cache(None)
    def solve(mask):
        if not mask:
            return 0
        bit = mask & -mask
        i = bit.bit_length() - 1
        rest = mask ^ bit
        best = solve(rest)
        neighbors = incidence[i] & rest
        while neighbors:
            chosen = neighbors & -neighbors
            neighbors ^= chosen
            best = max(best, 1 + solve(rest ^ chosen))
        return best

    return solve((1 << len(vertices)) - 1)

packing_stats = []
for S in cliques:
    s = len(S)
    outside = [x for x in V if x not in S]
    eligible = [
        (x, y)
        for x, y in combinations(outside, 2)
        if adj(x, y) and all(adj(z, x) or adj(z, y) for z in S)
    ]
    p = max_matching(outside, eligible)
    bound = 12 - 2 * s
    assert p <= bound, (S, p, bound)
    packing_stats.append((s, p, bound))

# Independently check the normalized six-step gap lemma for endpoints 0,d.
gap_cases = 0
for d in range(6):
    for x, y in combinations(V, 2):
        if not adj(x, y):
            continue
        if not (near(0, x) or near(0, y)):
            continue
        if not (near(d, x) or near(d, y)):
            continue
        if near(0, x) and near(d, x):
            continue
        if near(0, y) and near(d, y):
            continue
        gap_cases += 1
        candidates = []
        for z in (x, y):
            g = (z + 6) % 17
            if 0 < cw(0, g) < d and not near(g, x) and not near(g, y):
                candidates.append(g)
        assert candidates, (d, x, y, "gap failure")

# Explicit canonical K10 models for the three nonedge distances.
canonical = {
    6: [
        [0], [7], [8], [9], [10], [11], [12],
        [2, 1, 13], [5, 3, 15], [4, 16, 14],
    ],
    7: [
        [0], [1], [2], [3], [4], [5], [6],
        [8, 11, 14], [9, 12, 15], [10, 13, 16],
    ],
    8: [
        [0], [1], [2], [3], [4], [5], [6],
        [7, 11, 13], [9, 12, 15], [10, 14, 16],
    ],
}

quotient_nonedges = 0
for u, v in combinations(V, 2):
    if adj(u, v):
        continue
    d = dist(u, v)
    assert d in canonical
    forward = cw(u, v) <= 8

    def orient(x):
        return (u + x) % 17 if forward else (u - x) % 17

    branches = [[orient(x) for x in B] for B in canonical[d]]

    def quotient_adj(x, y):
        if x == y:
            return False
        return (
            adj(x, y)
            or (x == u and adj(v, y))
            or (y == u and adj(v, x))
        )

    assert v not in [x for B in branches for x in B]
    assert model_ok(branches, quotient_adj, allowed=[x for x in V if x != v])
    quotient_nonedges += 1

packing_maxima = {
    s: max(p for ss, p, _ in packing_stats if ss == s)
    for s in sorted({ss for ss, _, _ in packing_stats})
}

assert len(cliques) == 544
assert packing_maxima == {1: 8, 2: 7, 3: 6, 4: 4, 5: 2, 6: 0}
assert gap_cases == 20
assert quotient_nonedges == 51

print("independent_triples", len(independent_triples))
print("cliques_checked", len(cliques))
print("max_singleton_size", max(map(len, cliques)))
print("packing_maxima_by_s", packing_maxima)
print("gap_cases_checked", gap_cases)
print("quotient_nonedges_checked", quotient_nonedges)
print("base_model", model_ok(base))
