#!/usr/bin/env python3
"""Finite diagnostics for the actual-planar signed reduction (NetworkX 3.6.1).
Not the NP-hardness proof: checks independently searched separator states,
resource blocks, planarity, degree, girth, and quotient bipartiteness.
"""
import random
from collections import deque
from functools import lru_cache
import networkx as nx


def plane_data(H):
    planar, E = nx.check_planarity(H)
    assert planar
    N = {v: list(E.neighbors_cw_order(v)) for v in H}
    seen, face, walks = set(), {}, []
    for v in E:
        for a in N[v]:
            if (v, a) in seen:
                continue
            walk = E.traverse_face(v, a, mark_half_edges=seen)
            for i, x in enumerate(walk):
                face[x, walk[(i + 1) % len(walk)]] = len(walks)
            walks.append(walk)
    for v in H:
        for i, a in enumerate(N[v]):
            b = N[v][(i + 1) % len(N[v])]
            assert face[v, a] == face[b, v]
    return N, face, walks


def build(H, s, t, forbidden, ell=2, parallel=False):
    N, face, walks = plane_data(H)
    P, M, blocks = [], [], []
    nv = 0
    def vertex():
        nonlocal nv
        v = nv
        nv += 1
        return v
    def pos(a, b):
        assert a != b
        path = [a] + [vertex() for _ in range(ell - 1)] + [b]
        P.extend(zip(path, path[1:]))
        return path
    def pair(a, b, paths):
        assert set(paths[0]) & set(paths[1]) == {a, b}
        assert all(path[0] == a and path[-1] == b for path in paths)
        M.append((a, b))
        blocks.append(set(paths[0]) | set(paths[1]))
    ports, contacts, denies = {}, {}, {}
    types = [0, 0]
    for v in H:
        d = len(N[v])
        bad = {i for i in range(d) if frozenset((N[v][i], N[v][(i+1)%d])) in forbidden[v]}
        Z = nx.Graph()
        Z.add_nodes_from(bad)
        Z.add_edges_from((i, (i+1)%d) for i in bad if (i+1)%d in bad)
        colors = nx.bipartite.color(Z)
        for i, a in enumerate(N[v]):
            w = vertex()
            ports[v, a] = w
            key = (v, i)
            if i not in bad:
                c = vertex()
                pos(w, c)
                contacts[key] = (c, c)
                denies[key] = (None, None)
                continue
            x, y = vertex(), vertex()
            denies[key] = (x, y)
            k = colors[i]
            types[k] += 1
            if k == 0: # O: outward core contacts
                l, r = vertex(), vertex()
                a1, a2, a3 = pos(x, l), pos(l, r), pos(r, y)
                pos(w, l)
                pair(x, y, (pos(x, y), a1+a2[1:]+a3[1:]))
                contacts[key] = (l, r)
            else: # I: inward core and outward relay
                c, z = vertex(), vertex()
                a1, a2, b1, b2 = pos(x, c), pos(c, y), pos(x, z), pos(z, y)
                pos(w, z)
                pair(x, y, (a1+a2[1:], b1+b2[1:]))
                if parallel:
                    pos(x, y)
                contacts[key] = (c, c)
    for walk in walks:
        ps = [ports[v, walk[(i+1)%len(walk)]] for i,v in enumerate(walk)]
        for a, b in zip(ps, ps[1:]):
            pos(a, b)
    root, dummy = None, []
    for v in H:
        d = len(N[v])
        for i, a in enumerate(N[v]):
            l, r = (v, (i-1)%d), (v, i)
            cl, cr = contacts[l][1], contacts[r][0]
            dl, dr = denies[l][1], denies[r][0]
            if v == s and a == t:
                assert dl is None and dr is None and root is None
                x, y = vertex(), vertex()
                pos(cl, x); pos(y, cr)
                root = (x, y)
            elif dl is None and dr is None:
                x, y = vertex(), vertex()
                pos(cl, x); pos(y, cr)
                pair(x, y, (pos(x, y), pos(x, y)))
                dummy.append(x)
            else:
                if dl is not None:
                    pos(dl, cr)
                if dr is not None:
                    pos(dr, cl)
    assert root is not None
    used = set()
    for B in blocks:
        assert not B & used
        used |= B
    assert not used.intersection(root)
    assert len({v for e in M+[root] for v in e}) == 2*(len(M)+1)
    return nv, P, M, root, types, dummy


def has_cycle(H, s, t, forbidden):
    K = H.copy()
    K.remove_edge(s, t)
    for path in nx.all_simple_paths(K, s, t):
        if all(frozenset((path[i-1], path[(i+1)%len(path)])) not in forbidden[v]
               for i, v in enumerate(path)):
            return True
    return False


def has_separator(n, P, M, root, dummy):
    # Search paths and branch on an endpoint of an as-yet undecided pair.
    # Positive paths only; all other singleton vertices are undeletable.
    adj = [set() for _ in range(n)]
    mate = {}
    for a, b in P:
        adj[a].add(b); adj[b].add(a)
    for a, b in M:
        mate[a] = b; mate[b] = a
    s, t = root
    @lru_cache(None)
    def search(deleted):
        D = set(deleted)
        prev, q = {s: None}, deque([s])
        while q and t not in prev:
            v = q.popleft()
            for w in adj[v]-D-prev.keys():
                prev[w] = v; q.append(w)
        if t not in prev:
            return True
        v, options = t, []
        while v is not None:
            if v in mate and mate[v] not in D:
                options.append(v)
            v = prev[v]
        return any(search(tuple(sorted(D | {v}))) for v in options)
    answer = search(tuple(sorted(dummy)))
    return answer, search.cache_info().currsize


def diagnostics(n, P, M, root, ell, parallel):
    # Realize the signed multigraph as a simple graph with private leaves.
    G = nx.Graph()
    G.add_nodes_from(range(n))
    G.add_edges_from(M+[root])
    for i, (a,b) in enumerate(P, n):
        G.add_edges_from(((a, i), (i, b)))
    for i in range(n):
        G.add_edge(i, n+len(P)+i)
    assert nx.is_connected(G)
    assert nx.check_planarity(G)[0]
    assert max(dict(G.degree()).values()) <= (6 if parallel else 5)
    assert max(nx.core_number(G).values()) <= 2
    if ell >= 2:
        assert nx.girth(G) >= 2*ell+1
        lab = list(range(n))
        for a, b in M+[root]:
            lab[b] = a
        Q = nx.Graph((lab[a], lab[b]) for a,b in P)
        assert nx.is_bipartite(Q)


def main():
    rng = random.Random(20261204)
    count = yes = nodes = 0
    types = [0,0]
    source_count = 0
    for H in nx.graph_atlas_g():
        if len(H)<3 or not nx.is_biconnected(H) or max(dict(H.degree()).values())>4 or 2 not in dict(H.degree()).values() or not nx.check_planarity(H)[0]:
            continue
        s = min(v for v in H if H.degree(v)==2)
        t = min(H[s])
        N, _, _ = plane_data(H)
        source_count += 1
        if source_count%20==0: print("graphs",source_count, "instances",count,flush=True)
        for trial in range(5):
            F = {}
            for v in H:
                a = N[v]; d = len(a)
                pairs = [frozenset((a[i],a[(i+1)%d])) for i in range(d)]
                bad = set() if d == 2 or trial == 0 else {p for p in pairs if rng.randrange(4)<trial}
                if d == 3 and len(bad)==3:
                    bad.remove(pairs[rng.randrange(3)])
                F[v] = bad
            truth = has_cycle(H,s,t,F)
            for ell, parallel in ((2, False), (1, True)):
                n,P,M,root,ty,dummy = build(H,s,t,F,ell,parallel)
                found, nc = has_separator(n,P,M,root,dummy)
                assert found == truth, (list(H.edges), s,t,F,ell,truth,found)
                diagnostics(n,P,M,root,ell,parallel)
                count += 1; yes += truth; nodes += nc
                types = [x+y for x,y in zip(types,ty)]
    print(f"source graphs={source_count}; realized instances={count}; YES={yes}; NO={count-yes}; separator search states={nodes}; O/I gadgets={types}")

if __name__ == '__main__':
    main()
