#!/usr/bin/env python3
"""Finite diagnostics for the capped-corner lemma; not a proof of the theorem."""
from itertools import product
import networkx as nx


def components(vertices, edges):
    g = {v: [] for v in vertices}
    for i, j in edges:
        g[i].append(j)
        g[j].append(i)
    unseen = set(vertices)
    while unseen:
        v = unseen.pop()
        stack = [v]
        block = {v}
        while stack:
            for w in g[stack.pop()]:
                if w in unseen:
                    unseen.remove(w)
                    block.add(w)
                    stack.append(w)
        yield block, g


def reducing_path(block, g, word):
    """Shortest low-component path with two cubic endpoints."""
    best = None
    for v in block:
        if word[v] != 3:
            continue
        seen = {v}
        queue = [(v, 1)]
        for u, count in queue:
            for w in g[u]:
                if w in seen:
                    continue
                if word[w] == 3:
                    best = count + 1 if best is None else min(best, count + 1)
                seen.add(w)
                queue.append((w, count + 1))
    return best


def check_words(max_n=7):
    tests = admissible = exceptional = 0
    for n in range(3, max_n + 1):
        cyc = [(i, (i + 1) % n) for i in range(n)]
        for word in product((0, 3, 4, 5), repeat=n):
            selected = {i for i in range(n) if word[i]}
            low = {i for i in selected if word[i] < 5}
            high = selected - low
            possible = [(i,j) for i,j in cyc if i in selected and j in selected]
            for mask in range(1 << len(possible)):
                edges = [e for j,e in enumerate(possible) if mask >> j & 1]
                low_edges = [(i,j) for i,j in edges if i in low and j in low]
                high_degrees = sum((i in high) + (j in high) for i,j in edges)
                high_high = sum(i in high and j in high for i,j in edges)
                missing = 2 * len(high) - high_degrees
                assert len(edges) == len(low_edges) + 2*len(high) - missing - high_high
                q4 = sum(word[v] == 4 for v in selected)
                # A shortest path between cubics has quartic interiors.
                # A full low cycle with one cubic gives the cyclic reduction.
                reductions = []
                for block, g in components(low, low_edges):
                    p = reducing_path(block, g, word)
                    if p is not None:
                        reductions.append(p)
                    if all(len(g[v]) == 2 for v in block) and sum(word[v] == 3 for v in block) == 1:
                        reductions.append(len(block))
                for k in (len(selected), len(selected)+1):
                    if k == 0:
                        continue
                    tests += 1
                    if any(t < k for t in reductions):
                        continue
                    admissible += 1
                    eps = max(0, len(low_edges)-q4)
                    assert eps <= 1
                    if eps:
                        exceptional += 1
                        assert len(selected) == k and not high and k in reductions
                    assert len(edges) <= q4 + 2*len(high) - missing - high_high + eps
    return tests, admissible, exceptional


def lift_cycle(l, O):
    G = nx.Graph()
    G.add_nodes_from(range(l))
    for i in range(l):
        j = (i+1)%l
        if i in O:
            G.add_edge(i,j)
        else:
            G.add_edge(i, ('S', i))
            G.add_edge(('S', i), j)
    return G


def check_faces():
    # O indices denote edge i -> i+1. Patterns are cyclic representatives
    # (rotation/reflection is isomorphic). Enumerate admissible target choices.
    # Attach extra targets to non-targets to test the entire O branch.
    patterns = [(4,set(),set(range(4))), (5,set(),set(range(5))),
                (5,{0},{0,1,3}), (5,{0,1},{3,4}), (5,{0,2},{0,3})]
    tested = 0
    for l,O,eligible in patterns:
        for bits in product((0,1), repeat=l):
            T = {i for i,b in enumerate(bits) if b}
            if any(i not in O and (i not in T or (i+1)%l not in T) for i in range(l)):
                continue
            if any(i in O and i not in T and (i+1)%l not in T for i in range(l)):
                continue
            if any(sum(j in T and ((i-j)%l in (1,l-1)) and ((min(i,j) if abs(i-j)==1 else l-1) in O) for j in T) > 1 for i in T):
                continue
            G = lift_cycle(l,O)
            for i in set(range(l))-T:
                for j in range(3):
                    leaf=('leaf',i,j)
                    G.add_edge(i,leaf)
                    T.add(leaf)
            for u in eligible:
                v,w=(u-1)%l,(u+1)%l
                assert {u,v,w} <= T
                assert nx.shortest_path_length(G,v,w) >= 3
                z,t=(u-2)%l,(u+2)%l
                def slot(p,q):
                    if G.has_edge(p,q):
                        return {q,*G.neighbors(q)} & T
                    return {q} & T
                needed=slot(v,z)|slot(w,t)
                assert any(needed <= ({c,*G.neighbors(c)} & T) for c in G)
                tested += 1
    return tested


if __name__ == '__main__':
    print('face-pattern tests:',check_faces())
    print('word tests, admissible cases, exhausted exceptions:',check_words())
