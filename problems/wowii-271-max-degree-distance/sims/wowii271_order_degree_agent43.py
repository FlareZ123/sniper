"""Independent exact diagnostic for Agent43's WOWII 271 review.

No author code or data is imported.  The analytic proof is the theorem;
this exhaustive finite check is supporting evidence only.
"""

from collections import Counter, deque
from itertools import combinations
import json


def connected(adj):
    seen = 1
    frontier = 1
    while frontier:
        neighbors = 0
        while frontier:
            bit = frontier & -frontier
            frontier -= bit
            neighbors |= adj[bit.bit_length() - 1]
        frontier = neighbors & ~seen
        seen |= frontier
    return seen == (1 << len(adj)) - 1


def distances(adj, root):
    dist = [-1] * len(adj)
    dist[root] = 0
    queue = deque([root])
    while queue:
        u = queue.popleft()
        neighbors = adj[u]
        while neighbors:
            bit = neighbors & -neighbors
            neighbors -= bit
            v = bit.bit_length() - 1
            if dist[v] < 0:
                dist[v] = dist[u] + 1
                queue.append(v)
    return dist


def tds_number(adj):
    """Independent subset enumeration, without a tree or structural formula."""
    full = (1 << len(adj)) - 1
    for size in range(2, len(adj) + 1):
        for selected in combinations(range(len(adj)), size):
            covered = 0
            for v in selected:
                covered |= adj[v]
            if covered == full:
                return size
    raise AssertionError("connected graph had no total dominating set")


def extremum(s):
    return 2 if s == 2 else s + 2 * (s // 2) - 1


def degree_extremum(s, delta):
    if delta == 1:
        assert s == 2
        return 1
    if s == 2:
        return 2
    if delta == 2:
        return extremum(s) - 2
    if s == 3 and delta == 3:
        return 3
    return extremum(s)


def minimum_attaining_order(s, delta):
    if delta == 1:
        return 2
    if s == 2:
        return delta + 2
    if delta == 2:
        return 2 * s - (s % 2)
    if s == 3 and delta == 3:
        return 8
    return extremum(s) + 2 * delta - 1


def graph_parameters(adj):
    degree = [x.bit_count() for x in adj]
    maximum = max(degree)
    high = [v for v in range(len(adj)) if degree[v] == maximum]
    rows = {u: distances(adj, u) for u in high}
    d_high = max(rows[u][v] for u in high for v in high)
    return maximum, d_high


def edge(adj, a, b):
    assert a != b
    adj[a] |= 1 << b
    adj[b] |= 1 << a


def equality_graph(s, long_block=0, sparse=False, prescribed_degree=None):
    if s == 2:
        adj = [0] * 4
        for a, b in [(0, 1), (1, 2), (2, 3), (3, 0)]:
            edge(adj, a, b)
        return adj, [0, 1], None
    blocks = s // 2
    lengths = [2 + (s % 2 == 1 and j == long_block) for j in range(blocks)]
    chosen = []
    cursor = 1
    for j, length in enumerate(lengths):
        chosen.extend(range(cursor, cursor + length))
        cursor += length
        if j != blocks - 1:
            cursor += 2
    last = cursor
    path_size = last + 1
    delta = prescribed_degree if prescribed_degree is not None else (3 if sparse else 4)
    extras = delta - 1
    assert delta >= (4 if s == 3 else 3)
    adj = [0] * (path_size + 2 * extras)
    for v in range(last):
        edge(adj, v, v + 1)
    coordinates = list(range(path_size)) + [1] * extras + [last - 1] * extras
    for i in range(extras):
        near = i < extras - 1
        edge(adj, 0, path_size + i)
        edge(adj, 1 if near else 2, path_size + i)
        edge(adj, last, path_size + extras + i)
        edge(adj, last - 1 if near else last - 2, path_size + extras + i)
    return adj, chosen, coordinates


def subcubic_three():
    # D={a,b,c} is the path 0--1--2.  Vertex v=3 is distance three from a=0.
    # Two leaves at a force deg(a)=3.  Two triangle wings at v are dominated
    # through c and b respectively.  All degrees are at most three.
    adj = [0] * 8
    for a, b in [(0, 1), (1, 2), (2, 3), (0, 4), (0, 5),
                 (3, 6), (2, 6), (3, 7), (1, 7)]:
        edge(adj, a, b)
    return adj


def main():
    census = {}
    profiles = Counter()
    for n in range(2, 7):
        pairs = list(combinations(range(n), 2))
        count = 0
        for code in range(1 << len(pairs)):
            adj = [0] * n
            for bit, (a, b) in enumerate(pairs):
                if code >> bit & 1:
                    edge(adj, a, b)
            if not connected(adj):
                continue
            s = tds_number(adj)
            delta, d_high = graph_parameters(adj)
            assert d_high <= extremum(s), (n, code, s, delta, d_high)
            assert d_high <= degree_extremum(s, delta)
            if d_high == degree_extremum(s, delta):
                assert n >= minimum_attaining_order(s, delta)
            assert n <= s * delta - (s % 2)
            assert 2 * d_high <= s * s
            diameter = max(max(distances(adj, v)) for v in range(n))
            assert diameter <= s + 2 * (s // 2) - 1
            profiles[(n, s)] += 1
            count += 1
        census[n] = count

    exact_tds = []
    parameter_checks = 0
    for s in range(2, 101):
        positions = range(s // 2) if s % 2 else [0]
        for position in positions:
            adj, chosen, coordinates = equality_graph(s, position)
            assert connected(adj)
            cover = 0
            for v in chosen:
                cover |= adj[v]
            assert cover == (1 << len(adj)) - 1
            assert len(chosen) == s
            delta, d_high = graph_parameters(adj)
            assert d_high == extremum(s), (s, position, delta, d_high)
            if s >= 3:
                assert delta == 4
                for u, row in enumerate(adj):
                    for v in range(len(adj)):
                        if row >> v & 1:
                            assert abs(coordinates[u] - coordinates[v]) <= 1
            if s <= 7:
                actual = tds_number(adj)
                assert actual == s
                exact_tds.append([s, position, len(adj), actual])
            parameter_checks += 1
    sparse_checks = 0
    sparse_exact = []
    for s in range(4, 101):
        positions = range(s // 2) if s % 2 else [0]
        for position in positions:
            adj, chosen, coordinates = equality_graph(s, position, sparse=True)
            assert connected(adj)
            delta, d_high = graph_parameters(adj)
            assert delta == 3 and d_high == extremum(s)
            assert len(adj) == extremum(s) + 5
            cover = 0
            for v in chosen:
                cover |= adj[v]
            assert cover == (1 << len(adj)) - 1
            if s <= 7:
                assert tds_number(adj) == s
                sparse_exact.append([s, position, len(adj)])
            sparse_checks += 1
    exceptional = subcubic_three()
    assert tds_number(exceptional) == 3
    assert graph_parameters(exceptional) == (3, 3)
    degree_two_checks = 0
    for s in range(3, 101):
        for position in range(s // 2) if s % 2 else [0]:
            graph, chosen, _ = equality_graph(s, position)
            n = 2 * s - s % 2
            adj = [row & ((1 << n) - 1) for row in graph[:n]]
            assert graph_parameters(adj) == (2, degree_extremum(s, 2))
            assert n == minimum_attaining_order(s, 2)
            cover = 0
            for v in chosen:
                cover |= adj[v]
            assert cover == (1 << n) - 1
            if s <= 7:
                assert tds_number(adj) == s
            degree_two_checks += 1
    prescribed_checks = 0
    for delta in range(2, 13):
        adj = [0] * (delta + 2)
        for u in [0, 1]:
            for v in range(2, delta + 2):
                edge(adj, u, v)
        assert tds_number(adj) == 2
        assert graph_parameters(adj) == (delta, 2)
        prescribed_checks += 1
        for s in range(3, 31):
            if delta < (4 if s == 3 else 3):
                continue
            for position in range(s // 2) if s % 2 else [0]:
                adj, chosen, coordinates = equality_graph(s, position, prescribed_degree=delta)
                assert graph_parameters(adj) == (delta, extremum(s))
                assert len(adj) == extremum(s) + 2 * delta - 1
                cover = 0
                for v in chosen:
                    cover |= adj[v]
                assert cover == (1 << len(adj)) - 1
                prescribed_checks += 1
    print(json.dumps({
        "connected_labeled_graphs_by_order": census,
        "connected_total": sum(census.values()),
        "gamma_profiles": {f"n{n}_s{s}": value for (n, s), value in profiles.items()},
        "equality_construction_parameter_checks": parameter_checks,
        "independent_exhaustive_witness_tds": exact_tds,
        "new_subcubic_construction_checks": sparse_checks,
        "new_subcubic_exhaustive_tds": sparse_exact,
        "exceptional_subcubic_gamma3": {"n": 8, "gamma_t": 3, "Delta": 3, "d_M": 3},
        "new_prescribed_maximum_degree_checks": prescribed_checks,
        "new_degree_two_path_checks": degree_two_checks,
        "status": "PASS"
    }, indent=2))


if __name__ == "__main__":
    main()
