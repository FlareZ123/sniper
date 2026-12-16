"""Reproduce Agent12's exact quasi-tree packing criterion on the graph atlas.

Requires NetworkX; brute force gamma only for independent small-instance tests.
The greedy counter itself uses rooted incidence forests and linear postorder.
"""
from itertools import combinations
import networkx as nx


def p(T, rows):
    rows = set(rows)
    H = nx.Graph()
    H.add_nodes_from(rows)
    for y in rows:
        H.add_edges_from((y, z) for z in T[y])
    marked = set()
    count = 0
    for C in nx.connected_components(H):
        root = next(v for v in C if v not in rows)
        order = list(nx.dfs_preorder_nodes(H, root))
        parent = nx.dfs_predecessors(H, root)
        for y in reversed(order):
            if y not in rows or y in marked:
                continue
            z = parent[y]
            count += 1
            marked.update(H[z])
    assert marked == rows
    return count


def annih(G):
    budget = G.number_of_edges()
    for i, d in enumerate(sorted(dict(G.degree()).values())):
        budget -= d
        if budget < 0:
            return i
    return len(G)


def gamma(G):
    ns = [set(G[v]) for v in G]
    for k in range(1, len(G) + 1):
        if any(all(set(D) & n for n in ns) for D in combinations(G, k)):
            return k
    raise AssertionError("no total dominating set")


def check():
    cases = nonbip = roots = eq = 0
    for G in nx.graph_atlas_g():
        if len(G) < 3 or not nx.is_connected(G) or nx.is_tree(G):
            continue
        good = []
        for x in G:
            T = G.copy()
            T.remove_node(x)
            if nx.is_tree(T):
                good.append(x)
        if not good:
            continue
        cases += 1
        a = annih(G)
        g = gamma(G)
        eq += g == a + 1
        if not nx.is_bipartite(G):
            nonbip += 1
            assert (g == a + 1) == all(d == 2 for _, d in G.degree())
            continue
        for x in good:
            roots += 1
            T = G.copy()
            T.remove_node(x)
            S = set(G[x])
            colors = nx.bipartite.color(T)
            b = colors[next(iter(S))]
            B = {v for v in T if colors[v] == b}
            A = set(T) - B
            assert S <= B
            r, s = p(T, A), p(T, B)
            alpha = s - p(T, B - S)
            beta = max(r - p(T, A - set(T[y])) for y in S)
            delta, eps = a - annih(T), r + s - annih(T)
            assert 0 <= beta <= 1 and delta >= 0 and eps <= 1
            assert g == r + s + 1 - beta - max(0, alpha - 1)
            assert (g == a + 1) == (eps == delta + beta + max(0, alpha - 1))
    out = dict(quasi_trees=cases, nonbipartite=nonbip,
               bipartite_apex_choices=roots, equality_graphs=eq)
    assert out == dict(quasi_trees=197, nonbipartite=162,
                       bipartite_apex_choices=78, equality_graphs=4)
    print(out)


if __name__ == "__main__":
    check()
