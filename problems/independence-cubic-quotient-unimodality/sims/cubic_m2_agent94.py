#!/usr/bin/env python3
"""Independent exact colored-colex shadows and literal witness clique counts."""
from itertools import combinations, combinations_with_replacement
from math import prod


def shadow(k, limit, r=5):
    # Sorting increasing reversed tuples is exactly colex order.
    faces = sorted((f for f in combinations(range(25), k)
                    if len({v % r for v in f}) == k), key=lambda f: f[::-1])
    assert len(faces) >= limit
    low = {j: set() for j in range(2, k)}
    out = [{j: 0 for j in low}]
    for f in faces[:limit]:
        for j, s in low.items():
            s.update(combinations(f, j))
        out.append({j: len(s) for j, s in low.items()})
    return out

S = {3: shadow(3, 604), 4: shadow(4, 1080), 5: shadow(5, 541)}


def possible(A, cap, strict=False, exact_t=False):
    out = []
    for d in range(int(strict), 2*A+2):
        E = 2*A+1-d
        for c in range(1, cap+1):
            t, u = A+c-2*d, 2*c-d
            if t <= 0 or u <= 0:
                continue
            if (S[5][c][2] <= E and S[5][c][3] <= t and
                S[5][c][4] <= u and S[4][u][2] <= E and
                S[4][u][3] <= t and (not exact_t or S[3][t][2] <= E)):
                out.append((d, c))
    return out


def elem(parts, k):
    return sum(prod(p) for p in combinations(parts, k))


def turan(r, n, k):
    return elem([n//r + (i<n%r) for i in range(r)], k)


def clique_vector(adj):
    """Enumerate all cliques of the literal complement graph, once each."""
    out = [1]+[0]*len(adj)
    def visit(candidates, size):
        while candidates:
            v = min(candidates)
            candidates = candidates-{v}
            out[size+1] += 1
            visit(candidates & adj[v], size+1)
    visit(set(range(len(adj))), 0)
    while out[-1] == 0:
        out.pop()
    return out


def add_part_graph(adj, parts):
    begin = len(adj)
    for size in parts:
        adj.extend(set() for _ in range(size))
    groups = []
    for size in parts:
        groups.append(list(range(begin, begin+size)))
        begin += size
    for a,b in combinations(groups,2):
        for u in a:
            for v in b:
                adj[u].add(v)
                adj[v].add(u)
    return groups


def mul1(p):
    return [a+b for a,b in zip(p+[0], [0]+p)]


def verify():
    assert S[5][514][2] == 128 and S[5][541][2] == 129
    assert possible(62,513) == []
    assert possible(63,513) == [(0,108),(0,324),(0,378)]
    assert possible(64,540,True,True) == [(1,386),(1,387),(1,388)]
    assert all(S[3][448-turan(4,d,2)][2] > 128-d for d in range(1,13))
    assert turan(4,13,2) == 63 and S[3][385-turan(4,12,2)][2] > 103
    assert (turan(5,17,2),turan(5,18,2)) == (115,129)
    assert [p for p in combinations_with_replacement(range(1,19),5)
            if sum(p)==18 and elem(p,2)>=128] == [(2,4,4,4,4),(3,3,3,4,5),(3,3,4,4,4)]
    # Original counterexample and strict negative variants, directly enumerated.
    for parts, iso, q in [([4]*4,81,[1,96,0,256]), ([5]*4,256,[1,275,-125,625]),
                          ([3,4,5,5],96,[1,112,-5,300])]:
        H=[]; add_part_graph(H,parts); H.extend(set() for _ in range(iso))
        assert clique_vector(H) == mul1(q)
        assert sum(x*(-1)**i for i,x in enumerate(q)) != 0
    H=[]; add_part_graph(H,[2,2,3,3,3]); add_part_graph(H,[2,30]); H.extend(set() for _ in range(20))
    assert clique_vector(H) == [1,65,127,171,216,108] == mul1(mul1([1,63,0,108]))
    H=[]; groups=add_part_graph(H,[2,2,3,3,3]); v=len(H)
    neighbors=set(groups[0]+groups[1]+groups[2][:2]+groups[3])
    H.append(neighbors)
    for u in neighbors: H[u].add(v)
    add_part_graph(H,[3,25]); H.extend(set() for _ in range(37))
    assert clique_vector(H) == [1,79,151,201,260,132] == mul1(mul1([1,77,-4,132]))
    print('PASS: independent colex shadows, 65 minimum, 66 strict excluded, 79 strict witness; original literal graphs')

if __name__ == '__main__':
    verify()
