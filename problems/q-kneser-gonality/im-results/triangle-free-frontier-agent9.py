#!/usr/bin/env python3
"""Exact graph and fixed-core checks for triangle-free-frontier-agent9.md."""
from itertools import combinations, permutations, product
from collections import Counter

HIGH = tuple((i, i+1) for i in range(0, 10, 2))
FIXED = ((1, 2), (1, 4))
POSSIBLE = [(i, j) for i, j in combinations(range(2, 10), 2) if i//2 != j//2]

def perfect_matching(adjacency, vertices):
    if not vertices:
        return True
    a = min(vertices)
    return any(perfect_matching(adjacency, vertices - {a, b})
               for b in adjacency[a] & vertices)

def canonical(low):
    best = None
    for order in permutations(range(1, 5)):
        for flip in product(range(2), repeat=4):
            p = [0, 1] + [2*order[i] + (j ^ flip[i])
                          for i in range(4) for j in range(2)]
            key = tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in low))
            if best is None or key < best:
                best = key
    return best

def graph_check():
    counts = Counter()
    orbits = set()
    for tail in combinations(POSSIBLE, 5):
        low = FIXED + tail
        d = Counter(x//2 for edge in low for x in edge)
        if [d[i] for i in range(5)] != [2, 3, 3, 3, 3]:
            continue
        counts['degree'] += 1
        adj = [set() for _ in range(10)]
        for a, b in HIGH + low:
            adj[a].add(b); adj[b].add(a)
        if any(adj[a] & adj[b] for a, b in HIGH + low):
            continue
        counts['triangle_free'] += 1
        for a, b in HIGH:
            V = set(range(10)) - {a, b} - adj[a] - adj[b]
            if a and 0 not in V:
                break
            if not perfect_matching(adj, V - ({0} if a else set())):
                break
        else:
            counts['matching'] += 1
            orbits.add(canonical(low))
    assert counts == {'degree': 2104, 'triangle_free': 1008, 'matching': 48}, counts
    assert len(orbits) == 5, orbits
    print(dict(counts), 'orbits', len(orbits))
    for graph in sorted(orbits):
        print(graph)

CORE = [(1,2,4,8),(1,2,4,16),(25,49,66,132),(25,48,66,132),
        (26,36,67,150),(26,36,67,148),(27,53,65,146),(27,54,65,145),
        (28,38,87,133),(28,38,83,133),(29,55,85,129),(29,50,80,129),
        (30,34,84,147),(30,34,82,149),(31,51,86,151),(31,52,81,144)]

def mask(basis):
    v = [0]
    for x in basis:
        assert x not in v
        v += [x ^ y for y in v]
    assert len(v) == 16
    return sum(1 << x for x in v[1:])

def rref_spaces():
    for piv in combinations(range(8), 4):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, 8) if j not in piv]
        for x in range(1 << len(free)):
            b = [1 << p for p in piv]
            for k, (i, j) in enumerate(free):
                b[i] |= (x >> k & 1) << j
            yield mask(b)

def core_check():
    core = tuple(map(mask, CORE))
    assert len(set(core)) == 16
    assert sum(bool(a & b) for a, b in combinations(core, 2)) == 8
    all_spaces = set(rref_spaces())
    assert len(all_spaces) == 200787 and set(core) <= all_spaces
    costs = Counter()
    zero, four = [], []
    for a in all_spaces - set(core):
        c = sum(bool(a & b) for b in core)
        costs[c] += 1
        if c == 0: zero.append(a)
        if c == 4: four.append(a)
    assert costs == {0:22, 4:280, 6:448, 8:28660, 10:81872,
                     12:71736, 14:16352, 16:1401}, costs
    assert all(a & b for a, b in combinations(zero, 2))
    assert all(a & b for a in zero for b in four)
    print('core cost census', sorted(costs.items()))
    print('zero-neighbour clique and cost-four complete cross join verified')

if __name__ == '__main__':
    graph_check()
    core_check()
