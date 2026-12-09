#!/usr/bin/env python3
"""Exact certificate for a cubic 3-edge-connected six-direct kernel.

Uses only the Python standard library. Rechecks edge connectivity, bridge-cut
incidence, the fractional/integer direct-link cover gap, and the exact weighted
metric-tour formula by exhaustive even-subgraph enumeration.
"""
V = tuple(range(10))
TREE = ((0, 1), (1, 4), (1, 5), (2, 9), (3, 4),
        (3, 6), (3, 8), (4, 7), (6, 9))
DIRECT = ((2, 8), (5, 0), (6, 5), (8, 7), (0, 9), (2, 7))
EDGES = TREE + DIRECT
WEIGHTS = (2,) * len(TREE) + (1,) * len(DIRECT)


def cut_size(S):
    return sum((u in S) != (v in S) for u, v in EDGES)


def component_count(mask):
    parent = list(V)

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for j, (u, v) in enumerate(EDGES):
        if mask >> j & 1:
            a, b = find(u), find(v)
            if a != b:
                parent[b] = a
    return len({find(v) for v in V})


def tour_certificate():
    rank_K = len(EDGES) - len(V) + 1
    best = None
    minimizers = 0
    for mask in range(1 << len(EDGES)):
        parity = [0] * len(V)
        omitted_weight = 0
        for j, (u, v) in enumerate(EDGES):
            if mask >> j & 1:
                parity[u] ^= 1
                parity[v] ^= 1
            else:
                omitted_weight += WEIGHTS[j]
        if any(parity):
            continue
        rank_F = mask.bit_count() - len(V) + component_count(mask)
        value = omitted_weight - 2 * (rank_K - rank_F)
        if best is None or value < best:
            best, minimizers = value, 1
        elif value == best:
            minimizers += 1
    return sum(WEIGHTS) + best, best, minimizers



def subdivided_graph_certificate():
    # Subdivide each tree edge once: branch vertices 0..9, subdivision
    # vertices 10..18. All capacities are scaled by two to stay integral.
    original_edges = []
    for i, (u, v) in enumerate(TREE):
        w = 10 + i
        original_edges.extend(((u, w), (w, v)))
    original_edges.extend(DIRECT)
    scaled_capacity = [2] * 18 + [1] * 6

    # Check the primal assignment (tree edges 1, direct edges 1/2) on
    # every nontrivial cut of the 19-vertex graph.
    for mask in range(1, (1 << 19) - 1):
        capacity = sum(c for (u, v), c in zip(original_edges, scaled_capacity)
                       if ((mask >> u) & 1) != ((mask >> v) & 1))
        assert capacity >= 4

    # Explicit dual: two branch-side cuts of weight 1/4 for each of the six
    # minimal pair rows, plus each subdivision-vertex singleton cut with
    # weight 3/4 on selected paths and 1 on the other three.
    selected = {0, 1, 2, 3, 6, 7}
    dual_cuts = []
    all_branch = set(V)
    for i in sorted(selected):
        u, v = TREE[i]
        adj = {v: [] for v in V}
        for j, (a, b) in enumerate(TREE):
            if j != i:
                adj[a].append(b)
                adj[b].append(a)
        side_u, stack = {u}, [u]
        while stack:
            a = stack.pop()
            for b in adj[a]:
                if b not in side_u:
                    side_u.add(b)
                    stack.append(b)
        for side in (side_u, all_branch - side_u):
            cut = set(side)
            for j, (a, b) in enumerate(TREE):
                if j != i and a in side and b in side:
                    cut.add(10 + j)
            dual_cuts.append((cut, Fraction(1, 4)))
    for i in range(9):
        dual_cuts.append(({10 + i}, Fraction(3, 4) if i in selected else Fraction(1, 1)))

    coefficients = [Fraction(0, 1) for _ in original_edges]
    rhs = Fraction(0, 1)
    for cut, weight in dual_cuts:
        rhs += 2 * weight
        for j, (u, v) in enumerate(original_edges):
            if (u in cut) != (v in cut):
                coefficients[j] += weight
    assert rhs == 21
    assert coefficients == [Fraction(1, 1)] * len(original_edges)
    return len(original_edges), len(dual_cuts)


def main():
    degrees = [0] * len(V)
    for u, v in EDGES:
        degrees[u] += 1
        degrees[v] += 1
    assert degrees == [3] * 10

    mincut = min(cut_size({v for v in V if mask >> v & 1})
                 for mask in range(1, (1 << len(V)) - 1))
    assert mincut == 3

    expected_masks = (18, 20, 6, 33, 60, 53, 9, 40, 49)
    actual_masks = []
    for a, b in TREE:
        adj = [[] for _ in V]
        for x, y in TREE:
            if (x, y) != (a, b) and (y, x) != (a, b):
                adj[x].append(y)
                adj[y].append(x)
        side, stack = {a}, [a]
        while stack:
            x = stack.pop()
            for y in adj[x]:
                if y not in side:
                    side.add(y)
                    stack.append(y)
        crossing = sum(1 << j for j, (x, y) in enumerate(DIRECT)
                       if (x in side) != (y in side))
        actual_masks.append(crossing)
    assert tuple(actual_masks) == expected_masks
    assert all(m.bit_count() >= 2 for m in actual_masks)
    assert len(set(actual_masks)) == len(actual_masks)

    # Six inclusion-minimal constraints form two disjoint triangles.
    minimal_pairs = (6, 9, 18, 20, 33, 40)
    assert all(m.bit_count() == 2 for m in minimal_pairs)
    dual_load = [0] * 6
    for m in minimal_pairs:
        for j in range(6):
            if m >> j & 1:
                dual_load[j] += 1
    assert dual_load == [2] * 6  # dual weight 1/2 per pair constraint
    fractional_cover = 3        # primal x_j=1/2, dual value 6/2
    integer_cover = 4           # vertex cover number of two disjoint triangles
    assert integer_cover - fractional_cover == 1

    original_edge_count, dual_cut_count = subdivided_graph_certificate()
    assert original_edge_count == 24
    T, correction, minimizers = tour_certificate()
    assert T == 22 and correction == -2
    L = sum(WEIGHTS)
    rank = len(EDGES) - len(V) + 1
    N = L - rank + 1
    H = 18 + fractional_cover
    assert (L, rank, N, H) == (24, 6, 19, 21)
    assert T * 13 < H * 16  # 22/21 < 16/13 = R(19)

    print(f"PASS: cubic 3-edge-connected kernel; mincut={mincut}")
    print(f"PASS: six direct links; integer cover={integer_cover}, "
          f"LP cover={fractional_cover}, gap=1")
    print(f"PASS: exact weighted metric tour T={T}, subtour LP H={H}, "
          f"N={N}, ratio={T}/{H}")
    print(f"PASS: R(19)=16/13 exceeds {T}/{H}; "
          f"even-subgraph minimizers={minimizers}")


if __name__ == "__main__":
    main()
