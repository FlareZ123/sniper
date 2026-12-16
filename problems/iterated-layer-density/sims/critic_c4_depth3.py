"""Diagnostics for the analytic C4-free depth-three theorem (no proof premise)."""
from itertools import product, combinations
from math import isqrt
import networkx as nx


def star_forest(g):
    return all(all(g.degree(u) == 1 or g.degree(v) == 1 for u, v in g.subgraph(c).edges())
               for c in nx.connected_components(g))


def depth_at_most_three(g):
    if len(g) == 0:
        return True
    if not nx.is_connected(g):
        return all(depth_at_most_three(g.subgraph(c)) for c in nx.connected_components(g))
    if len(g) <= 3:
        return True
    if any(star_forest(g.subgraph(set(g) - {v})) for v in g):
        return True
    root = next(iter(g))
    tree = list(nx.bfs_edges(g, root))
    for steps in product((-1, 0, 1), repeat=len(tree)):
        labels = {root: 0}
        for (u, v), step in zip(tree, steps):
            labels[v] = labels[u] + step
        lo, hi = min(labels.values()), max(labels.values())
        if hi - lo < 2 or any(abs(labels[u] - labels[v]) > 1 for u, v in g.edges()):
            continue
        if all(star_forest(g.subgraph([v for v in g if i <= labels[v] <= i+1]))
               for i in range(lo, hi)):
            return True
    return False


def c4free(g):
    seen = set()
    for v in g:
        for u, w in combinations(sorted(g[v]), 2):
            pair = (u, w)
            if pair in seen:
                return False
            seen.add(pair)
    return True


def ceil_two_sqrt(a):
    t = isqrt(4*a)
    return t + (t*t < 4*a)


def cap_graph(n):
    t = ceil_two_sqrt(n-1)
    a, b = t//2-1, (t+1)//2-1
    m = n-t
    assert 1 <= m <= a*b
    # Layers: p, A, B (one vertex per selected pair), C, q.
    p, q = 0, 1
    A, C = list(range(2, 2+a)), list(range(2+a, 2+a+b))
    B = list(range(2+a+b, n))
    g = nx.Graph()
    g.add_nodes_from(range(n))
    g.add_edges_from((p, u) for u in A)
    g.add_edges_from((q, v) for v in C)
    for w, (u, v) in zip(B, product(A, C)):
        g.add_edges_from([(u, w), (w, v)])
    layers = [[p], A, B, C, [q]]
    return g, layers


def main():
    checked = 0
    for g in nx.graph_atlas_g():
        n = len(g)
        if n == 0 or not c4free(g) or not depth_at_most_three(g):
            continue
        delta = 2*n-g.number_of_edges()
        assert delta >= 2 and n <= delta*delta//4+1
        checked += 1
    for n in range(9, 501):
        g, layers = cap_graph(n)
        assert len(g) == n and nx.is_connected(g) and nx.is_bipartite(g) and c4free(g)
        assert all(star_forest(g.subgraph(layers[i]+layers[i+1])) for i in range(4))
        assert g.number_of_edges() == 2*n-ceil_two_sqrt(n-1)-2 > n
    for delta in range(16, 10001):
        target = (delta-2)**2//4+1
        assert delta+(delta-5)**2//4+2 < target
        assert 3*delta+1 < target
        assert 2*delta-3 < target
        if delta >= 24:
            assert 17*delta < 4*target
    print(f'PASS {checked} nonempty C4-free depth<=3 atlas graphs; 492 exact-order cap witnesses; 9985 arithmetic threshold cases')


if __name__ == '__main__':
    main()
