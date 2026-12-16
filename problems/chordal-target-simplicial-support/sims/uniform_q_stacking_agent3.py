#!/usr/bin/env python3
"""Constructive checks for uniform-q cover stacking (Agent 3).
Requires Python 3 and NetworkX. All arithmetic is integral.
"""
from itertools import product
import random
import networkx as nx


def distances(G):
    return dict(nx.all_pairs_shortest_path_length(G))


def private_tree(G, d, F, w):
    k = {v: min(d[f][v] for f in F) for v in G}
    R = {f for f in F if d[f][w] == k[w]}

    def paths(roots, z):
        if k[z] == 0:
            assert roots == {z}
            return z, [[z]]
        cover = {u: {f for f in roots if d[f][u] == k[u]}
                 for u in G[z] if k[u] == k[z] - 1}
        cover = {u: fs for u, fs in cover.items() if fs}
        chosen = sorted(cover)
        assert set.union(*(cover[u] for u in chosen)) == roots
        for u in chosen[:]:
            rest = [v for v in chosen if v != u]
            if rest and set.union(*(cover[v] for v in rest)) == roots:
                chosen.remove(u)
        p = chosen[0]
        private = roots - set().union(*(cover[u] for u in chosen if u != p))
        assert private and private <= cover[p]
        g, out = paths(private, p)
        out = [path + [z] for path in out]
        for f in sorted(roots - private):
            u = next(u for u in chosen if u != p and f in cover[u])
            out.append(nx.shortest_path(G, f, u) + [z])
        return g, out

    g, pp = paths(R, w)
    parent = {}
    for path in pp:
        assert len(path) == k[w] + 1 and path[0] in R and path[-1] == w
        for i, (u, v) in enumerate(zip(path, path[1:])):
            assert k[u] == i and k[v] == i + 1
            parent.setdefault(u, v)
    T = set(parent) | {w}
    path_g = {g}
    u = g
    while u != w:
        u = parent[u]
        path_g.add(u)
    assert len(path_g) == k[w] + 1
    assert all((d[g][v] == k[v]) == (v in path_g) for v in T)
    assert all(d[f][v] > k[v] for f in F-R for v in T)
    return k, R, g, parent, T, path_g


def cover(G, d, D, initial, q):
    C = dict(initial)
    actual = dict(initial)
    W = {f: sum(D[v] * q**d[f][v] for v in G) for f in G}
    F = {v for v in G if C[v] > D[v]}
    def potential(C, F):
        return sum(C[v] * q**min(d[f][v] for f in F) for v in G)
    if not F:
        return (all(C[v] >= D[v] for v in G), 0, 0, 0, 0)
    if potential(C, F) < max(W[f] for f in F):
        return False, 0, 0, 0, 0  # condition not met, no decision claimed
    deliveries = removals = tied = steps = 0
    while any(C[v] < D[v] for v in G):
        F = {v for v in G if C[v] > D[v]}
        assert F
        oldV = potential(C, F)
        assert oldV >= max(W[f] for f in F)
        w = min((v for v in G if C[v] < D[v]),
                key=lambda v: (min(d[f][v] for f in F), v))
        k, R, g, parent, T, pg = private_tree(G, d, F, w)
        tied += len(R) > 1
        steps += 1
        children = {v: [] for v in T}
        for u, v in parent.items():
            children[v].append(u)
        S = {v: C[v]-D[v] if v in R else 0 for v in T}
        b = dict(S)
        out = {}
        for v in sorted(T-{w}, key=lambda v: (k[v], v)):
            out[v], b[v] = divmod(b[v], q)
            b[parent[v]] += out[v]
        assert sum(S[v] * q**k[v] for v in T) == sum(b[v]*q**k[v] for v in T)
        if b[w]:
            h = min(b[w], D[w]-C[w])
            flow = {}
            def request(v, amount):
                remaining = max(0, amount-S[v])
                for u in children[v]:
                    take = min(remaining, out[u])
                    if take:
                        flow[u] = take
                        request(u, q*take)
                    remaining -= take
                assert remaining == 0
            request(w, h)
            old = dict(C)
            for v in sorted(flow, key=lambda v: (k[v], v)):
                u = parent[v]
                m = flow[v]
                assert C[v] >= q*m and actual[v] >= q*m
                C[v] -= q*m
                C[u] += m
                actual[v] -= q*m
                actual[u] += m
            assert C[w] == old[w]+h
            assert all(C[v] == old[v] for v in G if v not in R|{w})
            assert all(D[v] <= C[v] <= old[v] for v in R)
            assert potential(C, F) == oldV
            deliveries += 1
        else:
            bound = (q-1)*sum(q**k[v] for v in T-{w})
            assert sum(S.values()) <= bound
            assert R != F  # private-path contradiction in the manuscript
            for f in R:
                C[f] = D[f]
            assert potential(C, F-R) >= oldV
            removals += 1
        assert all(actual[v] >= C[v] for v in G)
        newF = {v for v in G if C[v] > D[v]}
        if newF:
            assert newF <= F and potential(C, newF) >= oldV
        else:
            assert all(C[v] >= D[v] for v in G)
    assert all(actual[v] >= D[v] for v in G)
    assert steps <= 3*len(G)  # deterministic bulk procedure
    return True, deliveries, removals, tied, steps


def main():
    rng = random.Random(1796191648)
    graphs = [G for G in nx.graph_atlas_g() if len(G)>1 and nx.is_connected(G)]
    # Add larger nonchordal and chordal cases with longer distances.
    for n in range(8, 20):
        for _ in range(15):
            G = nx.random_labeled_tree(n, seed=rng.randrange(2**32)) if hasattr(nx, 'random_labeled_tree') else nx.random_tree(n, seed=rng.randrange(2**32))
            for u in range(n):
                for v in range(u):
                    if rng.random() < 0.06:
                        G.add_edge(u, v)
            graphs.append(G)
    pc = 0
    tested = solved = 0
    totals = [0]*4
    for G in graphs:
        d = distances(G)
        vs = list(G)
        n = len(vs)
        for _ in range(8):
            F = set(rng.sample(vs, rng.randrange(1,n)))
            w = rng.choice([v for v in G if v not in F])
            private_tree(G,d,F,w)
            pc += 1
        for q in (2,3,4,7,19):
            for trial in range(10):
                D = {v: rng.randrange(1,5) if trial%3 else 1 for v in G}
                A = rng.sample(vs, rng.randrange(1,n+1))
                N = max(sum(D[v]*q**d[a][v] for v in G) for a in A)
                # Random integer compositions without expanding N units.
                cuts = sorted([0,N]+[rng.randrange(N+1) for _ in A[1:]])
                C = dict.fromkeys(vs,0)
                C.update({a:y-x for a,x,y in zip(A,cuts,cuts[1:])})
                ok,*counts = cover(G,d,D,C,q)
                assert ok
                tested += 1
                solved += 1
                totals = [a+b for a,b in zip(totals,counts)]
        if n <= 4:
            for q in (2,3,4):
                D = dict.fromkeys(vs,1)
                for vals in product(range(q+3), repeat=n):
                    C = dict(zip(vs, vals))
                    F = {v for v in G if C[v]>D[v]}
                    if not F or not any(C[v]<D[v] for v in G):
                        continue
                    V = sum(C[v]*q**min(d[f][v] for f in F) for v in G)
                    W = max(sum(D[v]*q**d[f][v] for v in G) for f in F)
                    if V>=W:
                        ok,*counts = cover(G,d,D,C,q)
                        assert ok
                        tested += 1
                        solved += 1
                        totals = [a+b for a,b in zip(totals,counts)]
    # Two distinct length-two routes that cannot be handled by independent
    # source-to-target item allocation, but can pool at vertex 3.
    G=nx.Graph([(0,3),(1,2),(1,3),(2,3)])
    assert cover(G,distances(G),dict.fromkeys(G,1),{0:0,1:8,2:8,3:0},3)[0]
    print('graphs',len(graphs),'private-tree cases',pc)
    print('sufficient-condition configurations',tested,'solved',solved)
    print('bulk deliveries, group removals, tie steps, total steps',*totals)


if __name__ == '__main__':
    main()
