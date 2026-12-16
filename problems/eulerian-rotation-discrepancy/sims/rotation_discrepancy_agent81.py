"""Linear construction and optimum-one test, with deterministic regression.
Dart 2e is the first endpoint of edge e, 2e+1 the second.
Loops and parallel edges allowed. Rotation lists contain distinct darts.
"""
from collections import deque
from random import Random
from itertools import product


def construct(edges, rotation, optimum=True):
    n, m = len(rotation), len(edges)
    vertex = [-1] * (2*m)
    position = [-1] * (2*m)
    pair = [-1] * (2*m)
    for u, order in enumerate(rotation):
        assert len(order) % 2 == 0
        for i, d in enumerate(order):
            assert vertex[d] == -1
            vertex[d] = u
            position[d] = i
            pair[d] = order[i ^ 1]
    assert all(vertex[2*e] == u and vertex[2*e+1] == v
               for e, (u, v) in enumerate(edges))
    # Optimum 1 iff the vertex phases satisfy edge parity equations.
    phase = [-1]*n
    feasible = True
    for s in range(n):
        if phase[s] >= 0:
            continue
        phase[s] = 0
        q = deque([s])
        while q:
            u = q.popleft()
            for d in rotation[u]:
                v = vertex[d ^ 1]
                want = phase[u] ^ 1 ^ (position[d] & 1) ^ (position[d ^ 1] & 1)
                if phase[v] < 0:
                    phase[v] = want
                    q.append(v)
                elif phase[v] != want:
                    feasible = False
    if optimum and feasible:
        sign = [phase[vertex[d]] ^ (position[d] & 1) for d in range(2*m)]
    else:
        # Bipartition the union of the local and edge matchings.
        sign = [-1]*(2*m)
        for d in range(2*m):
            if sign[d] >= 0:
                continue
            sign[d] = 0
            q = deque([d])
            while q:
                x = q.popleft()
                for y in (x ^ 1, pair[x]):
                    if sign[y] < 0:
                        sign[y] = sign[x] ^ 1
                        q.append(y)
                    else:
                        assert sign[y] != sign[x]
    out = [[] for _ in range(n)]
    for e in range(m):
        d = 2*e + sign[2*e]
        assert sign[d] == 0 and sign[d ^ 1] == 1
        out[vertex[d]].append(d)
    if not m:
        return sign, [], 0
    # Hierholzer: the directed Euler tour need not follow the local pairs.
    stack = [(next(u for u in range(n) if out[u]), None)]
    reverse_tour = []
    while stack:
        u, incoming = stack[-1]
        if out[u]:
            d = out[u].pop()
            stack.append((vertex[d ^ 1], d))
        else:
            stack.pop()
            if incoming is not None:
                reverse_tour.append(incoming)
    tour = reverse_tour[::-1]
    assert len(tour) == m, 'input must have connected nonisolated support'
    return sign, tour, 1 if optimum and feasible else 2


def discrepancy(sign, rotation):
    bound = 0
    for order in rotation:
        for i in range(len(order)):
            total = 0
            for j in range(len(order)):
                total += 1-2*sign[order[(i+j) % len(order)]]
                bound = max(bound, abs(total))
    return bound


def verify(edges, rotation, sign, tour, target):
    v = [u for e in edges for u in e]
    assert sorted(d//2 for d in tour) == list(range(len(edges)))
    assert all(sign[d] == 0 and sign[d^1] == 1 for d in tour)
    assert all(v[d^1] == v[e] for d,e in zip(tour, tour[1:]+tour[:1]))
    assert all(sum(sign[d] for d in o)*2 == len(o) for o in rotation)
    assert discrepancy(sign, rotation) <= target


def brute(edges, rotation):
    best = 2
    for bits in product(range(2), repeat=len(edges)):
        sign = [b for x in bits for b in (x, x^1)]
        if all(sum(sign[d] for d in o)*2 == len(o) for o in rotation):
            best = min(best, discrepancy(sign, rotation))
    return best if edges else 0


def rotations(edges, n):
    r = [[] for _ in range(n)]
    for e, (u,v) in enumerate(edges):
        r[u].append(2*e)
        r[v].append(2*e+1)
    return r


def main():
    edges = [(u,v) for u in range(5) for v in range(u+1,5)]
    orders = [[1,3,2,4],[0,3,2,4],[0,3,1,4],[0,1,2,4],[0,1,2,3]]
    r = rotations(edges,5)
    vertex = [u for e in edges for u in e]
    r = [[next(d for d in r[u] if vertex[d^1] == v) for v in orders[u]] for u in range(5)]
    sign,tour,b = construct(edges,r)
    verify(edges,r,sign,tour,b)
    assert b == brute(edges,r) == 2
    rng = Random(810507778)
    exact = 0
    for i in range(3000):
        n = rng.randint(1,10)
        # Union of closed walks, starting with a spanning cycle/walk.
        c = list(range(n)); rng.shuffle(c)
        edges = list(zip(c,c[1:]+c[:1]))
        for _ in range(rng.randrange(5)):
            c = [rng.randrange(n) for _ in range(rng.randint(1,7))]
            edges += list(zip(c,c[1:]+c[:1]))
        r = rotations(edges,n)
        for o in r:
            rng.shuffle(o)
        s,t,b = construct(edges,r)
        verify(edges,r,s,t,b)
        s,t,_ = construct(edges,r,optimum=False)
        verify(edges,r,s,t,2)
        if len(edges) <= 11:
            assert b == brute(edges,r)
            exact += 1
    print('K5 optimum=2; 3000 seeded Eulerian multigraphs checked; exact optimum comparisons:', exact)


if __name__ == '__main__':
    main()
