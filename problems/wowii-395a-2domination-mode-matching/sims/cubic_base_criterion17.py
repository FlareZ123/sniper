#!/usr/bin/env python3
"""Exact finite regression for Agent 17's corrected cubic-base criterion.

Uses only the Python standard library. It checks the false original
hypothesis on a 10-vertex cubic graph, the resulting 13-vertex non-obstruction,
and the corrected hypothesis on K_{3,3}.
"""
from itertools import combinations


def adjacency(n, edges):
    out = [0] * n
    seen = set()
    for a, b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        edge = tuple(sorted((a, b)))
        assert edge not in seen
        seen.add(edge)
        out[a] |= 1 << b
        out[b] |= 1 << a
    return tuple(out)


def dissociation_sets(adj):
    n = len(adj)
    best, witnesses = -1, []
    for mask in range(1 << n):
        size = mask.bit_count()
        if size < best:
            continue
        todo, ok = mask, True
        while todo:
            bit = todo & -todo
            v = bit.bit_length() - 1
            if (adj[v] & mask).bit_count() > 1:
                ok = False
                break
            todo ^= bit
        if ok:
            if size > best:
                best, witnesses = size, []
            witnesses.append(mask)
    return best, witnesses


def root_domination_minimum(adj, root, root_requirement=0):
    n = len(adj)
    for size in range(n + 1):
        for chosen in combinations(range(n), size):
            mask = sum(1 << v for v in chosen)
            if all(v == root or (mask >> v) & 1 or (adj[v] & mask).bit_count() >= 2
                   for v in range(n)) and (
                (mask >> root) & 1 or (adj[root] & mask).bit_count() >= root_requirement
            ):
                return size, mask
    raise AssertionError("the full vertex set is always feasible")


def matching_number(adj, vertices=None):
    n = len(adj)
    allowed = (1 << n) - 1 if vertices is None else sum(1 << v for v in vertices)
    memo = {0: 0}

    def solve(mask):
        if mask in memo:
            return memo[mask]
        bit = mask & -mask
        v = bit.bit_length() - 1
        rest = mask ^ bit
        best = solve(rest)
        partners = adj[v] & rest
        while partners:
            pbit = partners & -partners
            partners ^= pbit
            best = max(best, 1 + solve(rest ^ pbit))
        memo[mask] = best
        return best

    return solve(allowed)


def rooted_neighborhood_graph(adj, root):
    degree_two = {v for v, nbrs in enumerate(adj) if nbrs.bit_count() == 2}
    neighborhood = 0
    for v in degree_two - {root}:
        neighborhood |= adj[v]
    vertices = {v for v in range(len(adj)) if (neighborhood >> v) & 1}
    edges = [(v, w) for v in vertices for w in vertices
             if v < w and (adj[v] >> w) & 1]
    if vertices:
        ordered = sorted(vertices)
        index = {v: i for i, v in enumerate(ordered)}
        b_adj = adjacency(len(ordered), [(index[a], index[b]) for a, b in edges])
    else:
        b_adj = tuple()
    return degree_two, vertices, edges, b_adj


def graph_connected(adj):
    if not adj:
        return True
    seen, frontier = 1, [0]
    while frontier:
        v = frontier.pop()
        todo = adj[v] & ~seen
        while todo:
            bit = todo & -todo
            todo ^= bit
            seen |= bit
            frontier.append(bit.bit_length() - 1)
    return seen == (1 << len(adj)) - 1


def q_from_edge(n, edges, a, b):
    q_edges = [e for e in edges if set(e) != {a, b}]
    u, r, v = n, n + 1, n + 2
    q_edges.extend(((a, u), (u, r), (r, v), (v, b)))
    return adjacency(n + 3, q_edges), (u, r, v)


def main():
    h_edges = [
        (0, 2), (0, 4), (0, 6), (1, 5), (1, 6), (1, 8),
        (2, 5), (2, 7), (3, 6), (3, 8), (3, 9), (4, 7),
        (4, 8), (5, 9), (7, 9),
    ]
    a, b = 5, 9
    h = adjacency(10, h_edges)
    assert graph_connected(h) and all(x.bit_count() == 3 for x in h)
    perfect_matching = ((0, 4), (1, 8), (2, 7), (3, 6), (5, 9))
    assert len({v for edge in perfect_matching for v in edge}) == 10
    assert all((h[x] >> y) & 1 for x, y in perfect_matching)
    assert matching_number(h) == 5
    alpha_h, max_h = dissociation_sets(h)
    assert alpha_h == 5 and len(max_h) == 18
    assert all(((mask >> a) & 1) or ((mask >> b) & 1) for mask in max_h)

    f_edges = [e for e in h_edges if set(e) != {a, b}]
    f = adjacency(10, f_edges)
    alpha_f, _ = dissociation_sets(f)
    assert alpha_f == 6
    bad_t = sum(1 << v for v in (2, 4, 5, 6, 8, 9))
    assert bad_t.bit_count() == 6
    assert all((f[v] & bad_t).bit_count() <= 1 for v in (2, 4, 5, 6, 8, 9))
    assert (h[5] & bad_t).bit_count() == 2

    q_bad, (u, r, v) = q_from_edge(10, h_edges, a, b)
    d0, witness = root_domination_minimum(q_bad, r, 0)
    d1, _ = root_domination_minimum(q_bad, r, 1)
    d2, _ = root_domination_minimum(q_bad, r, 2)
    assert (d0, d1, d2) == (6, 6, 6)
    assert witness == sum(1 << x for x in (0, 1, 3, 7, 10, 12))
    degree_two, b_vertices, b_edges, b_adj = rooted_neighborhood_graph(q_bad, r)
    assert degree_two == {10, 11, 12}
    assert b_vertices == {5, 9, 11} and not b_edges
    assert matching_number(q_bad) == 6
    q_matching = ((0, 4), (1, 8), (2, 7), (3, 6), (5, 10), (9, 12))
    assert len({x for edge in q_matching for x in edge}) == 12
    assert all((q_bad[x] >> y) & 1 for x, y in q_matching)
    assert matching_number(b_adj) == 0
    assert d0 == matching_number(q_bad) + matching_number(b_adj)

    k33_edges = [(i, j) for i in range(3) for j in range(3, 6)]
    aa, bb = 0, 3
    k33_minus_edge = adjacency(6, [e for e in k33_edges if set(e) != {aa, bb}])
    alpha_f_k33, max_f_k33 = dissociation_sets(k33_minus_edge)
    assert alpha_f_k33 == 3 and len(max_f_k33) == 6
    assert all(((mask >> aa) & 1) or ((mask >> bb) & 1) for mask in max_f_k33)
    q_good, (_, r2, _) = q_from_edge(6, k33_edges, aa, bb)
    d_good, _ = root_domination_minimum(q_good, r2, 0)
    _, b_vertices_good, b_edges_good, b_adj_good = rooted_neighborhood_graph(q_good, r2)
    assert (d_good, matching_number(q_good), matching_number(b_adj_good)) == (5, 4, 0)
    assert b_vertices_good == {0, 3, 7} and not b_edges_good

    print("PASS old hypothesis: alpha_1(H)=5 and all 18 maxima meet {5,9}.")
    print("PASS counterexample: alpha_1(H-{5,9})=6; Q has d_r^0=d_r^1=d_r^2=6, mu(Q)=6, mu(B_r)=0.")
    print("PASS corrected hypothesis on K3,3-{0,3}: alpha_1=3, all six maxima meet {0,3}.")
    print("PASS corrected core: d_r^0=5, mu(Q)=4, mu(B_r)=0; defect=1.")


if __name__ == "__main__":
    main()
