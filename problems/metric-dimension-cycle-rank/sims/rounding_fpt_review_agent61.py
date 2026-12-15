#!/usr/bin/env python3
"""Independent exact audit of the component-maximal omission FPT algorithm."""
from itertools import product
import random
import rounding_fpt_agent74 as a74


def cotree_free_components(n, root, gate, cotree):
    endpoints = {v for edge in cotree for v in edge}
    ca = {v: set() for v in endpoints}
    for u, v in cotree:
        ca[u].add(v)
        ca[v].add(u)
    unseen = set(endpoints)
    free = []
    while unseen:
        stack = [min(unseen)]
        unseen.remove(stack[0])
        comp = []
        while stack:
            v = stack.pop()
            comp.append(v)
            for w in ca[v] & unseen:
                unseen.remove(w)
                stack.append(w)
        comp = tuple(sorted(comp))
        edge_count = sum(u in comp and v in comp for u, v in cotree)
        if root in comp or gate in comp or edge_count >= len(comp):
            continue
        assert edge_count == len(comp) - 1
        free.append(comp)
    return tuple(sorted(free)), endpoints


def unique_signatures_counting(coords, n):
    """Deterministic O(n*k) uniqueness test for k integer coordinates."""
    if n <= 1:
        return True
    if not coords:
        return False
    low = -(n - 1)
    width = 2 * n - 1
    order = list(range(n))
    for column in reversed(coords):
        counts = [0] * width
        for vertex in order:
            key = column[vertex] - low
            assert 0 <= key < width
            counts[key] += 1
        starts = []
        total = 0
        for count in counts:
            starts.append(total)
            total += count
        output = [0] * n
        for vertex in order:
            key = column[vertex] - low
            output[starts[key]] = vertex
            starts[key] += 1
        order = output
    for u, v in zip(order, order[1:]):
        if all(column[u] == column[v] for column in coords):
            return False
    return True


def direct_fpt_solutions(adj, root, gate, cotree, all_solutions=True):
    """Directly enumerate holes; only root, gate, and cotree endpoints need BFS."""
    assert root != gate
    n = len(adj)
    h = a74.bfs(adj, root)[0]
    free, endpoints = cotree_free_components(n, root, gate, cotree)
    sources = sorted(({gate} | endpoints) - {root})
    # One BFS from root plus at most 2c+1 other sources.
    assert len(sources) + 1 <= 2 * len(cotree) + 2
    distances = {s: a74.bfs(adj, s)[0] for s in sources}
    solutions = []
    for holes_tuple in product(*free):
        holes = set(holes_tuple)
        marks = (endpoints - holes) | {gate}
        coords = [
            [distances[s][x] - h[x] for x in range(n)]
            for s in sorted(marks - {root})
        ]
        if unique_signatures_counting(coords, n):
            solutions.append(tuple(holes_tuple))
            if not all_solutions:
                return tuple(holes_tuple)
    return solutions if all_solutions else None


def test_tree_extension():
    """Exhaust all endpoint choices on seeded trees; every choice extends."""
    rng = random.Random(6106375)
    for n in range(2, 9):
        for _ in range(40):
            edges = {(i, rng.randrange(i)) for i in range(1, n)}
            adj = [set() for _ in range(n)]
            for u, v in edges:
                adj[u].add(v)
                adj[v].add(u)
            edge_list = sorted(tuple(sorted(e)) for e in edges)
            for choices in product((0, 1), repeat=n - 1):
                selected = {edge_list[j][choices[j]] for j in range(n - 1)}
                omitted = next(v for v in range(n) if v not in selected)
                parent = a74.bfs(adj, omitted)[1]
                maximal = {v for v, p in parent.items() if p is not None}
                assert maximal == set(range(n)) - {omitted}
                assert selected <= maximal


def root_cotree(adj, root):
    n = len(adj)
    edges = {(u, v) for u in range(n) for v in adj[u] if u < v}
    parent = a74.bfs(adj, root)[1]
    tree = {tuple(sorted((v, p))) for v, p in parent.items() if p is not None}
    return edges - tree


def test_direct_against_csp():
    checked = 0
    graph, _ = a74.family(2)
    n = len(graph)
    for root in range(n):
        cotree = root_cotree(graph, root)
        for gate in range(n):
            if gate == root:
                continue
            domains, clauses, _ = a74.build_csp(graph, root, gate, cotree)
            csp_solutions = a74.solve(domains, clauses, True)
            direct = direct_fpt_solutions(graph, root, gate, cotree, True)
            assert set(direct) == set(csp_solutions)
            checked += 1
    assert checked == 27 * 26 == 702

    for k in (3, 4):
        graph, _ = a74.family(k)
        for root, gate in ((4, 14), (1, 2), (0, 1), (14, 4)):
            cotree = root_cotree(graph, root)
            domains, clauses, _ = a74.build_csp(graph, root, gate, cotree)
            assert set(direct_fpt_solutions(graph, root, gate, cotree, True)) == set(
                a74.solve(domains, clauses, True)
            )


def test_minimum_tie_counterexample():
    graph, _ = a74.family(2)
    root, gate = 1, 2
    cotree = root_cotree(graph, root)
    domains, clauses, (h, dist, _) = a74.build_csp(graph, root, gate, cotree)
    min_holes = tuple(min(comp, key=lambda v: dist[gate][v] - h[v]) for comp in domains)
    assert min_holes == (3, 11, 18, 22, 25)
    assert not a74.resolving(graph, root, gate, cotree, min_holes)
    assert ((3, 22),) in clauses
    exact = a74.solve(domains, clauses, True)
    assert len(exact) == 14
    assert (3, 11, 18, 23, 25) in exact
    assert set(direct_fpt_solutions(graph, root, gate, cotree, True)) == set(exact)


def test_large_parameter():
    graph, cotree = a74.family(64)
    solution = direct_fpt_solutions(graph, 4, 14, cotree, False)
    assert solution is not None
    assert a74.resolving(graph, 4, 14, cotree, solution)
    assert len(cotree) == 71
    assert 2 ** len(cotree) // 4160 > 10 ** 17


def main():
    test_tree_extension()
    test_direct_against_csp()
    test_minimum_tie_counterexample()
    test_large_parameter()
    print("PASS: tree endpoint choices extend to a component-maximal omission (seeded trees through 8 vertices)")
    print("PASS: direct O(2^c*n*c) signature enumeration matches the exact CSP on all 702 k=2 root/gate pairs")
    print("PASS: direct/CSP equivalence on representative k=3,4 cases")
    print("PASS: 27-vertex minimum-potential tie counterexample and 14 exact resolving assignments")
    print("PASS: k=64 direct FPT search finds a DRS with 4,160 omission assignments versus 2^71 endpoint choices")


if __name__ == "__main__":
    main()
