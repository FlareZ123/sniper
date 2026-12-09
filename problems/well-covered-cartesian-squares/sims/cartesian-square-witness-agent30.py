"""Polynomial witnesses for non-well-covered Cartesian squares.
Requires NetworkX. Run as a script for exact graph-atlas checks and seeded tests.
"""
from itertools import combinations, product
from collections import Counter
import random
import networkx as nx


def greedy(g, seed=()):
    s = set(seed)
    assert all(not g.has_edge(a, b) for a, b in combinations(s, 2))
    for v in g:
        if v not in s and not (set(g[v]) & s):
            s.add(v)
    return s


def residual(g, s):
    return g.subgraph(set(g) - s - {v for u in s for v in g[u]}).copy()


def is_mis(g, s):
    return s <= set(g) and all(not (set(g[v]) & s) for v in s) and all(v in s or set(g[v]) & s for v in g)


def cluster(g):
    return all(g.subgraph(c).number_of_edges() == len(c)*(len(c)-1)//2 for c in nx.connected_components(g))


def lift(f, seed, component, pair):
    r = residual(f, seed)
    assert set(component) <= set(r)
    assert not any(v not in component for u in component for v in r[u])
    rest = greedy(r.subgraph(set(r)-set(component)))
    return tuple(set(seed) | rest | set(x) for x in pair)


def leaf_witness(f, s, center, leaf1, leaf2):
    r = residual(f, s)
    assert set(r[leaf1]) == set(r[leaf2]) == {center}
    a = greedy(r, {center})
    b = greedy(r, (a-{center}) | {leaf1, leaf2})
    return s | a, s | b


def find_bad_complement(g):
    # A maximal independent set avoiding an induced P3 exists iff
    # an independent subset of at most three outside vertices dominates it.
    for y in g:
        for x,z in combinations(g[y], 2):
            if g.has_edge(x,z):
                continue
            p = {x,y,z}
            choices = [set(g[v])-p for v in (x,y,z)]
            for triple in product(*choices):
                s = set(triple)
                if all(not g.has_edge(a,b) for a,b in combinations(s,2)):
                    i = greedy(g,s)
                    assert not (i & p)
                    return i
    return None


def profile(g, i):
    sizes = [len(c) for c in nx.connected_components(g.subgraph(set(g)-i))]
    return (len(i), tuple(sorted(sizes)))


def profile_witness(g, f, i, j):
    assert profile(g,i) != profile(g,j)
    cand = []
    for a,b in ((i,i),(i,j),(j,j)):
        cand.append(greedy(f,set(product(a,b))))
    pair = min(cand,key=len), max(cand,key=len)
    assert len(pair[0]) < len(pair[1])
    return pair


def witnesses(g, stats=None):
    """Return unequal maximal independent sets of G square G, or None for clusters."""
    if stats is None:
        stats = Counter()
    if cluster(g):
        return None
    f = nx.cartesian_product(g,g)
    if not nx.is_connected(g):
        c = next(c for c in nx.connected_components(g) if not cluster(g.subgraph(c)))
        stats['disconnected'] += 1
        return lift(f,set(),set(product(c,c)),witnesses(g.subgraph(c).copy(),stats))
    i = find_bad_complement(g)
    if i is not None:
        stats['descent'] += 1
        r = g.subgraph(set(g)-i)
        c = next(c for c in nx.connected_components(r) if not cluster(r.subgraph(c)))
        return lift(f,set(product(i,i)),set(product(c,c)),witnesses(r.subgraph(c).copy(),stats))
    # Every MIS complement is now a cluster graph. Distinct profiles suffice.
    tri = next((set(t) for t in nx.enumerate_all_cliques(g) if len(t)==3),None)
    if tri is not None:
        stats['triangle'] += 1
        # Extend a triangle to a maximal clique. This avoids exhaustive MIS enumeration.
        q = tri
        for v in g:
            if v not in q and all(g.has_edge(v,u) for u in q):
                q.add(v)
        leaves = {v: set(g[v])-q for v in q}
        assert all(g.degree(w)==1 for v in q for w in leaves[v])
        assert set().union(q,*leaves.values()) == set(g)
        sets = [{v} | set().union(*(leaves[u] for u in q if u!=v)) for v in q]
        if all(leaves.values()):
            sets.append(set().union(*leaves.values()))
        for a,b in combinations(sets,2):
            if profile(g,a)!=profile(g,b):
                return profile_witness(g,f,a,b)
        raise AssertionError('noncomplete clique with leaves must have distinct profiles')
    # Triangle-free: explicit local residual obstructions.
    x = next((v for v in g if g.degree(v)==1),None)
    if x is not None:
        stats['leaf'] += 1
        y = next(iter(g[x]))
        s = set(product(set(g[y])-{x},set(g[y])))
        return leaf_witness(f,s,(x,y),(x,x),(y,y))
    y = next(iter(g))
    i = greedy(g.subgraph(set(g)-{y}-set(g[y])))
    r = residual(g,i)
    leaves = set(r[y])
    assert set(r)=={y}|leaves
    if len(leaves)>=2:
        stats['star'] += 1
        return profile_witness(g,f,i|{y},i|leaves)
    if not leaves:
        stats['isolatable'] += 1
        x = y
        t1,t2 = list(g[x])[:2]
        t = (set(g[t1]) | set(g[t2]))-{x}
        b = t & set(g[t2]); a = t-b
        s = set(product(i,{t1,t2})) | set(product({t1},a)) | set(product({t2},b))
        return leaf_witness(f,s,(x,x),(x,t1),(x,t2))
    stats['edge'] += 1
    x = next(iter(leaves)); w = next(v for v in g[x] if v!=y)
    s1,s2 = next(iter(g.edges))
    t = set(g[s2])-{s1}; z = set(g[s1])-{s2}
    s = set(product(i,{s1})) | set(product(set(g[y]),t)) | set(product({w},z))
    return leaf_witness(f,s,(y,s1),(y,s2),(x,s1))


def test():
    stats = Counter(); counts = Counter()
    graphs = list(nx.graph_atlas_g())
    rng = random.Random(20261130)
    graphs += [nx.gnp_random_graph(n,p,seed=rng.randrange(2**32)) for n in range(8,21) for p in (0.08,0.2,0.4,0.6,0.8,0.95) for _ in range(15)]
    for g in graphs:
        ans = witnesses(g,stats)
        if ans is None:
            assert cluster(g)
            counts['clusters'] += 1
        else:
            f = nx.cartesian_product(g,g)
            a,b = ans
            assert is_mis(f,a) and is_mis(f,b) and len(a)!=len(b)
            counts['witnessed'] += 1
    print('graphs:',len(graphs),'counts:',dict(counts),'branches:',dict(stats))


if __name__ == '__main__':
    test()
