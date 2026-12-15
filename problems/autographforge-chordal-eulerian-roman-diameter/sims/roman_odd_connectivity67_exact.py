#!/usr/bin/env python3
"""Small exact regressions for the odd-k, even-Roman extremal construction."""
from collections import deque
from itertools import combinations


def add_edge(adj, u, v):
    assert u != v
    adj[u].add(v)
    adj[v].add(u)


def add_clique(adj, layer):
    for i, u in enumerate(layer):
        for v in layer[i + 1:]:
            add_edge(adj, u, v)


def add_complete_join(adj, left, right):
    for u in left:
        for v in right:
            add_edge(adj, u, v)


def add_cycle(adj, left, right, m):
    """A C_(2m) bipartite cycle on the first m vertices of each side."""
    assert len(left) >= m and len(right) >= m and m >= 2
    for i in range(m):
        add_edge(adj, left[i], right[i])
        add_edge(adj, left[i], right[(i + 1) % m])


def add_fan(adj, outer, inner):
    """|outer|=k, |inner|=k-1; inner[0] has degree two, others one."""
    k = len(outer)
    assert len(inner) == k - 1 and k >= 3
    for i in range(k - 1):
        add_edge(adj, outer[i], inner[i])
    add_edge(adj, outer[k - 1], inner[0])


def make_graph(k, t):
    assert k >= 3 and k % 2 == 1 and t >= 1
    if t == 1:
        sizes = [2, k, 2]
    else:
        sizes = [1, k + 1, k + 1] + [k] * (3 * (t - 2)) + [k + 1, k, 2]

    layers = []
    offset = 0
    for size in sizes:
        layers.append(list(range(offset, offset + size)))
        offset += size
    adj = [set() for _ in range(offset)]
    for layer in layers:
        add_clique(adj, layer)

    if t == 1:
        add_complete_join(adj, layers[0], layers[1])
        add_complete_join(adj, layers[1], layers[2])
        centers = [layers[1][0]]
    else:
        l0, l1, l2 = layers[:3]
        center0 = l1[0]
        add_complete_join(adj, l0, l1)
        add_complete_join(adj, [center0], l2)
        add_cycle(adj, l1[1:], l2[:k], k)
        centers = [center0]

        middle = []
        for j in range(t - 2):
            a, b, c = layers[3 + 3*j:6 + 3*j]
            center = b[0]
            bp = b[1:]
            add_complete_join(adj, [center], a)
            add_complete_join(adj, [center], c)
            add_fan(adj, a, bp)
            add_fan(adj, c, bp)
            centers.append(center)
            middle.append((a, b, c))

        last_a, last_b, last_z = layers[-3:]
        last_center = last_b[0]
        last_bp = last_b[1:]
        add_complete_join(adj, [last_center], last_a)
        add_complete_join(adj, [last_center], last_z)
        add_cycle(adj, last_a[:k-1], last_bp, k - 1)
        add_complete_join(adj, last_bp, last_z)
        centers.append(last_center)

        if t == 2:
            add_cycle(adj, l2[:k], last_a[:k], k)
        else:
            add_cycle(adj, l2[:k], middle[0][0], k)
            for j in range(len(middle) - 1):
                add_cycle(adj, middle[j][2], middle[j + 1][0], k)
            add_cycle(adj, middle[-1][2], last_a[:k], k)

    return sizes, layers, adj, centers


def components_after_deletion(adj, deleted):
    remaining = set(range(len(adj))) - set(deleted)
    if not remaining:
        return 0
    unseen = set(remaining)
    count = 0
    while unseen:
        count += 1
        todo = [unseen.pop()]
        while todo:
            v = todo.pop()
            reached = adj[v] & unseen
            unseen.difference_update(reached)
            todo.extend(reached)
    return count


def distances(adj, source):
    d = {source: 0}
    q = deque([source])
    while q:
        v = q.popleft()
        for w in adj[v] - d.keys():
            d[w] = d[v] + 1
            q.append(w)
    assert len(d) == len(adj)
    return d


def roman_number_exact(adj):
    n = len(adj)
    closed = [sum(1 << j for j in (a | {i})) for i, a in enumerate(adj)]
    best = n
    for twos in range(1 << n):
        cost = 2 * twos.bit_count()
        if cost >= best:
            continue
        covered = 0
        for i, neighborhood in enumerate(closed):
            if (twos >> i) & 1:
                covered |= neighborhood
        best = min(best, cost + n - covered.bit_count())
    return best


def check(t, k):
    sizes, layers, adj, centers = make_graph(k, t)
    n = len(adj)
    expected = k + 4 if t == 1 else 3 * k * t - 2 * k + 6
    assert n == expected
    assert len(centers) == t
    assert all(len(a) % 2 == 0 for a in adj)

    # Every center's closed neighborhood is exactly its three-layer block.
    if t == 1:
        blocks = [layers]
    else:
        blocks = [layers[:3]]
        blocks += [layers[3 + 3*j:6 + 3*j] for j in range(t - 2)]
        blocks += [layers[-3:]]
    for center, block in zip(centers, blocks):
        target = set(v for layer in block for v in layer)
        closed = adj[center] | {center}
        assert closed == target

    # Height from the first endpoint is exactly the layer index.
    h = distances(adj, layers[0][0])
    for i, layer in enumerate(layers):
        assert all(h[v] == i for v in layer)
    assert max(max(distances(adj, v).values()) for v in range(n)) == 3 * t - 1

    # The t center vertices give a Roman function of weight 2t.
    center_set = set(centers)
    for v in range(n):
        if v not in center_set:
            assert any(c in adj[v] for c in centers)

    # The separator certificate: an interior k-layer separates the endpoints.
    if t == 1:
        separator = set(layers[1])
    else:
        separator = set(layers[-2])
    assert len(separator) == k
    assert components_after_deletion(adj, separator) >= 2

    # Exhaustive vertex-connectivity checks on manageable witnesses.
    exhaustive_connectivity = n <= 27
    if exhaustive_connectivity:
        for size in range(k):
            for deleted in combinations(range(n), size):
                assert components_after_deletion(adj, deleted) <= 1

    # Exact Roman enumeration for the smallest cases; larger cases use the
    # diameter lower bound together with the explicit weight-2t witness.
    exhaustive_roman = n <= 18
    if exhaustive_roman:
        assert roman_number_exact(adj) == 2 * t

    return {"k": k, "t": t, "order": n, "diameter": 3*t - 1,
            "roman_number": 2*t, "all_degrees_even": True,
            "connectivity": k,
            "exhaustive_connectivity": exhaustive_connectivity,
            "exhaustive_roman": exhaustive_roman}


if __name__ == "__main__":
    rows = [check(t, k) for k in (3, 5, 7) for t in range(1, 5)]
    for row in rows:
        print(row)
    print("PASS:", len(rows), "parameter pairs;",
          sum(r["exhaustive_connectivity"] for r in rows),
          "exhaustive connectivity cases;",
          sum(r["exhaustive_roman"] for r in rows),
          "exact Roman-number cases")
