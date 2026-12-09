#!/usr/bin/env python3
"""Exact finite diagnostics for cubic cographic SZF obstructions.
Requires networkx. All structural claims in accompanying manuscript are analytic.
"""
from collections import defaultdict
from itertools import combinations
import networkx as nx


def edge(u, v):
    return tuple(sorted((u, v)))


def faces(g):
    ok, emb = nx.check_planarity(g)
    assert ok
    seen = set()
    return [tuple(emb.traverse_face(u, v, seen))
            for u, v in emb.edges() if (u, v) not in seen]


def dual(g):
    fs = faces(g)
    assert all(len(f) == 3 for f in fs)
    ef = defaultdict(list)
    for i, f in enumerate(fs):
        for u, v in zip(f, f[1:] + f[:1]):
            ef[edge(u, v)].append(i)
    assert all(len(f) == 2 for f in ef.values())
    emap = {e: edge(*f) for e, f in ef.items()}
    h = nx.Graph()
    h.add_nodes_from(range(len(fs)))
    h.add_edges_from(emap.values())
    assert h.number_of_edges() == g.number_of_edges()
    assert set(dict(h.degree()).values()) == {3}
    return h, emap


def triangles(g):
    for u in g:
        for v, w in combinations(sorted(x for x in g[u] if x > u), 2):
            if g.has_edge(v, w):
                yield (u, v, w)


def triangle_bonds(g, emap):
    return [frozenset(emap[edge(u, v)] for u, v in combinations(t, 2))
            for t in triangles(g)]


def hamilton_cycles(h):
    n = len(h)
    start = min(h)
    adj = {v: sorted(h[v]) for v in h}
    def dfs(path, used):
        u = path[-1]
        if len(path) == n:
            if start in adj[u] and path[1] < u:
                yield tuple(path)
            return
        for v in adj[u]:
            if v not in used:
                yield from dfs(path + [v], used | {v})
    return dfs([start], {start})


def realizes(h, bonds):
    n = len(h)
    mandatory = set(bonds)
    edges = set(map(lambda e: edge(*e), h.edges()))
    for cyc in hamilton_cycles(h):
        s = [edge(cyc[i], cyc[(i+1) % n]) for i in range(n)]
        lookup = {e:i for i,e in enumerate(s)}
        indices = [tuple(lookup[e] for e in b if e in lookup) for b in mandatory]
        if any(len(z) != 2 for z in indices):
            continue
        for a in range(n): # n even, so only reflections
            if not all(edge(cyc[(a-j)%n],cyc[(a-k)%n]) in edges for j,k in indices):
                continue
            # Independent verification of the full row matrix of cuts.
            r = {v:s[(a-i)%n] for i,v in enumerate(cyc)}
            rows = {}
            for u,v in edges:
                two = sorted([lookup[r[u]],lookup[r[v]]])
                side = set(cyc[two[0]+1:two[1]+1])
                rows[u,v] = frozenset(e for e in edges if (e[0] in side) != (e[1] in side))
                assert nx.is_connected(h.subgraph(side))
                assert nx.is_connected(h.subgraph(set(h)-side))
            assert all((f in rows[e]) == (e in rows[f]) for e in edges for f in edges)
            assert mandatory <= set(rows.values())
            return True
    return False


def iso_insert(buckets, g):
    key=nx.weisfeiler_lehman_graph_hash(g,iterations=4)
    if not any(nx.is_isomorphic(g,h) for h in buckets[key]):
        buckets[key].append(g)


def stacked_census(max_n=10):
    layer = [nx.complete_graph(4)]
    count=0
    for n in range(4,max_n+1):
        good=0
        for g in layer:
            h,emap=dual(g)
            bonds=triangle_bonds(g,emap)
            assert len(bonds)==3*n-8
            face_stars={frozenset(edge(v,u) for u in h[v]) for v in h}
            assert face_stars <= set(bonds)
            nonstar=set(bonds)-face_stars
            assert len(nonstar)==n-4
            ans=realizes(h,bonds)
            assert ans==(n<=5),(n,sorted(g.edges()))
            good+=ans
            count+=1
        print('stacked n=',n,'unlabeled=',len(layer),'realizable=',good,flush=True)
        if n<max_n:
            buckets=defaultdict(list)
            for g in layer:
                for f in faces(g):
                    h=g.copy()
                    h.add_edges_from((n,v) for v in f)
                    iso_insert(buckets,h)
            layer=[g for values in buckets.values() for g in values]
    return count


def cut(h, side):
    return frozenset(edge(u,v) for u,v in h.edges() if (u in side)!=(v in side))


def bridgeless_connected(h):
    return len(h)>0 and nx.is_connected(h) and not nx.has_bridges(h)


def flat_face_bonds(h):
    return {cut(h,set(f)) for f in faces(h)
            if len(f)>=3 and len(h)-len(f)>=3 and bridgeless_connected(h.subgraph(set(h)-set(f)))}


def prism(k):
    return nx.circular_ladder_graph(k)


def mobius(k):
    h=nx.cycle_graph(2*k)
    h.add_edges_from((i,i+k) for i in range(k))
    return h


def verify_family_bounds():
    count=0
    for k in range(4,17):
        for family in (prism,mobius):
            h=family(k)
            assert nx.node_connectivity(h)>=3
            squares=[]
            for i in range(k):
                if family==prism:
                    j=(i+1)%k
                    v={i,j,i+k,j+k}
                else:
                    v={i,(i+1)%(2*k),i+k,(i+k+1)%(2*k)}
                assert bridgeless_connected(h.subgraph(v))
                assert bridgeless_connected(h.subgraph(set(h)-v))
                squares.append(cut(h,v))
            assert len(set(squares))==(2 if k==4 else k)
            # The two cyclic rail faces of a prism provide one extra bond.
            if family==prism:
                top=set(range(k))
                assert bridgeless_connected(h.subgraph(top))
                assert bridgeless_connected(h.subgraph(set(h)-top))
                assert cut(h,top) not in squares
                if k==4:
                    bs=set(squares)|{cut(h,top)}
                    assert all(sum(edge(*e) in b for b in bs)==1 for e in h.edges())
            else:
                # Every rim edge belongs to two square cuts; impossible to
                # put all of them in the complement perfect matching.
                for i in range(2*k):
                    e=edge(i,(i+1)%(2*k))
                    assert sum(e in b for b in set(squares))==(1 if k==4 else 2)
                if k==4:
                    bs=set(squares)
                    assert not realizes(h,bs|{frozenset(edge(v,u) for u in h[v]) for v in h})
            count+=1
    h=nx.dodecahedral_graph()
    f=flat_face_bonds(h)
    assert len(f)==12
    assert len(f)>h.number_of_edges()-len(h)
    assert all(sum(edge(u,v) in b for b in f)==2 for u,v in h.edges())
    count+=1
    print('prism, Mobius ladder and dodecahedron diagnostics:',count,flush=True)
    return count

if __name__=='__main__':
    import sys
    n=int(sys.argv[1]) if len(sys.argv)>1 else 10
    print('PASS:',stacked_census(n),'stacked triangulations;',verify_family_bounds(),'family diagnostics')
