"""Exact diagnostics for WOWII 348. Python 3, networkx >= 3.0.
Usage: python sharp_total_domination.py [maximum_nonisomorphic_order]
"""
import sys
import networkx as nx


def total_domination(g):
    root = next(iter(g))
    parent = {root: None}
    order = [root]
    for v in order:
        for w in g[v]:
            if w != parent[v]:
                assert w not in parent
                parent[w] = v
                order.append(w)
    assert len(order) == len(g)
    inf = len(g) + 1
    dp = {}
    for v in reversed(order):
        children = [w for w in g[v] if parent[w] == v]
        for s in (0, 1):
            # a,b: min child cost with zero / >=1 chosen children
            a, b = 0, inf
            for w in children:
                x, y = dp[w, 0, s], dp[w, 1, s]
                a, b = a + x, min(b + min(x, y), a + y)
            dp[v, s, 0] = min(inf, s + b)
            dp[v, s, 1] = min(inf, s + min(a, b))
    return min(dp[root, 0, 0], dp[root, 1, 0])


def brute(g):
    vs = list(g)
    adj = [sum(1 << vs.index(w) for w in g[v]) for v in vs]
    best = len(vs)
    for mask in range(1, 1 << len(vs)):
        if mask.bit_count() < best and all(mask & a for a in adj):
            best = mask.bit_count()
    return best


def boundary(g):
    return {v for v in g if g.degree(v) != 2 and any(g.degree(w) == 2 for w in g[v])}


def envelope(s):
    return s + 2 * (s // 2 - 1) // 3


def extremal(s):
    assert s >= 2
    c, odd = divmod(s, 2)
    g = nx.Graph()
    chosen = set()
    hubs = []
    def vertex():
        v = len(g)
        g.add_node(v)
        return v
    def leaf(v):
        g.add_edge(v, vertex())
    for i in range(c):
        b = vertex(); hubs.append(b); chosen.add(b)
        for _ in range(1 + (odd if i == 0 else 0)):
            a = vertex(); chosen.add(a); g.add_edge(a, b); leaf(a)
        leaf(b); leaf(b)
    base, j = hubs[0], 1
    for _ in range((c - 1) // 3):
        b1,b2,b3 = hubs[j:j+3]; j += 3
        x,y,z,w = (vertex() for _ in range(4))
        g.add_edges_from([(base,x),(x,z),(z,b1),(x,y),(y,b2),(y,w),(w,b3)])
    if c-j == 1:
        z = vertex(); g.add_edges_from([(base,z),(z,hubs[j])]); j += 1
    elif c-j == 2:
        x,z = vertex(),vertex()
        g.add_edges_from([(base,x),(x,hubs[j]),(x,z),(z,hubs[j+1])]); j += 2
    assert j == c and nx.is_tree(g)
    assert len(chosen) == s and all(set(g[v]) & chosen for v in g)
    assert all(any(g.degree(w) == 1 for w in g[v]) for v in chosen)
    assert len(boundary(g)) == envelope(s)
    return g


def main():
    limit = int(sys.argv[1]) if len(sys.argv)>1 else 16
    count = brute_count = 0
    for n in range(3, limit+1):
        num = 0
        for g in nx.nonisomorphic_trees(n):
            s = total_domination(g)
            assert len(boundary(g)) <= envelope(s), (n,g.edges(),s)
            if n <= 9:
                assert s == brute(g)
                brute_count += 1
            num += 1
        count += num
        print(f'n={n}: {num} trees PASS',flush=True)
    for s in range(2,201):
        g = extremal(s)
        assert total_domination(g) == s
    print(f'{count} nonisomorphic trees, {brute_count} DP/brute comparisons, 199 sharp constructions PASS')


if __name__ == '__main__':
    main()
