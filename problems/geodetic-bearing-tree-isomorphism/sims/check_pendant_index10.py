#!/usr/bin/env python3
"""Independent exact diagnostics for A10's pendant-odd-cycle recognition.
Requires networkx; no enumeration or random tests are used by the proof.
"""
from collections import Counter, deque
from fractions import Fraction
from random import Random
import networkx as nx


def bfs_card(g, r):
    n = len(g)
    d = {r: 0}
    p = {}
    q = deque([r])
    while q:
        v = q.popleft()
        for w in g[v]:
            if w not in d:
                d[w] = d[v] + 1
                p[w] = v
                q.append(w)
            elif d[w] == d[v] + 1 and p[w] != v:
                return None
    if len(d) != n:
        return None
    child = {v: [] for v in g}
    for v, w in p.items():
        child[w].append(v)
    return d, p, child


def rooted_code(child, r):
    return '(' + ''.join(sorted(rooted_code(child, w) for w in child[r])) + ')'


def data(g):
    bare, true, literal, deck, ws = Counter(), Counter(), Counter(), Counter(), []
    for r in g:
        z = bfs_card(g, r)
        if z is None:
            return None
        d, p, ch = z
        deck[rooted_code(ch, r)] += 1
        horizontal = {v for v in g if any(d[v] == d[w] for w in g[v])}
        sz = {}
        def size(v):
            sz[v] = 1 + sum(size(w) for w in ch[v])
            return sz[v]
        size(r)
        ws.append(sum(k * (len(g)-k) for v,k in sz.items() if v != r))
        for w in ch[r]:
            v, arm = w, [w]
            while len(ch[v]) == 1:
                v = ch[v][0]
                arm.append(v)
            if not ch[v]:
                bare[len(arm)] += 1
                if horizontal.intersection(arm):
                    literal[len(arm)] += 1
        if len(ch[r]) == 1:
            v, t = r, 0
            while len(ch[v]) == 1:
                v = ch[v][0]
                t += 1
            # Only used in cycle-rank >=2, hence there is a branch.
            for k in range(1, t+1):
                true[k] += 1
    beta = g.number_of_edges() - len(g) + 1
    if beta >= 2 and len(g) > 4:
        assert all(bare[k] >= true[k] for k in true)
        assert bare - true == literal
        pi = sum((Fraction(v, 2*k+2) for k,v in literal.items()), Fraction(0))
        blocks = [g.subgraph(b) for b in nx.biconnected_components(g) if len(b)>2]
        noncycle = [b for b in blocks if any(b.degree(v)!=2 for v in b)]
        pendant = not noncycle and all(sum(g.degree(v)>2 for v in b)==1 for b in blocks)
        assert pi <= beta-len(noncycle), (pi,beta,len(noncycle),list(g.edges()))
        assert (pi == beta) == pendant, (pi,beta,list(g.edges()))
        if pendant:
            expected = Counter()
            for b in blocks:
                assert len(b)%2 == 1
                k = len(b)//2
                expected[k] += 2*k+2
            assert literal == expected
    return deck, ws


def add_path(g, v, h):
    for _ in range(h):
        w = len(g)
        g.add_edge(v, w)
        v = w
    return v


def odd_cycle_at_leaf(g, v, k):
    a, b = add_path(g,v,k), add_path(g,v,k)
    g.add_edge(a,b)


def random_cactus(rng, steps):
    g = nx.Graph()
    g.add_node(0)
    for _ in range(steps):
        vs = [v for v in g if g.degree(v) <= 1]
        if vs and rng.randrange(3):
            odd_cycle_at_leaf(g,rng.choice(vs),rng.randint(1,4))
        else:
            v = rng.choice([v for v in g if g.degree(v)<3])
            add_path(g,v,rng.randint(1,3))
    return g


def witness(h,t,split):
    # Four sites, two at each of two hubs; t subdivisions of hub edge.
    g = nx.Graph()
    g.add_node(0)
    b = add_path(g,0,t+1)
    sites = [add_path(g,v,1) for v in [0,0,b,b]]
    for i,v in enumerate(sites):
        a, c = add_path(g,v,h), add_path(g,v,h)
        if i in ([0,2] if split else [0,1]):
            g.add_edge(a,c)
    return g


def main():
    rng = Random(413110)
    atlas = 0
    for g in nx.graph_atlas_g():
        if len(g) and max(dict(g.degree()).values()) <= 3 and nx.is_connected(g):
            if data(g) is not None:
                atlas += 1
    for i in range(500):
        g = random_cactus(rng,rng.randint(2,12))
        assert data(g) is not None
    # Genuine noncycle geodetic blocks: K4 uniform odd subdivision and
    # Petersen, with exterior paths/cycles attached to internal degree-2 ports.
    noncycle = 0
    for L in (1,3,5,7):
        base = nx.complete_graph(4)
        g = nx.Graph()
        g.add_nodes_from(base)
        for u,v in base.edges():
            a = add_path(g,u,L-1)
            g.add_edge(a,v)
        assert data(g) is not None
        noncycle += 1
        if L>1:
            for i in range(12):
                q = g.copy()
                for v in rng.sample(list(range(4,len(g))),rng.randint(1,3)):
                    w = add_path(q,v,rng.randint(1,3))
                    if rng.randrange(2):
                        odd_cycle_at_leaf(q,w,rng.randint(1,3))
                assert data(q) is not None
                noncycle += 1
    assert data(nx.petersen_graph()) is not None
    noncycle += 1
    for h in range(1,9):
        for t in range(6):
            a,b = witness(h,t,False), witness(h,t,True)
            assert len(a)==len(b)==8*h+6+t
            da,wa = data(a); db,wb = data(b)
            assert da==db and sorted(wa)==sorted(wb)
            assert not nx.is_isomorphic(a,b)
            for g,w in ((a,wa),(b,wb)):
                # Independently check which roots attain the minimum Wiener card.
                selected = [z for z in nx.biconnected_components(g) if len(z)>2]
                private = set().union(*(set(v for v in z if g.degree(v)==2) for z in selected))
                assert {r for r,z in zip(g,w) if z==min(w)} == set(g)-private
    print(f'PASS: {atlas} atlas geodetic graphs, 500 seeded cacti, {noncycle} noncycle-block cases, 48 sharp-family pairs')


if __name__ == '__main__':
    main()
