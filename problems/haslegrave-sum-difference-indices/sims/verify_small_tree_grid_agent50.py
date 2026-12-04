#!/usr/bin/env python3
"""Independent positive-certificate and census-closure verifier.

Does not import or call minimal_tree_gap.py, and never performs a negative
embedding search. Tree isomorphism uses the tree center(s), obtained by leaf
peeling, rather than minimization over all possible roots.
"""

from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
import json
import sys


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_tree(edges):
    n = len(edges) + 1
    require(n >= 2, "certificate tree has no edge")
    adjacency = [set() for _ in range(n)]
    seen = set()
    for edge in edges:
        require(isinstance(edge, list) and len(edge) == 2, "bad edge")
        u, v = edge
        require(type(u) is int and type(v) is int, "noninteger vertex")
        require(0 <= u < n and 0 <= v < n and u != v, "invalid vertex")
        canonical_edge = (min(u, v), max(u, v))
        require(canonical_edge not in seen, "duplicate edge")
        seen.add(canonical_edge)
        adjacency[u].add(v)
        adjacency[v].add(u)
    reached, stack = {0}, [0]
    while stack:
        v = stack.pop()
        for w in adjacency[v] - reached:
            reached.add(w)
            stack.append(w)
    require(len(reached) == n, "disconnected graph")
    # Connectivity plus exactly n-1 distinct edges proves it is a tree.
    return adjacency


def centers(adjacency):
    n = len(adjacency)
    if n <= 2:
        return tuple(range(n))
    degree = list(map(len, adjacency))
    remaining = set(range(n))
    leaves = [v for v in range(n) if degree[v] == 1]
    while len(remaining) > 2:
        remaining.difference_update(leaves)
        following = []
        for v in leaves:
            for w in adjacency[v]:
                if w in remaining:
                    degree[w] -= 1
                    if degree[w] == 1:
                        following.append(w)
        leaves = following
    require(1 <= len(remaining) <= 2, "center calculation failed")
    return tuple(sorted(remaining))


def rooted_shape(adjacency, vertex, parent=-1):
    return tuple(sorted(rooted_shape(adjacency, child, vertex)
                        for child in adjacency[vertex] if child != parent))


def canonical(adjacency):
    middle = centers(adjacency)
    if len(middle) == 1:
        return ("vertex", rooted_shape(adjacency, middle[0]))
    left, right = middle
    halves = sorted((rooted_shape(adjacency, left, right),
                     rooted_shape(adjacency, right, left)))
    return ("edge", halves[0], halves[1])


def verify_embedding(adjacency, coordinates, dimension):
    n = len(adjacency)
    require(len(coordinates) == n, "wrong coordinate count")
    require(all(isinstance(p, list) and len(p) == dimension for p in coordinates),
            "wrong coordinate dimension")
    require(all(type(x) is int for p in coordinates for x in p), "noninteger coordinate")
    require(len(set(map(tuple, coordinates))) == n, "colliding lattice labels")
    for u in range(n):
        for v in adjacency[u]:
            require(sum(abs(a - b) for a, b in zip(coordinates[u], coordinates[v])) == 1,
                    "edge is not a unit lattice step")
    # Independently scalarize as a further direct certificate of integer labels.
    magnitude = max(abs(x) for p in coordinates for x in p)
    base = 2 * magnitude + 1
    require(base >= 3, "degenerate integer base")
    labels = [sum(x * base ** j for j, x in enumerate(p)) for p in coordinates]
    require(len(set(labels)) == n, "colliding scalar labels")
    differences = {abs(labels[u] - labels[v])
                   for u in range(n) for v in adjacency[u]}
    require(differences <= {base ** j for j in range(dimension)},
            "scalar difference outside claimed palette")


def verify_exception(adjacency):
    require(len(adjacency) == 12, "unexpected exception order")
    middle = centers(adjacency)
    require(len(middle) == 1, "exception has wrong center")
    root = middle[0]
    children = sorted(adjacency[root], key=lambda v: (-len(adjacency[v]), v))
    require(len(children) == 3, "exception has wrong number of branches")
    leaf_sets = [sorted(adjacency[v] - {root}) for v in children]
    require(list(map(len, leaf_sets)) == [3, 3, 2], "exception branch demands differ")
    require(all(len(adjacency[v]) == 1 for row in leaf_sets for v in row),
            "exception has deeper vertices")
    # Explicit three-dimensional positive certificate, independent of search.
    root_vectors = [[1, 0, 0], [-1, 0, 0], [0, 1, 0]]
    leaf_vectors = [[[1, 0, 1], [1, -1, 0], [2, 0, 0]],
                    [[-1, 0, 1], [-1, -1, 0], [-2, 0, 0]],
                    [[0, 1, 1], [1, 1, 0]]]
    coordinates = [None] * 12
    coordinates[root] = [0, 0, 0]
    for child, vector, leaves, vectors in zip(children, root_vectors, leaf_sets, leaf_vectors):
        coordinates[child] = vector
        for leaf, point in zip(leaves, vectors):
            coordinates[leaf] = point
    verify_embedding(adjacency, coordinates, 3)
    # Explicit four-sum certificate and maximum-degree lower bound.
    palette = [1, 3, 9, 27]
    labels = [None] * 12
    labels[root] = 0
    for i, (child, leaves) in enumerate(zip(children, leaf_sets)):
        labels[child] = palette[i]
        choices = [j for j in range(4) if j != i]
        for leaf, j in zip(leaves, choices):
            labels[leaf] = palette[j] - palette[i]
    require(len(set(labels)) == 12, "exception sum labels collide")
    sums = {labels[u] + labels[v] for u in range(12) for v in adjacency[u]}
    require(sums == set(palette), "exception does not use exactly four sums")
    require(max(map(len, adjacency)) == 4, "exception maximum degree differs")
    # The analytic selected-direction bound permits at most seven distinct
    # second endpoints for a=3, d=2; there are eight required leaves.
    require(sum(map(len, leaf_sets)) == 8 > 2 * 2 * 3 - (3 * 3 + 1) // 2,
            "exception analytic obstruction failed")


def main(path):
    raw = Path(path).read_bytes()
    data = json.loads(raw)
    require(data["max_order"] == 12, "unexpected certificate range")
    levels = defaultdict(dict)
    positive_counts, exception_counts = Counter(), Counter()
    for item in data["certificates"]:
        adjacency = read_tree(item["edges"])
        n = len(adjacency)
        require(2 <= n <= 12, "positive tree outside range")
        degree = max(map(len, adjacency))
        verify_embedding(adjacency, item["coordinates"], (degree + 1) // 2)
        code = canonical(adjacency)
        require(code not in levels[n], "duplicate isomorphism class")
        levels[n][code] = adjacency
        positive_counts[n] += 1
    for item in data["exceptions"]:
        adjacency = read_tree(item["edges"])
        verify_exception(adjacency)
        n, code = len(adjacency), canonical(adjacency)
        require(code not in levels[n], "exception duplicates a certified class")
        levels[n][code] = adjacency
        exception_counts[n] += 1
    require(sum(exception_counts.values()) == 1, "wrong number of exceptions")

    # Establish completeness inductively by closure under every leaf attachment.
    # Any tree of order n+1 has a leaf whose deletion gives an order-n tree.
    levels[1][canonical([set()])] = [set()]
    attachments = 0
    for n in range(1, 12):
        generated = set()
        for adjacency in levels[n].values():
            for attach_at in range(n):
                enlarged = [set(row) for row in adjacency] + [{attach_at}]
                enlarged[attach_at].add(n)
                generated.add(canonical(enlarged))
                attachments += 1
        require(generated == set(levels[n + 1]),
                f"leaf-attachment closure mismatch at order {n + 1}")

    result = {"status": "PASS", "certificate_sha256": sha256(raw).hexdigest(),
              "independent_canonicalizer": "leaf-peeling centers and sorted rooted tuples",
              "negative_embedding_search_used": False,
              "leaf_attachments_checked": attachments,
              "total_tree_classes": sum(len(levels[n]) for n in range(2, 13)),
              "positive_integer_labelings": sum(positive_counts.values()),
              "analytic_exceptions": sum(exception_counts.values()),
              "counts": [{"order": n, "classes": len(levels[n]),
                          "positive": positive_counts[n], "exceptions": exception_counts[n]}
                         for n in range(2, 13)]}
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    default = Path(__file__).parent.parent / "im-results" / "certificates" / "small-tree-grid-agent50.json"
    main(sys.argv[1] if len(sys.argv) > 1 else default)
