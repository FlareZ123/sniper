#!/usr/bin/env python3
"""Finite diagnostics for the mean-current simple-path routing lemma.
Enumerates labelled orientations and all incoming/outgoing pairings on small
augmented multigraphs.  The analytic involution, not this finite census, proves
all graphs and multiplicities.
"""
from collections import Counter
from itertools import product, permutations

def div(edges, signs, n):
    out = [0] * n
    for (u, v), s in zip(edges, signs):
        out[u] += s
        out[v] -= s
    return tuple(out)

def pairing_configurations(edges, signs, n):
    inc = [[] for _ in range(n)]
    out = [[] for _ in range(n)]
    for k, ((u, v), s) in enumerate(zip(edges, signs)):
        if s < 0:
            u, v = v, u
        out[u].append(k)
        inc[v].append(k)
    assert all(len(inc[i]) == len(out[i]) for i in range(n))
    for choices in product(*(permutations(x) for x in out)):
        succ = [None] * len(edges)
        for incoming, outgoing in zip(inc, choices):
            for i, j in zip(incoming, outgoing):
                succ[i] = j
        yield tuple(succ)

def erase_path(edges, signs, segment):
    if not segment:
        return [], []
    directed = [edges[i] if signs[i] == 1 else edges[i][::-1] for i in segment]
    vertices = [directed[0][0]] + [v for _, v in directed]
    assert all(directed[i][1] == directed[i + 1][0] for i in range(len(directed)-1))
    kept, erased = [], []
    start = 0
    while True:
        end = max(i for i in range(start, len(vertices)) if vertices[i] == vertices[start])
        erased.append(segment[start:end])
        if end == len(segment):
            break
        kept.append(segment[end])
        start = end + 1
    skel = [vertices[0]] + [edges[i][1] if signs[i] == 1 else edges[i][0] for i in kept]
    assert len(set(skel)) == len(skel)
    assert skel[-1] == vertices[-1]
    return kept, erased

def vectors(edges, signs, labels):
    c = Counter()
    for i in labels:
        c[edges[i]] += signs[i]
    return c

def check(n, originals, artificial):
    m = len(originals)
    edges = originals + [edge for edge, _ in artificial]
    asgn = tuple(s for _, s in artificial)
    d = tuple(-x for x in div([edge for edge, _ in artificial], asgn, n))
    sums, routed = Counter(), Counter()
    configs = loops = nontrivial_excursions = reversals = 0
    for sgn in product((-1, 1), repeat=m):
        if div(originals, sgn, n) != d:
            continue
        signs = sgn + asgn
        for succ in pairing_configurations(edges, signs, n):
            configs += 1
            sums.update(vectors(edges, signs, range(m)))
            used = set()
            for a in range(m, len(edges)):
                seg = []
                e = succ[a]
                while e < m:
                    assert e not in used
                    used.add(e)
                    seg.append(e)
                    e = succ[e]
                kept, erased = erase_path(edges, signs, seg)
                routed.update(vectors(edges, signs, kept))
                for ex in erased:
                    if not ex:
                        continue
                    nontrivial_excursions += 1
                    pred = a if ex[0] == seg[0] else seg[seg.index(ex[0])-1]
                    nxt = succ[ex[-1]]
                    new_signs = list(signs)
                    new_succ = list(succ)
                    for i in ex:
                        new_signs[i] *= -1
                    new_succ[pred] = ex[-1]
                    for i, j in zip(ex[::-1], ex[-2::-1]):
                        new_succ[i] = j
                    new_succ[ex[0]] = nxt
                    assert div(edges, new_signs, n) == (0,) * n
                    for i, j in enumerate(new_succ):
                        u, v = edges[i] if new_signs[i] == 1 else edges[i][::-1]
                        w, z = edges[j] if new_signs[j] == 1 else edges[j][::-1]
                        assert v == w
                    seg2 = []
                    e2 = new_succ[a]
                    while e2 < m:
                        seg2.append(e2)
                        e2 = new_succ[e2]
                    kept2, erased2 = erase_path(edges, new_signs, seg2)
                    assert kept2 == kept
                    assert erased2[erased.index(ex)] == ex[::-1]
                    assert e2 == e
                    reversals += 1
            if len(used) < m:
                loops += 1
    assert configs > 0, (n, originals, artificial, d)
    assert sums == routed, (sums, routed)
    assert all(abs(sums[e]) <= configs * len(artificial) for e in set(originals))
    return configs, loops, nontrivial_excursions, reversals

def main():
    cases = [
        (2, [(0,1)]*5, [((0,1),-1)]),
        (3, [(0,1)]*3+[(1,2)]*2+[(0,2)]*2, [((0,1),-1)]),
        (3, [(0,1)]*2+[(1,2)]*2+[(0,2)]*2, [((0,1),-1)]*2),
        (4, [(0,1),(1,2),(2,3),(0,3),(0,2),(1,3)], [((0,2),-1),((1,3),-1)]),
        (4, [(0,1),(1,2),(2,3),(0,3),(0,2),(1,3)], [((0,1),-1),((2,3),-1)]),
        (4, [(0,1),(1,2),(2,3),(0,3)]*2, []),
        (4, [(0,1),(1,2),(2,3),(0,3)]*2, [((0,2),-1)]*2),
        (4, [(0,1)]*2+[(1,2)]*2+[(2,3)]*2+[(0,3)]*2+[(0,2),(1,3)], [((0,1),-1),((2,3),-1)]),
    ]
    total = [0]*4
    for i, (n, orig, extra) in enumerate(cases, 1):
        result = check(n, orig, extra)
        print(i, result)
        total = [a+b for a,b in zip(total,result)]
    print('PASS: configurations, with free loops, nonempty excursions, exact reversals =', tuple(total))

if __name__ == '__main__':
    main()
