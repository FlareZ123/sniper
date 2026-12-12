#!/usr/bin/env python3
"""Exact finite witness for sharpness of the width-four 4/8/16 bound."""
from itertools import combinations

ADJ = [
    [3,4,5], [4,7,8], [6,19,21], [0,4,6], [0,1,3], [0,14,16],
    [2,3,7], [1,6,8], [1,7,10], [10,11,12], [8,9,11], [9,10,13],
    [9,14,15], [11,14,17], [5,12,13], [12,17,18], [5,26,28],
    [13,15,19], [15,21,23], [2,17,20], [19,23,25], [2,18,22],
    [21,33,35], [18,20,24], [23,26,27], [20,26,29], [16,24,25],
    [24,29,30], [16,34,35], [25,27,30], [27,29,32], [32,33,34],
    [30,31,33], [22,31,32], [28,31,35], [22,28,34],
]
PARTS = [
    [0,5,14,16,20,24,25,26,27,28,29,30,31,32,33,34],
    [1,4,7,8,9,10], [2,3,6,18,21,22,23,35], [11,13,17,19], [12,15],
]
C16 = [18,21,22,35,28,34,31,33,32,30,27,29,25,26,24,23]

def connected(vertices):
    vertices = set(vertices)
    if not vertices:
        return False
    stack = [min(vertices)]
    seen = set(stack)
    while stack:
        u = stack.pop()
        for v in ADJ[u]:
            if v in vertices and v not in seen:
                seen.add(v)
                stack.append(v)
    return seen == vertices

def count_cycles(k):
    # Each unoriented simple cycle has a unique minimum vertex and exactly
    # one orientation with second vertex smaller than its final vertex.
    def visit(path):
        if len(path) == k:
            return int(path[0] in ADJ[path[-1]] and path[1] < path[-1])
        return sum(visit(path + [v]) for v in ADJ[path[-1]]
                   if v > path[0] and v not in path)
    return sum(visit([u]) for u in range(len(ADJ)))

def main():
    n = len(ADJ)
    V = set(range(n))
    assert n == 36
    assert all(len(a) == len(set(a)) == 3 and set(a) <= V and u not in a
               for u,a in enumerate(ADJ))
    assert all(u in ADJ[v] for u,a in enumerate(ADJ) for v in a)
    cuts = 0
    for k in range(3):
        for deleted in combinations(V,k):
            assert connected(V-set(deleted))
            cuts += 1
    live = [sum(any(v >= k for v in ADJ[u]) for u in range(k))
            for k in range(n+1)]
    assert max(live) == 4
    assert sorted(v for p in PARTS for v in p) == list(range(n))
    assert all(connected(p) for p in PARTS)
    assert all(any(v in ADJ[u] for u in A for v in B)
               for A,B in combinations(PARTS,2))
    assert len(C16) == len(set(C16)) == 16
    assert all(v in ADJ[u] for u,v in zip(C16,C16[1:]+C16[:1]))
    counts = [count_cycles(k) for k in (4,8,16)]
    assert counts == [0,0,323]
    print('n=36, cubic, 3-connected: PASS', cuts, 'deletion sets')
    print('pathwidth upper=4; K5 minor lower=4: PASS')
    print('cycle counts C4,C8,C16:', counts)
    print('live sequence:', live)

if __name__ == '__main__':
    main()
