#!/usr/bin/env python3
"""Finite diagnostics for the empty-support planar-core bound.

The theorem is analytic; these tests check only the combinatorial reductions.
Requires NetworkX 3.x. Run with Python 3.
"""
import itertools
import random
from functools import lru_cache
import networkx as nx

EMPTY, RED, BLUE, DOUBLE = range(4)


def normalized(q, state):
    return all(not (state[v] in (RED, BLUE) and q.degree(v) == 3
                    and all(state[w] == 3-state[v] for w in q[v]))
               for v in q)


def normalize(q, state):
    state = dict(state)
    while True:
        v = next((v for v in q if state[v] in (RED, BLUE)
                  and q.degree(v) == 3
                  and all(state[w] == 3-state[v] for w in q[v])), None)
        if v is None:
            return state
        state[v] = 3-state[v]


def support(q, state):
    h = nx.Graph()
    h.add_nodes_from(v for v in q if state[v] in (EMPTY, DOUBLE))
    h.add_edges_from((u,v) for u,v in q.edges if
                     state[u] in (EMPTY, DOUBLE) and state[v] in (EMPTY, DOUBLE)
                     and (state[u] == EMPTY or state[v] == EMPTY))
    nontrivial = [c for c in nx.connected_components(h)
                  if len(c) > 1 and any(state[v] == DOUBLE for v in c)]
    isolated = {v for v in h if state[v] == DOUBLE and h.degree(v) == 0}
    return len(nontrivial), isolated


def constraint(q, state):
    g = nx.Graph()
    g.add_nodes_from(v for v in q if state[v] != EMPTY)
    g.add_edges_from((u,v) for u,v in q.edges if
                     state[u] != EMPTY and state[v] != EMPTY
                     and (state[u] == DOUBLE or state[v] == DOUBLE
                          or state[u] != state[v]))
    return g


def skeleton(g):
    k = nx.k_core(g, k=2)
    branch = {v for v in k if k.degree(v) == 3}
    s = nx.Graph()
    s.add_nodes_from(branch)
    for u in branch:
        for v in k[u]:
            prev, cur = u, v
            while cur not in branch:
                nxt, = (w for w in k[cur] if w != prev)
                prev, cur = cur, nxt
            if cur != u:
                s.add_edge(u,cur)
    return k, s


@lru_cache(maxsize=200000)
def _outer(nodes, edges):
    g = nx.Graph()
    g.add_nodes_from(nodes)
    g.add_edges_from(edges)
    apex = object()
    g.add_edges_from((apex,v) for v in nodes)
    return nx.check_planarity(g)[0]


def outer(g):
    return _outer(tuple(sorted(g)), tuple(sorted(tuple(sorted(e)) for e in g.edges)))


def check(q, state):
    assert normalized(q, state)
    d = sum(s == DOUBLE for s in state.values())
    e = sum(s == EMPTY for s in state.values())
    assert d > e
    h, isolated = support(q,state)
    k, s = skeleton(constraint(q,state))
    assert len(s) <= 4*d
    x = {v for v in s if v in isolated or any(w in isolated for w in k[v])}
    assert len(x) <= 4*len(isolated)
    t = s.subgraph(set(s)-x)
    if h == 0:
        assert len(t) == 0
    else:
        for comp in nx.connected_components(t):
            u = t.subgraph(comp)
            if outer(u):
                continue
            # The face-cover proof gives a deletion set of size <=2(h-1).
            assert h >= 2, (q.edges, state, h, isolated, s.edges, x)
            assert any(outer(u.subgraph(set(u)-set(z)))
                       for i in range(1,min(2*(h-1),len(u))+1)
                       for z in itertools.combinations(u,i)), (q.edges,state,h,isolated,s.edges,x)
    return h, len(isolated), len(s)


def atlas_test():
    count = connected = disconnected = maxbranch = 0
    graphs = [q for q in nx.graph_atlas_g() if len(q)>0 and nx.is_connected(q)
              and max(dict(q.degree()).values(),default=0)<=3 and nx.check_planarity(q)[0]]
    for q in graphs:
        vs = list(q)
        for vals in itertools.product(range(4),repeat=len(q)):
            if vals.count(DOUBLE) <= vals.count(EMPTY):
                continue
            state = dict(zip(vs,vals))
            if not normalized(q,state):
                continue
            h,a,b = check(q,state)
            count += 1
            connected += h == 1 and a == 0
            disconnected += h+a >= 2
            maxbranch = max(maxbranch,b)
    print(f'atlas: {len(graphs)} graphs, {count} normalized positive patterns, '
          f'{connected} connected nontrivial, {disconnected} multiple support components, max branch {maxbranch}')


def random_test():
    rng = random.Random(20261203)
    count = connected = disconnected = maxbranch = 0
    for w in range(2,7):
        q = nx.convert_node_labels_to_integers(nx.hexagonal_lattice_graph(w,w))
        for _ in range(200):
            # Grow one connected vacancy support, alternating doubles/empties
            # along a spanning exploration, then fill unmarked sites with singles.
            state = {v: rng.choice((RED,BLUE)) for v in q}
            root = rng.choice(list(q))
            state[root] = EMPTY
            pending = [root]
            for i in range(rng.randrange(2,max(3,len(q)//3))):
                opts = [(v,w) for v in pending for w in q[v]
                        if state[w] in (RED,BLUE)]
                if not opts:
                    break
                v,w = rng.choice(opts)
                state[w] = DOUBLE if state[v] == EMPTY else EMPTY
                pending.append(w)
            # More than one component is also tested by arbitrary extra doubles.
            if rng.randrange(3)==0:
                for v in q:
                    if state[v] in (RED,BLUE) and rng.randrange(5)==0:
                        state[v] = DOUBLE
            if sum(s==DOUBLE for s in state.values()) <= sum(s==EMPTY for s in state.values()):
                continue
            h,a,b = check(q,normalize(q,state))
            count += 1
            connected += h==1 and a==0
            disconnected += h+a>=2
            maxbranch = max(maxbranch,b)
    print(f'hexagonal lattices: {count} normalized positive patterns, '
          f'{connected} connected nontrivial, {disconnected} multiple support components, max branch {maxbranch}')


def activation_family(n):
    q = nx.Graph()
    q.add_nodes_from(range(n))
    # Each edge is annotated with the actual pair-witness relation. Singletons
    # have label 0; each terminal has labels P=0,Q=1.
    links = {}
    def add(u,v,pairs):
        q.add_edge(u,v)
        links[(u,v)] = frozenset(pairs)
    j = n
    for i in range(n-1):
        if i%2:
            z=j; j+=1
            add(i,z,[(0,0),(1,0)]); add(i+1,z,[(0,0),(1,0)])
        else:
            p,u,p2,r,v,r2,z=range(j,j+7); j+=7
            add(i,p,[(0,0)]); add(i,r,[(1,0)])
            add(i+1,p2,[(0,0)]); add(i+1,r2,[(1,0)])
            for a,b in [(p,u),(u,p2),(r,v),(v,r2),(u,z),(v,z)]:
                add(a,b,[(0,0)])
    return q,links


def family_test():
    # Exhaustively check the first long gadget including both orientations,
    # every partial terminal selection, and all 3^7 internal states.
    q,links = activation_family(2)
    local = [(),((0,RED),),((0,BLUE),),((1,RED),),((1,BLUE),),
             ((0,RED),(1,BLUE)),((0,BLUE),(1,RED))]
    singleton = [(),((0,RED),),((0,BLUE),)]
    cases = 0
    for a,b in itertools.product(local,repeat=2):
        best = -999
        for ss in itertools.product(singleton,repeat=7):
            st=(a,b)+ss
            if any((x,y) in forbidden and c != d
                   for (u,v),forbidden in links.items()
                   for x,c in st[u] for y,d in st[v]):
                continue
            best=max(best,-sum(not x for x in ss))
        if len(a)==2 or len(b)==2:
            assert best <= -1
        if len(a)==len(b)==2 and a==b:
            assert best == -1
        cases+=1
    for n in range(2,31):
        q,_=activation_family(n)
        assert nx.check_planarity(q)[0] and nx.is_bipartite(q)
        assert max(dict(q.degree()).values()) <= 3
        assert all(nx.shortest_path_length(q,i,i+1)>=4 for i in range(0,n-1,2))
    print(f'activation family: {cases} exact long-gadget terminal cases, n=2..30 planar bipartite cubic layouts')


if __name__ == '__main__':
    atlas_test()
    random_test()
    family_test()
