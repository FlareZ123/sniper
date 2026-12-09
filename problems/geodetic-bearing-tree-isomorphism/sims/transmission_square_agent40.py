"""Independent two-invariant replay for A81's nonblock descriptors.

Uses the structural core/attachment generators from metric_small81.py, but
rebuilds each graph as an adjacency list and recomputes distances by BFS.
It checks geodeticity, the horizontal-edge identity, and a closed formula for
vertex transmissions before testing injectivity of (B,Q).
"""
from collections import Counter, defaultdict
from itertools import combinations
import metric_small81 as descriptor


def add_edge(adj, u, v):
    adj[u].add(v)
    adj[v].add(u)


def build_graph(core, attachments):
    """Materialize one piece-tree descriptor as an ordinary simple graph."""
    index = {v: i for i, v in enumerate(core.vertices)}
    adj = [set() for _ in core.vertices]

    for piece_index, piece in enumerate(core.pieces):
        kind = piece.kind[0]
        if kind == "C":
            p = piece.kind[1]
            if p >= 3:
                for i in range(p):
                    add_edge(adj, index[(0, piece_index, i)],
                             index[(0, piece_index, (i + 1) % p)])
        elif kind == "K4":
            weights = piece.kind[1]
            vertices = [(-1, i, 0) for i in range(4)]
            paths = []
            for i, j in combinations(range(4), 2):
                length = 1 + weights[i] + weights[j]
                interior = [(i, j, k) for k in range(1, length)]
                vertices.extend(interior)
                paths.append([(-1, i, 0)] + interior + [(-1, j, 0)])
            local_index = {v: i for i, v in enumerate(vertices)}
            for path in paths:
                for u, v in zip(path, path[1:]):
                    add_edge(adj, index[(0, piece_index, local_index[u])],
                             index[(0, piece_index, local_index[v])])
        else:
            raise AssertionError(("unknown piece", piece.kind))

    for edge_index, (i, a, j, b, length) in enumerate(core.links):
        path = ([index[(0, i, a)]]
                + [index[(1, edge_index, k)] for k in range(1, length)]
                + [index[(0, j, b)]])
        for u, v in zip(path, path[1:]):
            add_edge(adj, u, v)

    def attach(parent, tree):
        if tree is None:
            return
        root = len(adj)
        adj.append(set())
        add_edge(adj, parent, root)
        for child in tree:
            attach(root, child)

    for slot, tree in zip(core.slots, attachments):
        attach(index[slot], tree)
    return adj


def subtree_size(tree):
    if tree is None:
        return 0
    return 1 + sum(subtree_size(child) for child in tree)


def attachment_data(tree):
    """(size, sum of depths, [(depth, path-sum-of-subtree-sizes), ...])."""
    if tree is None:
        return 0, 0, []
    nodes = []

    def visit(node, depth, ancestors):
        ancestors += subtree_size(node)
        nodes.append((depth, ancestors))
        for child in node:
            visit(child, depth + 1, ancestors)

    visit(tree, 1, 0)
    return len(nodes), sum(depth for depth, _ in nodes), nodes


def transmissions_from_core_formula(core, attachments):
    """Closed formula for transmissions in a core with rooted trees at vertices.

    For T_v attached at core vertex v, m_v=|T_v|, h_v=sum depth, and
    s_v(z)=size of the rooted subtree at z. Let H=sum_v h_v and N=|G|.
    Then tau(v)=sum_u (1+m_u)d_C(v,u)+H for core v. For x in T_v at
    depth a, tau(x)=a*N+H+sum_{u!=v}(1+m_u)d_C(v,u)-2*sum_{z on [v,x]}s_v(z).
    """
    assigned = dict(zip(core.slots, attachments))
    data = {v: attachment_data(assigned.get(v)) for v in core.vertices}
    total_vertices = len(core.vertices) + sum(x[0] for x in data.values())
    total_depth = sum(x[1] for x in data.values())
    result = []

    for v in core.vertices:
        result.append(sum((1 + data[u][0]) * core.dist[v, u]
                          for u in core.vertices) + total_depth)

    for v in core.vertices:
        outside = sum((1 + data[u][0]) * core.dist[v, u]
                      for u in core.vertices if u != v)
        for depth, path_subtree_sum in data[v][2]:
            result.append(depth * total_vertices + total_depth + outside
                          - 2 * path_subtree_sum)
    return result



def horizontal_from_core_formula(core, attachments, order):
    """Compute B by convolving core horizontal layers with attachment depths."""
    core_adj = build_graph(core, [None] * len(core.slots))
    core_edges = [(u, v) for u in range(len(core_adj))
                  for v in core_adj[u] if u < v]
    assigned = dict(zip(core.slots, attachments))
    horizontal = [0] * order
    for root_vertex in core.vertices:
        depths = [0] + [depth for depth, _ in attachment_data(assigned.get(root_vertex))[2]]
        depth_counts = Counter(depths)
        core_layers = Counter()
        for u, v in core_edges:
            du = core.dist[root_vertex, core.vertices[u]]
            dv = core.dist[root_vertex, core.vertices[v]]
            if du == dv:
                core_layers[du] += 1
        for attachment_depth, multiplicity in depth_counts.items():
            for core_depth, count in core_layers.items():
                layer = attachment_depth + core_depth
                if layer < order:
                    horizontal[layer] += multiplicity * count
    return tuple(horizontal)


def attachment_depth_profile(tree):
    if tree is None:
        return ()
    counts = Counter(depth for depth, _ in attachment_data(tree)[2])
    return tuple(counts[k] for k in range(1, max(counts) + 1))


def canonical_core_depth_key(core, attachments):
    """Canonical descriptor-level core plus attachment depth profiles."""
    profiles = tuple(attachment_depth_profile(tree) for tree in attachments)
    canonical_profiles = min(tuple(profiles[i] for i in perm)
                             for perm in core.perms)
    return tuple(piece.kind for piece in core.pieces), core.links, canonical_profiles


def graph_invariants(adj):
    """Direct BFS invariants and a geodeticity check."""
    n = len(adj)
    degrees = [len(neighbors) for neighbors in adj]
    distances = []
    transmissions = []
    layer_rows = []

    for root in range(n):
        dist = [-1] * n
        ways = [0] * n
        dist[root] = 0
        ways[root] = 1
        queue = [root]
        for v in queue:
            for w in adj[v]:
                if dist[w] == -1:
                    dist[w] = dist[v] + 1
                    ways[w] = ways[v]
                    queue.append(w)
                elif dist[w] == dist[v] + 1:
                    ways[w] += ways[v]
        assert min(dist) >= 0, "descriptor graph is disconnected"
        assert all(count == 1 for count in ways), ("not geodetic", root, ways)
        row = Counter(dist)
        layer_rows.append((degrees[root], tuple(row[k] for k in range(n))))
        distances.append(dist)
        transmissions.append(sum(dist))

    degree_histogram = tuple(Counter(degrees)[d] for d in (1, 2, 3))
    wiener = sum(transmissions) // 2
    q = sum(t * t for t in transmissions)

    edges = [(u, v) for u in range(n) for v in adj[u] if u < v]
    horizontal = [0] * n
    for dist in distances:
        for u, v in edges:
            if dist[u] == dist[v] and dist[u] > 0:
                horizontal[dist[u]] += 1

    degree_layers = [[0] * n for _ in range(3)]
    for degree, row in layer_rows:
        for k, count in enumerate(row):
            degree_layers[degree - 1][k] += count
    horizontal_from_deck = [0] * n
    for k in range(1, n):
        twice = (degree_layers[1][k] + 2 * degree_layers[2][k]
                 - (sum(row[k + 1] for row in degree_layers)
                    if k + 1 < n else 0))
        assert twice >= 0 and twice % 2 == 0
        horizontal_from_deck[k] = twice // 2
    assert horizontal == horizontal_from_deck, (horizontal, horizontal_from_deck)

    return {
        "degree_histogram": degree_histogram,
        "B": tuple(horizontal),
        "W": wiener,
        "Q": q,
        "transmissions": transmissions,
    }


def petersen_graph():
    vertices = list(combinations(range(5), 2))
    adj = [set() for _ in vertices]
    for i, a in enumerate(vertices):
        for j, b in enumerate(vertices):
            if i < j and set(a).isdisjoint(b):
                add_edge(adj, i, j)
    return adj


def main():
    total = 0
    keys = {}
    skeletons_by_B = defaultdict(set)
    summary = []
    for n in range(7, 14):
        order_items = []
        for generator in (descriptor.cores2, descriptor.cores3,
                          descriptor.tetra_cores):
            for core in generator(n):
                for attachments in core.decorations(n - len(core.vertices)):
                    graph = build_graph(core, attachments)
                    assert len(graph) == n
                    inv = graph_invariants(graph)
                    formula_transmissions = transmissions_from_core_formula(
                        core, attachments)
                    assert sorted(formula_transmissions) == sorted(inv["transmissions"])
                    formula_horizontal = horizontal_from_core_formula(core, attachments, n)
                    assert formula_horizontal == inv["B"], (formula_horizontal, inv["B"])
                    key = (inv["B"], inv["Q"])
                    desc = core.descriptor(attachments)
                    assert key not in keys, ("(B,Q) collision", keys.get(key), desc, key)
                    keys[key] = desc
                    skeletons_by_B[inv["B"]].add(canonical_core_depth_key(core, attachments))
                    order_items.append((inv["B"], inv["Q"]))
                    total += 1

        fibers = defaultdict(list)
        for horizontal, q in order_items:
            fibers[horizontal].append(q)
        repeated = [values for values in fibers.values() if len(values) > 1]
        min_gap = min((min(abs(a - b) for i, a in enumerate(values)
                           for b in values[i + 1:]) for values in repeated),
                      default=None)
        assert all(len(set(values)) == len(values) for values in repeated)
        summary.append((n, len(order_items), len(repeated),
                        max(map(len, repeated), default=1), min_gap))

    if not all(len(skeletons) == 1 for skeletons in skeletons_by_B.values()):
        raise AssertionError("B-fibre contains more than one canonical core/depth-profile skeleton")

    petersen = graph_invariants(petersen_graph())
    petersen_key = (petersen["B"], petersen["Q"])
    assert petersen_key not in keys, "Petersen collides with a descriptor"

    for n, count, fibers, max_fiber, gap in summary:
        print(f"n={n}: descriptors={count}, B-only duplicate fibers={fibers}, "
              f"max B-fiber={max_fiber}, min within-fiber Q gap={gap}")
    print(f"Petersen: Q={petersen['Q']}, B={petersen['B']}")
    print("PASS: B determines the canonical core and attachment depth profiles.")
    print(f"PASS: (B,Q) injective on {total} descriptors plus Petersen; "
          "all descriptor graphs are connected and geodetic; direct BFS "
          "agrees with the attachment transmission formula, the core-depth "
          "convolution for B, and the horizontal-edge deck identity.")


if __name__ == "__main__":
    main()
