"""Independent exact checks for the two Caputi–Celoria–Collari witnesses."""
from collections import Counter
from itertools import combinations
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


def component(adj, support, start):
    reached = front = start
    while front:
        neighbors = 0
        for bit in bits(front):
            neighbors |= adj[bit.bit_length() - 1]
        front = neighbors & support & ~reached
        reached |= front
    return reached


def graph(n, edges):
    adj = [0] * n
    for i, j in edges:
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    return adj


def seven():
    edges = [(i, (i + 1) % 5) for i in range(5)]
    edges += [(i, j) for i in range(5) for j in (5, 6)]
    adj = graph(7, edges)
    basis = [[] for _ in range(8)]
    for support in range(1, 128):
        left = support
        while left:
            c = component(adj, support, left & -left)
            basis[support.bit_count()].append((support, c))
            left ^= c
    ranks = []
    for k in range(7):
        coord = {sc: i for i, sc in enumerate(basis[k + 1])}
        pivots = {}
        for support, c in basis[k]:
            col = 0
            for v in bits(127 ^ support):
                nxt = support | v
                d = component(adj, nxt, c & -c)
                col ^= 1 << coord[nxt, d]
            while col and col.bit_length() in pivots:
                col ^= pivots[col.bit_length()]
            if col:
                pivots[col.bit_length()] = col
        ranks.append(len(pivots))
    dims = [len(g) for g in basis]
    betti = [d - a - b for d, a, b in zip(dims, [0] + ranks, ranks + [0])]
    assert betti == [0, 0, 1, 1, 0, 0, 0, 0]
    print("7: component-chain dimensions", dims, "ranks", ranks, "Betti", betti)


def projective_graph():
    tris = [tuple(map(int, x)) for x in
            "012 013 024 035 045 125 134 145 234 235".split()]
    mids = {edge: i + 6 for i, edge in enumerate(combinations(range(6), 2))}
    edges = set()
    for edge, m in mids.items():
        edges.update((v, m) for v in edge)
    for tri in tris:
        ms = [mids[e] for e in combinations(tri, 2)]
        edges.update(tuple(sorted(pair)) for pair in combinations(ms, 2))
    return graph(21, set(combinations(range(21), 2)) - edges)


def smith_after_collapse(adj):
    # Enumerate failed connected domination directly. Downward closure lets us
    # skip a set once any designated facet already succeeds at domination.
    n = len(adj)
    full = (1 << n) - 1
    faces = {0}
    for support in range(1, full + 1):
        v = support & -support
        if support ^ v not in faces:
            continue
        if component(adj, support, v) != support:
            faces.add(support)
            continue
        # A vertex outside support is undominated iff its open neighborhood misses it.
        if any(not (adj[w.bit_length() - 1] & support) for w in bits(full ^ support)):
            faces.add(support)
    initial = Counter(s.bit_count() for s in faces)
    count = 0
    # Generic free-face collapse, independent of the proposed gap-free retraction.
    for size in range(max(initial) - 1, 0, -1):
        for s in sorted(x for x in faces if x.bit_count() == size):
            if s not in faces:
                continue
            up = [s | w for w in bits(full ^ s) if (s | w) in faces]
            if len(up) == 1:
                faces.remove(s)
                faces.remove(up[0])
                count += 1
    sizes = Counter(s.bit_count() for s in faces)
    print("21: L face counts by cardinality", sorted(initial.items()),
          "elementary collapses", count, "remaining", sorted(sizes.items()))
    groups = []
    for size in range(max(sizes) + 1):
        groups.append(sorted(s for s in faces if s.bit_count() == size))
    ranks = [0]
    torsion = [[]]
    for lower, upper in zip(groups, groups[1:]):
        index = {x: i for i, x in enumerate(lower)}
        mat = Matrix.zeros(len(lower), len(upper))
        for j, s in enumerate(upper):
            for i, w in enumerate(bits(s)):
                mat[index[s ^ w], j] = (-1) ** i
        diagonal = smith_normal_form(mat, domain=ZZ)
        factors = [abs(int(diagonal[i, i])) for i in range(min(diagonal.shape))
                   if diagonal[i, i]]
        ranks.append(len(factors))
        torsion.append([d for d in factors if d > 1])
    # Torsion of cohomology in degree k equals torsion of coker(boundary_k^T).
    # Our group index is face cardinality, one higher than simplicial dimension.
    for i, group in enumerate(groups):
        free = len(group) - ranks[i] - (ranks + [0])[i + 1]
        assert free == 0
        assert torsion[i] == ([2] if i == 3 else [])
    print("21: augmented boundary ranks", ranks, "nonunit Smith factors", torsion)


if __name__ == "__main__":
    seven()
    smith_after_collapse(projective_graph())
