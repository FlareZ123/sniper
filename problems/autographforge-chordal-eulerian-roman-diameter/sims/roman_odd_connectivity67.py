#!/usr/bin/env python3
"""Exact finite regression for odd-k, even-Roman-number witnesses.

The arbitrary-parameter construction and lower bound are analytic in the
companion note. This independently checks graph invariants, the RDF, and
exact small-instance Roman optima/connectivity.
"""
from collections import deque
from itertools import combinations


def build(sizes):
    level = [i for i, size in enumerate(sizes) for _ in range(size)]
    adj = [set(j for j, b in enumerate(level)
               if i != j and abs(a - b) <= 1)
           for i, a in enumerate(level)]
    return level, adj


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
    assert t >= 1 and k >= 3 and k % 2 == 1
    sizes = [2] + ([k, k + 1, k + 1] * (t - 1)) + [k, 2]
    assert len(sizes) == 3 * t
    assert sum(sizes) == 3 * k * t + 2 * t - 2 * k + 2
    degrees_by_layer = [((sizes[i-1] if i else 0) + sizes[i]
                         + (sizes[i+1] if i+1 < len(sizes) else 0) - 1)
                        for i in range(len(sizes))]
    assert all(d % 2 == 0 for d in degrees_by_layer)

    level, adj = build(sizes)
    n = len(level)
    assert all(v not in adj[v] for v in range(n))
    assert all(len(a) % 2 == 0 for a in adj)

    # The layer order is a perfect-elimination order: later neighbors of a
    # vertex lie in its own or the next clique layer.
    for v in range(n):
        later = sorted(w for w in adj[v] if w > v)
        for x, y in combinations(later, 2):
            assert y in adj[x]

    # Height is 1-Lipschitz along every edge, and successive layers are joined.
    assert max(max(distances(adj, v).values()) for v in range(n)) == 3 * t - 1

    # One 2 in the middle layer of each triple; no 1-labels are needed.
    twos = [sum(sizes[:1 + 3 * j]) + (k // 2) for j in range(t)]
    labels = [0] * n
    for v in twos:
        labels[v] = 2
    assert sum(labels) == 2 * t
    for v, label in enumerate(labels):
        if label == 0:
            assert any(labels[w] == 2 for w in adj[v])

    # Removing fewer than k vertices leaves every interior layer nonempty;
    # all adjacent layers are completely joined. Verify exhaustively on small
    # witnesses, and retain the structural certificate on larger ones.
    interior = []
    offset = 1
    for layer_size in sizes[1:-1]:
        interior.append(set(range(offset, offset + layer_size)))
        offset += layer_size
    assert all(len(layer) >= k for layer in interior)
    if n <= 18:
        for size in range(k):
            for deleted in combinations(range(n), size):
                assert components_after_deletion(adj, deleted) <= 1

    # The geodesic bound d+1 <= gamma_R + floor(gamma_R/2) proves
    # gamma_R >= 2t; exact enumeration independently checks small cases.
    if n <= 18:
        assert roman_number_exact(adj) == 2 * t
    expected = 3 * k * t + 2 * t - 2 * k + 2
    assert n == expected
    return {"t": t, "k": k, "order": n, "diameter": 3 * t - 1,
            "roman_upper_witness": 2 * t,
            "degree_parity": "all even", "connectivity_lower_certificate": k,
            "small_exact_checks": n <= 18}


if __name__ == "__main__":
    rows = [check(t, k) for k in (3, 5, 7) for t in range(1, 5)]
    for row in rows:
        print(row)
    print(f"PASS: {len(rows)} parameter pairs; exact Roman/connectivity enumeration on "
          f"{sum(r['small_exact_checks'] for r in rows)} small witnesses")
