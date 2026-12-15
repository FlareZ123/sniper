"""Reproducible checks of the explicit constructions; the all-order proof is analytic."""
from itertools import combinations
from collections import deque
from math import isqrt
import networkx as nx


def pclose(g, seeds):
    seen = set(seeds)
    for v in seeds:
        seen.update(g[v])
    missing = {v: len(set(g[v]) - seen) for v in g}
    q = deque(v for v in seen if missing[v] == 1)
    while q:
        v = q.popleft()
        if missing[v] != 1:
            continue
        w, = set(g[v]) - seen
        seen.add(w)
        for u in g[w]:
            missing[u] -= 1
            if u in seen and missing[u] == 1:
                q.append(u)
        if missing[w] == 1:
            q.append(w)
    return seen


def subtotal(g):
    total = 0
    for k, d in enumerate(sorted((d for _, d in g.degree), reverse=True), 1):
        total += d
        if total >= len(g):
            return k
    raise ValueError('degree sum too small')


def add_block(g, kind, attach=None):
    # K4 with two ears attached to disjoint edges, or the 3-sun, or K3.
    if kind == 'D':
        local = list(combinations(range(4), 2)) + [(0, 4), (1, 4), (2, 5), (3, 5)]
        left, right, seed, size = 4, 5, 0, 6
    elif kind == 'S':
        local = [(0, 1), (1, 2), (0, 2), (0, 3), (1, 3), (1, 4), (2, 4), (0, 5), (2, 5)]
        left, right, seed, size = 3, 4, 0, 6
    elif kind == 'T':
        local = [(0, 1), (1, 2), (0, 2)]
        left, right, seed, size = 0, 1, 2, 3
    else:
        raise ValueError(kind)
    ids = {}
    if attach is not None:
        ids[left] = attach
    for i in range(size):
        if i not in ids:
            ids[i] = len(g)
            g.add_node(ids[i])
    g.add_edges_from((ids[u], ids[v]) for u, v in local)
    return ids[right], ids[seed]


def extremal(p):
    g = nx.Graph()
    q = (p - 1) // 2
    a = p - q
    e = a - q - 1
    assert e in (0, 1)
    attach, seed = add_block(g, 'D')
    seeds = [seed]
    for j in range(a - 1):
        if j < q:
            attach, _ = add_block(g, 'S', attach)
            seeds.append(attach)  # shared ear of the pair
            attach, _ = add_block(g, 'S', attach)
        else:
            attach, _ = add_block(g, 'T', attach)
        attach, seed = add_block(g, 'D', attach)
        seeds.append(seed)
    assert len(seeds) == p
    return g, seeds


def path_cube(n):
    g = nx.Graph()
    g.add_nodes_from(range(n))
    g.add_edges_from((i, j) for i in range(n) for j in range(i+1, min(n, i+4)))
    g.remove_edges_from([(0, 2), (n-3, n-1)])
    return g


def sharp_bridges(delta, b):
    t, r = divmod(b, delta)
    g = nx.Graph()
    g.add_node(0)
    A, Z = [0], []
    for _ in range(t):
        z = len(g); g.add_edge(0, z); Z.append(z)
        for _ in range(delta-1):
            a = len(g); g.add_edge(z, a); A.append(a)
    # Extra anchor leaves use one private vertex of the central anchor.
    group = {}
    for a in list(A):
        group[a] = []
        for _ in range(t+1):
            leaf = list(range(len(g), len(g)+delta))
            g.add_edges_from(combinations([a]+leaf, 2))
            group[a].append(leaf)
    for _ in range(r):
        a = len(g); g.add_edge(group[0][0][0], a); A.append(a)
        for _ in range(t+1):
            leaf = list(range(len(g), len(g)+delta))
            g.add_edges_from(combinations([a]+leaf, 2))
    return g, A, Z


def independent_dominates(g, s):
    s = set(s)
    return all(not (set(g[v]) & s) for v in s) and all(v in s or set(g[v]) & s for v in g)


def restrained(g, s):
    s = set(s)
    return all(v in s or ((set(g[v]) & s) and (set(g[v])-s)) for v in g)


def gamma(g, pred):
    for k in range(len(g)+1):
        if any(pred(g, s) for s in combinations(g, k)):
            return k
    raise AssertionError


def burning_cover(g, k):
    # Exact finite oracle only for small k in the test.
    v = list(g)
    bits = {u: 1 << i for i, u in enumerate(v)}
    masks = [[sum(bits[w] for w in nx.single_source_shortest_path_length(g, u, cutoff=r)) for u in v] for r in range(k)]
    states = {0}
    for row in reversed(masks):
        states = {a | b for a in states for b in row}
    return (1 << len(v))-1 in states


def main():
    # All small graph-atlas graphs: independent check of block classification,
    # restrained bridge repair, and the degree-four extremal bound.
    chordal_count = even_count = 0
    allowed = []
    for kind in ('D', 'S', 'T'):
        h = nx.Graph(); add_block(h, kind); allowed.append(h)
    book = nx.Graph([(0,1)] + [(u,v) for u in (0,1) for v in (2,3,4)])
    allowed += [book, nx.complete_graph(5)]
    for g in nx.graph_atlas_g():
        if len(g) < 2 or not nx.is_connected(g) or not nx.is_chordal(g):
            continue
        chordal_count += 1
        i, rd = gamma(g, independent_dominates), gamma(g, restrained)
        assert rd <= i + len(list(nx.bridges(g))) // min(dict(g.degree).values())
        if not nx.is_eulerian(g):
            continue
        even_count += 1
        assert rd <= i
        assert all(g.degree(v) % 2 == 0 for v in g)
        if max(dict(g.degree).values()) <= 4:
            for block in nx.biconnected_components(g):
                assert any(nx.is_isomorphic(g.subgraph(block), h) for h in allowed)
            p = gamma(g, lambda h,s: len(pclose(h,s)) == len(h))
            assert 2*len(g)+3 <= 15*p
    print('atlas connected chordal:', chordal_count, 'Eulerian:', even_count)
    for p in range(1, 41):
        g,s = extremal(p)
        assert len(g) == (15*p-3)//2 and len(s) == p
        assert nx.is_chordal(g) and nx.is_eulerian(g) and max(dict(g.degree).values()) == 4
        assert len(pclose(g,s)) == len(g) and subtotal(g) == (len(g)+3)//4
        if p <= 4:
            assert gamma(g, lambda h,t: len(pclose(h,t)) == len(h)) == p
        if p == 2:
            assert len(g) == 13 and subtotal(g) == 4
            assert not burning_cover(g,2) and burning_cover(g,3)
    print('sharp power-domination order families: 40; exact brute minima: 4')
    for n in range(7, 201):
        g = path_cube(n)
        assert nx.is_chordal(g) and nx.is_eulerian(g)
        assert len(pclose(g,[1])) == n and subtotal(g) == (n+5)//6
        k = (1+isqrt(1+3*n))//3
        while 3*k*k-2*k < n:
            k += 1
        assert 3*(k-1)**2-2*(k-1) < n
        # Construct consecutive intervals and pick exact graph ball centers.
        start = 0
        for rad in range(k-1,-1,-1):
            end = min(n, start+6*rad+1)
            if start == end:
                break
            target = set(range(start,end))
            mid = (start+end-1)//2
            choices = [mid, mid-1, mid+1, start, end-1]
            assert any(c in g and target <= set(nx.single_source_shortest_path_length(g,c,cutoff=rad)) for c in choices)
            start = end
        assert start == n
        if n <= 24:
            assert burning_cover(g,k) and not burning_cover(g,k-1)
    print('degree-six singleton-power path cubes: 194; exact small burning minima: 18')
    for delta in range(2, 7):
        for b in range(0, 4*delta):
            g,A,Z = sharp_bridges(delta,b)
            assert nx.is_connected(g) and nx.is_chordal(g)
            assert len(list(nx.bridges(g))) == b and min(dict(g.degree).values()) == delta
            assert independent_dominates(g,A) and restrained(g,A+Z)
            if len(g) <= 16:
                assert gamma(g,independent_dominates) == len(A)
                assert gamma(g,restrained) == len(A)+len(Z)
    print('sharp bridge families: 80')
    print('PASS all construction checks')


if __name__ == '__main__':
    main()
