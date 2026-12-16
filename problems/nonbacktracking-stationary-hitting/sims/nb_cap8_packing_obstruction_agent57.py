"""Explicit simple degree-eight pieces carrying many selected eight-cuts.

Each open piece has three boundary ports with degree deficits (1,3,4).
The construction and integer graph checks are exact. Floating electrical scores
used by callers are exploration only, not a proof.
"""
from itertools import combinations


def edge(u, v):
    assert u != v
    return (u, v) if u < v else (v, u)


def tree_check(n, E):
    assert len(E) == n - 1
    adjacency = [[] for _ in range(n)]
    for u, v in E:
        adjacency[u].append(v)
        adjacency[v].append(u)
    seen = {0}
    todo = [0]
    while todo:
        for v in adjacency[todo.pop()]:
            if v not in seen:
                seen.add(v)
                todo.append(v)
    assert len(seen) == n


def core_check():
    # Vertices A,B,x,y,z,t are numbered0,...,5.
    weights = {(0, 1): 3, (0, 2): 2, (0, 3): 2, (0, 4): 1,
               (1, 2): 3, (1, 3): 1, (1, 4): 1, (2, 3): 1,
               (2, 4): 1, (2, 5): 1, (3, 4): 1, (3, 5): 3,
               (4, 5): 4}
    degrees = [sum(w for (u, v), w in weights.items() if x in (u, v))
               for x in range(6)]
    assert degrees == [8] * 6
    assert max(weights.values()) == 4
    assert max(sum(w for (u, v), w in weights.items() if u in S and v in S)
               for S in map(set, combinations(range(6), 3))) == 8
    cuts = []
    # Every unordered nonempty proper cut has exactly one shore omitting t.
    for mask in range(1, 1 << 5):
        shore = {i for i in range(5) if mask >> i & 1}
        cuts.append(sum(w for (u, v), w in weights.items()
                        if (u in shore) != (v in shore)))
    assert len(cuts) == 31 and min(cuts) == 8
    return min(cuts)


def piece(depth):
    if depth == 0:
        n = 10
        E = set(combinations(range(8), 2))
        E.update(edge(8, u) for u in range(4))
        E.update(edge(9, u) for u in (4, 5, 6, 8))
        T = {edge(0, u) for u in range(1, 8)} | {(0, 8), (8, 9)}
        cuts = [frozenset(range(s)) for s in (8, 9, 10)]
        ports = (7, 8, 9)
    else:
        s, E0, ports0, T0, cuts0 = piece(depth - 1)
        n = 2 * s + 3
        a, b, c = ports0
        d, e, f = (v + s for v in ports0)
        x, y, z = 2 * s, 2 * s + 1, 2 * s + 2
        E = set(E0) | {edge(u + s, v + s) for u, v in E0}
        added = [(x, v) for v in (b, c, d, e, f)]
        added += [(a, e), (b, f), (c, e)]
        added += [(y, v) for v in (x, b, c, f)]
        added += [(z, v) for v in (x, c, f, y)]
        assert len({edge(u, v) for u, v in added}) == len(added)
        assert not E.intersection(edge(u, v) for u, v in added)
        E.update(edge(u, v) for u, v in added)
        T = set(T0) | {edge(u + s, v + s) for u, v in T0}
        T.update(edge(u, v) for u, v in ((x, c), (x, f), (x, y), (y, z)))
        cuts = list(cuts0) + [frozenset(v + s for v in S) for S in cuts0]
        cuts += [frozenset(range(s0)) for s0 in (2 * s + 1, 2 * s + 2, n)]
        ports = (x, y, z)
    degrees = [0] * n
    for u, v in E:
        degrees[u] += 1
        degrees[v] += 1
    deficits = {ports[0]: 1, ports[1]: 3, ports[2]: 4}
    assert all(degrees[v] == 8 - deficits.get(v, 0) for v in range(n))
    assert len(T) == n - 1 and T <= E
    tree_check(n, T)
    assert n == 13 * 2 ** depth - 3
    assert len(cuts) == 6 * 2 ** depth - 3
    return n, E, ports, T, cuts


def attach_minimal_cap(depth, single=1, triple=(2, 3, 4)):
    """Replace nonroot vertex 1 of the order-ten degree-six minimal cap."""
    triple = tuple(triple)
    assert single in range(1, 9) and len(set(triple)) == 3
    assert all(v in range(1, 9) and v != single for v in triple)
    rest = tuple(v for v in range(1, 9) if v != single and v not in triple)
    s, E0, ports0, T0, cuts0 = piece(depth)
    # Outside vertices are the old base labels 0,2,3,...,9, remapped to0..8.
    # The root is0. Its two remaining nonneighbors are1,2. Other missing edges
    # are the matching(3,4),(5,6),(7,8).
    missing = {(0, 1), (0, 2), (3, 4), (5, 6), (7, 8)}
    E = set(combinations(range(9), 2)) - missing
    E.update(edge(u + 9, v + 9) for u, v in E0)
    a, b, c = (v + 9 for v in ports0)
    E.add(edge(a, single))
    E.update(edge(b, v) for v in triple)
    E.update(edge(c, v) for v in rest)
    # A deterministic outside tree, plus the designated outer port attachment.
    Tout = {(0, v) for v in range(3, 9)} | {(1, 3), (2, 3)}
    T = Tout | {edge(u + 9, v + 9) for u, v in T0} | {edge(c, rest[0])}
    cuts = [frozenset(v + 9 for v in S) for S in cuts0]
    n = s + 9
    degree = [0] * n
    for u, v in E:
        degree[u] += 1
        degree[v] += 1
    assert degree == [6] + [8] * (n - 1)
    assert T <= E and len(T) == n - 1
    tree_check(n, T)
    for S in cuts:
        assert sum((u in S) != (v in S) for u, v in E) == 8
        assert sum((u in S) != (v in S) for u, v in T) == 1
    return n, E, T, cuts


if __name__ == "__main__":
    print("six-vertex recursive core minimum cut", core_check())
    for depth in range(5):
        n, E, T, cuts = attach_minimal_cap(depth)
        print("depth", depth, "n", n, "edges", len(E), "selected8cuts", len(cuts))
    print("PASS: simple cap degrees, spanning trees, selected eight-cuts, and recursive core")
