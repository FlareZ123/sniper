"""Independent geometry-only check for the mask-4098 local certificate.

Reconstructs the view/seat arrays used by geometry107.py. Deliberately does
not rerun the large anchor-partition/MDD search or certify its partition files.
"""
from collections import Counter
from itertools import permutations, product

MASK = 4098
PAIR_TYPES = ((0, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 2))
EXPECTED_ENDPOINT_TYPES = Counter({
    (0, 0): 1, (0, 1): 16, (0, 2): 16,
    (1, 1): 1, (1, 2): 16, (2, 2): 1,
})


def graph_components(edges):
    vertices = sorted({v for edge in edges for v in edge})
    adj = {v: set() for v in vertices}
    for a, b in edges:
        adj[a].add(b)
        adj[b].add(a)
    unseen, out = set(vertices), []
    while unseen:
        root = min(unseen)
        stack, unseen = [root], unseen - {root}
        component = []
        while stack:
            v = stack.pop()
            component.append(v)
            for w in sorted(adj[v] & unseen):
                unseen.remove(w)
                stack.append(w)
        out.append((tuple(sorted(component)),
                    sum(len(adj[v]) for v in component) // 2,
                    tuple(sorted(len(adj[v]) for v in component))))
    return sorted(out, key=lambda c: (len(c[0]), c[0]))


def pair_rows(edges, required_types):
    views = sorted({v for edge in edges for v in edge})
    index = {v: i for i, v in enumerate(views)}
    indexed_edges = [(index[a], index[b]) for a, b in edges]
    rows = []
    for colors in product(range(3), repeat=len(views)):
        edge_types = {tuple(sorted((colors[a], colors[b])))
                      for a, b in indexed_edges}
        if len(edge_types) == required_types:
            rows.append(dict(zip(views, colors)))
    return views, rows


def join(tables):
    rows = [{}]
    for table in tables:
        merged = []
        for left in rows:
            for right in table:
                if all(v not in left or left[v] == c for v, c in right.items()):
                    merged.append(left | right)
        rows = merged
    return rows


def edge_type(row, edges):
    types = {tuple(sorted((row[a], row[b]))) for a, b in edges}
    assert len(types) == 1
    return next(iter(types))


def multiplicity(p, q):
    if not (set(p) & set(q)):
        return 0
    if p == q:
        return 1 if p[0] == p[1] else 64
    if p[0] == p[1] or q[0] == q[1]:
        return 4
    return 16


def main():
    # Exact construction from geometry107.py.
    perms = list(permutations(range(5)))
    windows = [tuple(((-1,) + p + (-1,))[i:i + 3] for i in range(5))
               for p in perms]
    views = sorted({v for seat in windows for v in seat})
    view_index = {v: i for i, v in enumerate(views)}
    seat_views = [tuple(view_index[v] for v in seat) for seat in windows]
    view_seats = [[i for i, seat in enumerate(seat_views) if v in seat]
                  for v in range(100)]
    triple_views = [view_index[t] for t in permutations(range(5), 3)]
    marks = [v for i, v in enumerate(triple_views) if (MASK >> i) & 1]
    assert [i for i in range(60) if (MASK >> i) & 1] == [1, 12]
    assert [views[v] for v in marks] == [(0, 1, 3), (1, 0, 2)]

    interior_tables, endpoint_tables = [], []
    stars = []
    for mark in marks:
        seats = view_seats[mark]
        interior_edges = [tuple(v for v in seat_views[s][1:4] if v != mark)
                          for s in seats]
        endpoint_edges = [(seat_views[s][0], seat_views[s][4]) for s in seats]
        assert len(seats) == 6 and all(len(e) == 2 for e in interior_edges)

        interior_components = graph_components(interior_edges)
        endpoint_components = graph_components(endpoint_edges)
        interior_signature = sorted((len(v), e, d)
                                    for v, e, d in interior_components)
        endpoint_signature = sorted((len(v), e, d)
                                    for v, e, d in endpoint_components)
        assert interior_signature == [(4, 3, (1, 1, 2, 2))] * 2
        assert endpoint_signature == [
            (2, 1, (1, 1)), (2, 1, (1, 1)),
            (3, 2, (1, 1, 2)), (3, 2, (1, 1, 2)),
        ]

        interior_views, interior_rows = pair_rows(interior_edges, 6)
        endpoint_views, endpoint_rows = pair_rows(endpoint_edges, 1)
        assert len(interior_rows) == 24
        assert len(endpoint_rows) == 51
        profiles = {
            tuple(sorted(sum(row[v] == c for v in interior_views)
                         for c in range(3)))
            for row in interior_rows
        }
        assert profiles == {(2, 3, 3)}
        type_counts = Counter(edge_type(row, endpoint_edges)
                              for row in endpoint_rows)
        assert type_counts == EXPECTED_ENDPOINT_TYPES

        stars.append({
            "mark": views[mark], "interior_edges": interior_edges,
            "endpoint_edges": endpoint_edges,
            "interior_components": interior_components,
            "endpoint_components": endpoint_components,
            "interior_views": interior_views, "endpoint_views": endpoint_views,
            "interior_rows": interior_rows, "endpoint_rows": endpoint_rows,
        })
        interior_tables.append(interior_rows)
        endpoint_tables.append(endpoint_rows)

    joined_interior = join(interior_tables)
    joined_endpoint = join(endpoint_tables)
    assert len(joined_interior) == 24 * 24 == 576
    assert len(joined_endpoint) == 339

    shared_endpoint_views = sorted(set(stars[0]["endpoint_views"])
                                   & set(stars[1]["endpoint_views"]))
    assert len(shared_endpoint_views) == 2
    shared_component_indices = []
    for star in stars:
        component_of = {v: i for i, (vs, _, _) in
                        enumerate(star["endpoint_components"]) for v in vs}
        indices = [component_of[v] for v in shared_endpoint_views]
        assert indices[0] != indices[1]
        shared_component_indices.append(indices)

    actual_multiplicities = Counter(
        (edge_type(row, stars[0]["endpoint_edges"]),
         edge_type(row, stars[1]["endpoint_edges"]))
        for row in joined_endpoint
    )
    expected_multiplicities = {
        (p, q): multiplicity(p, q)
        for p in PAIR_TYPES for q in PAIR_TYPES if multiplicity(p, q)
    }
    assert dict(actual_multiplicities) == expected_multiplicities
    assert len(actual_multiplicities) == 24

    interior_union = set(joined_interior[0])
    endpoint_union = set(joined_endpoint[0])
    all_views = interior_union | endpoint_union | set(marks)
    assert len(interior_union) == 16
    assert len(endpoint_union) == 18
    assert len(all_views) == 36
    assert interior_union.isdisjoint(endpoint_union)
    assert not (set(marks) & (interior_union | endpoint_union))

    print({
        "mask": MASK,
        "marks": [views[v] for v in marks],
        "interior_signatures": [
            sorted((len(v), e, d) for v, e, d in s["interior_components"])
            for s in stars
        ],
        "endpoint_signatures": [
            sorted((len(v), e, d) for v, e, d in s["endpoint_components"])
            for s in stars
        ],
        "local_rows_per_mark": {"interior": 24, "endpoint": 51},
        "interior_profile": [2, 3, 3],
        "joined_rows": {"interior": len(joined_interior),
                        "endpoint": len(joined_endpoint)},
        "shared_endpoint_views": [views[v] for v in shared_endpoint_views],
        "shared_component_indices": shared_component_indices,
        "compatible_pair_types": len(actual_multiplicities),
        "endpoint_multiplicities": dict(sorted(actual_multiplicities.items())),
        "view_union_sizes": {"interior": len(interior_union),
                             "endpoint": len(endpoint_union),
                             "total_with_marks": len(all_views)},
        "status": "PASS",
    })


if __name__ == "__main__":
    main()
