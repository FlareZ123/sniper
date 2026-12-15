#!/usr/bin/env python3
"""Exhaustive NetworkX graph atlas regression for the DRS core/compression theorem.
This verifies every connected unlabeled simple graph of order <=7, all mark
subsets, and all mandatory-projection sets on every cyclic core. It does not
replace the all-orders analytic proof or Presburger quantifier elimination.
"""
import itertools
import networkx as nx

def subsets(v):
    v = tuple(v)
    for mask in range(1 << len(v)):
        yield frozenset(v[i] for i in range(len(v)) if mask >> i & 1)

def distances(g):
    return dict(nx.all_pairs_shortest_path_length(g))

def drs(d, marks):
    marks = tuple(marks)
    if not marks:
        return len(d) <= 1
    r = marks[0]
    signatures = {tuple(d[x][s] - d[x][r] for s in marks[1:]) for x in d}
    return len(signatures) == len(d)

def projection(g, h):
    p = {x:x for x in h}
    outside = set(g) - set(h)
    for component in nx.connected_components(g.subgraph(outside)):
        roots = {y for x in component for y in g[x] if y in h}
        assert len(roots) == 1
        p.update({x:next(iter(roots)) for x in component})
    return p

def threads(h):
    branch = {x for x in h if h.degree(x) != 2}
    if not branch:
        branch = {min(h)}  # one anchor on a pure cycle
    used = set()
    paths = []
    for x in sorted(branch):
        for y in h[x]:
            if frozenset((x,y)) in used:
                continue
            path = [x,y]
            used.add(frozenset((x,y)))
            while path[-1] not in branch:
                z, = [v for v in h[path[-1]] if v != path[-2]]
                assert frozenset((path[-1],z)) not in used
                used.add(frozenset((path[-1],z)))
                path.append(z)
            paths.append(path)
    assert len(used) == h.number_of_edges()
    return branch, paths

def halves(h, d):
    branch, paths = threads(h)
    segments = []
    for path in paths:
        # For odd loop length, ceil(L/2) is not geodesic: split into three.
        # Generic greedy split at floor(L/2), at most three segments.
        L = len(path)-1
        step = max(1, L//2)
        for a in range(0,L,step):
            seg = path[a:min(a+step,L)+1]
            assert all(d[u][v] == j-i for i,u in enumerate(seg) for j,v in enumerate(seg) if i<=j)
            segments.append(seg)
    return branch, segments

def compress(P, branch, segments):
    out = set(P) & branch
    for seg in segments:
        inside = [v for v in seg if v in P]
        if len(inside) <= 3:
            out.update(inside)
        else:
            out.update((inside[0],inside[1],inside[-1]))
    assert out <= set(P)
    return frozenset(out)

def constant(d, x, y, S):
    return len({d[x][s]-d[y][s] for s in S}) <= 1

def main():
    counts = dict(graphs=0, trees=0, cyclic=0, all_sets=0, core_equiv=0,
                  projection_subsets=0, compression_pair_tests=0, optima=0)
    for g in nx.graph_atlas_g():
        if len(g) == 0 or not nx.is_connected(g):
            continue
        counts['graphs'] += 1
        d = distances(g)
        leaves = frozenset(x for x in g if g.degree(x)==1)
        all_mark_sets = list(subsets(g))
        vals = {S:drs(d,S) for S in all_mark_sets}
        counts['all_sets'] += len(vals)
        assert all(not yes or leaves <= S for S,yes in vals.items())
        opt = min(map(len,(S for S,yes in vals.items() if yes)))
        h = nx.k_core(g,k=2)
        if not h:
            counts['trees'] += 1
            assert opt == len(leaves)
            continue
        counts['cyclic'] += 1
        p = projection(g,h)
        hd = distances(h)
        P = frozenset(p[x] for x in leaves)
        core_sets = list(subsets(h))
        for S,yes in vals.items():
            if leaves <= S:
                assert yes == drs(hd,{p[x] for x in S}), (list(g.edges),S)
                counts['core_equiv'] += 1
        predicted = len(leaves) + min(len(X) for X in core_sets if drs(hd,P|X))
        assert predicted == opt
        counts['optima'] += 1
        branch, segments = halves(h,hd)
        # Verify the exact distance-difference equivalence (not just DRS)
        # for every subset of projected marks and every core query pair.
        for M in core_sets:
            R = compress(M,branch,segments)
            counts['projection_subsets'] += 1
            for x,y in itertools.combinations(h,2):
                # Preserve a globally common constant, including across segments.
                assert constant(hd,x,y,M) == constant(hd,x,y,R), (list(h.edges),M,R,x,y)
                counts['compression_pair_tests'] += 1
    print(counts)
    assert counts['graphs'] == 996
    print('PASS: all DRS core reductions and representative projections')
if __name__ == '__main__':
    main()
