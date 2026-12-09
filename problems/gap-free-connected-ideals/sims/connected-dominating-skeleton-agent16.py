"""Finite diagnostics for the connected-dominating skeleton collapse (no proof premise)."""
import networkx as nx


def components(g, mask):
    return [sum(1 << v for v in c) for c in nx.connected_components(g.subgraph(v for v in g if mask >> v & 1))]


def check(g):
    n = len(g)
    allm = (1 << n) - 1
    masks = range(1 << n)
    comp = [components(g, m) for m in masks]
    size = [m.bit_count() for m in masks]
    maxcomp = [max((size[c] for c in cs), default=0) for cs in comp]
    neigh = [sum(1 << w for w in g[v]) for v in range(n)]
    ant = [allm ^ m ^ 0 for m in masks]
    for m in masks:
        a = allm ^ m
        for v in range(n):
            if m >> v & 1:
                a &= ~neigh[v]
        ant[m] = a
    cd = [m != 0 and len(comp[m]) == 1 and ant[m] == 0 for m in masks]
    # q0 is the first q>=2 with no two anticomplete connected q-sets.
    q0 = max(2, 1 + max((min(size[m], maxcomp[ant[m]]) for m in masks if m and len(comp[m]) == 1), default=0))
    steps = pairs = 0
    for r in range(q0 - 1, n + 1):
        faces = {m for m in masks if not cd[m] or size[m] <= r}
        want = {m for m in masks if maxcomp[m] <= r}
        for s in range(n, r, -1):
            for c in masks:
                if size[c] != s or len(comp[c]) != 1 or not ant[c]:
                    continue
                a = ant[c] & -ant[c]
                other = ant[c] ^ a
                subsets = [t for t in masks if t & ~other == 0]
                for t in sorted(subsets, key=int.bit_count, reverse=True):
                    low, high = c | t, c | t | a
                    assert low in faces and high in faces
                    assert all(f == high for f in faces if f != low and f & low == low), (n, r, s, c, t)
                    faces.remove(low)
                    faces.remove(high)
                    pairs += 1
            assert faces == {m for m in masks if maxcomp[m] < s and (not cd[m] or size[m] <= r)}
        assert faces == want
        steps += 1
    return steps, pairs


if __name__ == '__main__':
    graphs = [g for g in nx.graph_atlas_g() if len(g)]
    runs = pairs = 0
    for g in graphs:
        a, b = check(g)
        runs += a
        pairs += b
    print(f'{len(graphs)} nonempty atlas graphs; {runs} filtration levels; {pairs} elementary collapse pairs PASS')
