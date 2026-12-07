#!/usr/bin/env python3
"""Deterministic arithmetic and finite graph diagnostics for the radix-port theorem.

Python 3 + NetworkX 3.6.1. No test is a premise of the analytic proof.
"""
from collections import Counter, deque
from itertools import product
import random
import networkx as nx


def horizon(q, w):
    return (q - 1) * q ** (w - 1) + w - 1


def schedule(q, w, typ, quota, age):
    z = age - 1
    p = q ** typ
    return z >= 0 and z % p == 0 and z // p < quota


def cover(q, w, typ, quota, age):
    assert 1 <= age <= horizon(q, w)
    if age < w:
        return [1] * age
    n = age - w
    d = [(n // q ** j) % q for j in range(w)]
    js = [(typ + i) % w for i in range(w)]
    return [1 + d[j] * q ** j for j in js]


def arithmetic():
    rng = random.Random(72)
    count = 0
    for q in range(2, 13):
        for w in range(2, 10):
            R = horizon(q, w)
            ages = range(1, R + 1) if R <= 2000 else [1, w - 1, w, R] + [rng.randrange(1, R + 1) for _ in range(250)]
            for typ in range(w):
                for quota in [q] + ([q - 1] if typ == w - 1 else []):
                    for age in ages:
                        times = cover(q, w, typ, quota, age)
                        assert 1 <= len(times) <= w and sum(times) == age
                        for i, t in enumerate(times):
                            assert schedule(q, w, (typ + i) % w, quota if i == 0 else q, t)
                        assert all(sum(times[:i]) < age for i in range(len(times)))
                        count += 1
    return count


def initial(g, m, q, w):
    n = 2 * max(2, m, (g + 1) // 2)
    G = nx.cycle_graph(n)
    for v in G:
        G.nodes[v].update(born=0, typ=0, quota=q, label=min(v, n-v), initdeg=2)
    return G


def selected(G, q, w, t):
    return {v for v, d in G.nodes(data=True) if schedule(q, w, d['typ'], d['quota'], t-d['born'])}


def amplify(H, q, w, m, g, t):
    """One literal complete-cell amplification; old edges stay unsubdivided."""
    P = sorted(selected(H, q, w, t))
    assert P
    dist = nx.multi_source_dijkstra_path_length(H, P)
    assert max(dist.values()) <= w - 1 and len(dist) == len(H)
    N = t + 2  # previous rank lower bound = t+1
    G = nx.Graph()
    cells = [set() for _ in range(N)]
    bodies, copies, attachments = [], [], []
    sockets = []
    K = max(d['label'] for _, d in H.nodes(data=True))
    L = max(2, 2*m, g, K+m)
    born_here = set()
    child_types = {}

    def new(cell, label=0, old=None):
        v = len(G)
        G.add_node(v)
        cells[cell].add(v)
        if old is None:
            G.nodes[v]['label'] = label
            born_here.add(v)
        else:
            G.nodes[v].update(old)
            G.nodes[v]['label'] += m
        return v

    def path(u, v, cell, terminal=False):
        lu, lv = G.nodes[u]['label'], G.nodes[v]['label']
        if terminal:
            assert lu == 0 and m <= lv <= L
            labels = [max(0, lv-L+j) for j in range(1, L)]
        else:
            assert lu == lv == 0
            labels = [max(0, min(j, 2*m-j)) for j in range(1, L)]
        seq = [u] + [new(cell, lab) for lab in labels] + [v]
        nx.add_path(G, seq)
        if terminal:
            child_types[seq[-2]] = (G.nodes[v]['typ'] + 1) % w
        return set(seq[1:-1])

    for i in range(N):
        sockets.append([new(i) for _ in range(N)])
        for u, v in zip(sockets[-1], sockets[-1][1:]):
            path(u, v, i)
        mp = {v: new(i, old=H.nodes[v]) for v in H}
        G.add_edges_from((mp[u], mp[v]) for u, v in H.edges())
        copies.append(set(mp.values()))
        body = set(mp.values())
        h = (len(P)-1).bit_length()
        # Prefix tree of exactly p leaves of common depth.
        prefix = {'' : new(i)}
        body.add(prefix[''])
        body |= path(sockets[i][0], prefix[''], i)
        for j, p in enumerate(P):
            bits = format(j, f'0{h}b') if h else ''
            for k in range(1, h+1):
                s = bits[:k]
                if s not in prefix:
                    prefix[s] = new(i)
                    body.add(prefix[s])
                    body |= path(prefix[s[:-1]], prefix[s], i)
            leaf = prefix[bits]
            newints = path(leaf, mp[p], i, terminal=True)
            body |= newints
            attachments.append((mp[p], next(v for v in G[mp[p]] if v in newints)))
        bodies.append(body)
    # Each nonmodule socket is used once for a distinct other cell.
    for i in range(N):
        for j in range(i+1, N):
            si = 1 + (j-1 if j > i else j)
            sj = 1 + (i-1 if i > j else i)
            path(sockets[i][si], sockets[j][sj], i)
    for v in born_here:
        d = G.degree(v)
        assert d <= 3
        if v in child_types:
            assert d == 2
            typ, quota = child_types[v], q
        elif d == 3:
            typ, quota = w-1, q-1
        else:
            typ, quota = 0, q
        G.nodes[v].update(born=t, typ=typ, quota=quota, initdeg=d)
    assert len(set.union(*cells)) == len(G) == sum(map(len,cells))
    for v, u in attachments:
        assert G.nodes[u]['typ'] == (G.nodes[v]['typ']+1)%w
    for v,d in G.nodes(data=True):
        used = sum(schedule(q,w,d['typ'],d['quota'],s-d['born']) for s in range(d['born']+1,t+1))
        assert G.degree(v) == d['initdeg']+used <= q+2
    assert nx.is_connected(G)
    assert max(nx.core_number(G).values()) <= 2
    for u,v in G.edges():
        assert abs(G.nodes[u]['label']-G.nodes[v]['label']) <= 1
    return G,cells,bodies,copies,sockets,L


def finite_checks():
    rng = random.Random(7202)
    captures = windows = damages = total = 0
    cases = [(2,2,1,3,2),(3,2,2,4,2),(2,3,3,5,2),(4,4,1,3,2)]
    for q,w,m,g,T in cases:
        G = initial(g,m,q,w)
        for t in range(1,T+1):
            old = G
            G,cells,bodies,copies,sockets,L = amplify(old,q,w,m,g,t)
            total += len(G)
            labels = nx.get_node_attributes(G,'label')
            for j in range(max(labels.values())+1):
                W = G.subgraph(v for v in G if j <= labels[v] < j+m)
                assert not len(W) or nx.is_forest(W)
                windows += 1
            # Delete arbitrary vertices, leaving at least two entire clean cells.
            for _ in range(12):
                Z = set(rng.sample(list(G), rng.randrange(min(t+1, len(cells)-1))))
                intact = [i for i,C in enumerate(cells) if not C & Z]
                X = G.subgraph(set(G)-Z)
                C = nx.node_connected_component(X, sockets[intact[0]][0])
                assert all(cells[i] <= C for i in intact)
                damages += 1
                for i in intact[:2]:
                    ext = sorted(C-bodies[i])
                    for root in rng.sample(ext, min(2,len(ext))):
                        d = nx.single_source_shortest_path_length(X,root)
                        D = min(d[v] for v in copies[i])
                        assert max(d[v] for v in copies[i]) < D+w
                        for width in [w,w+1]:
                            W = X.subgraph(v for v,dist in d.items() if D <= dist < D+width)
                            assert nx.node_connected_component(W,next(iter(copies[i]))) == copies[i]
                            captures += 1
            # Actual next round domination, independently of the algebraic proof.
            P = selected(G,q,w,t+1)
            assert P and max(nx.multi_source_dijkstra_path_length(G,P).values()) < w
    return total, windows, damages, captures


if __name__ == '__main__':
    print('radix age certificates:', arithmetic())
    print('actual vertex sum / forest windows / damage states / captures:', finite_checks())
