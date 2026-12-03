"""Exact schedule and finite minimum-seed diagnostics for the overlap theorem."""
from itertools import combinations
from math import comb


def graph(n, edges):
    a = {v: set() for v in range(n)}
    for u, v in edges:
        a[u].add(v)
        a[v].add(u)
    return a


def components(a, vertices):
    unseen = set(vertices)
    while unseen:
        v = unseen.pop()
        q = [v]
        for u in q:
            for w in a[u] & unseen:
                unseen.remove(w)
                q.append(w)
        yield set(q)


def run(a, seed):
    W = set(a) - set(seed)
    rounds = []
    while W:
        targets = set()
        for C in components(a, W):
            for s in set(a) - W:
                N = a[s] & C
                if len(N) == 1:
                    targets.update(N)
        if not targets:
            return None
        rounds.append(targets)
        W -= targets
    return rounds


def trim(a, T, prefix, c):
    deleted = set().union(*(d for d, s in prefix[:c]))
    return ({v: N - deleted for v, N in a.items() if v not in deleted},
            (T - deleted) | {s for d, s in prefix[:c]})


def low(k):
    p = k - 2
    S = set(range(k))
    z, w = p, p + 1
    a = graph(k, list(combinations(range(p), 2)) + [(z, w)])
    T, prefix = set(), []

    def edge(u, v):
        a[u].add(v)
        a[v].add(u)

    def block(attachments, cycle=False):
        vs = []
        for A in attachments:
            v = len(a)
            a[v] = set()
            vs.append(v)
            for s in [A] if isinstance(A, int) else A:
                edge(s, v)
        for u, v in zip(vs, vs[1:]):
            edge(u, v)
        if cycle:
            edge(vs[0], vs[-1])
        return vs

    h = block([0])
    T.add(h[0])
    prefix.append((set(h), 0))
    for i in range(p - 1):
        P = block([i, *range(i), i + 1])
        T.add(P[0])
        prefix.append((set(P), i + 1))
    Q = block([p - 1, *range(1, p - 1), [0, z, w]])
    T.add(Q[0])
    block([0, *range(2, p), [1, z, w]])
    Q = block([[0, z, w], 1, *range(3, p), [2, z, w]], cycle=True)
    T.add(Q[0])
    for i in range(2, p - 1):
        block([i, *range(i + 2, p), [i + 1, z, w]])
    block([p - 1, z])
    block([w])
    return a, S, T, prefix


def high(k):
    m, e, s = k - 3, k - 2, k - 1
    S, A, D = set(range(k)), list(range(k, 2*k)), list(range(2*k, 3*k-1))
    a = graph(3*k-1, list(combinations(range(k-1), 2)) + [(s, e)])

    def edge(u, v):
        a[u].add(v)
        a[v].add(u)

    for i, v in enumerate(A):
        edge(i, v)
    for i, v in enumerate(D):
        edge(i, v)
    edge(s, D[m])
    edge(s, D[-1])
    init, other = (A, D) if m % 2 else (D, A)
    T = (S - {s}) | {init[0]}
    edge(init[0], init[1])
    if m:
        edge(init[0], init[2])
    edge(other[0], other[1])
    order = [other[0]]
    for i in range(1, m+1):
        first, second = (other, init) if i % 2 else (init, other)
        order.extend([first[i], second[i]])
        edge(first[i], first[i+1])
        edge(second[i], second[i+1])
        if i < m:
            edge(first[i], first[i+2])
    edge(A[-2], A[-1])
    order.extend([A[-2], A[-1], s, D[-1]])
    return a, S, T, order


def verify(a, S, T, k, c, n, exhaustive=False, order=None):
    assert len(a) == n and len(S) == len(T) == k and len(S & T) == c
    assert len(list(components(a, a))) == 1
    assert run(a, S) == [set(a)-S]
    slow = run(a, T)
    assert slow is not None and len(slow) == n-k and all(len(r)==1 for r in slow)
    if order is not None:
        assert slow == [{v} for v in order]
    if exhaustive:
        for U in combinations(a, k-1):
            assert run(a, U) is None, (k, c, U)
        return comb(n, k-1)
    return 0


def main():
    count = 0
    low_count = 0
    for k in range(6, 15):
        a, S, T, P = low(k)
        for c in range(k-1):
            b, U = trim(a, T, P, c)
            verify(b, S, U, k, c, k*k-k+3-comb(c+1, 2))
            low_count += 1
    for k in range(3, 60):
        a, S, T, order = high(k)
        count += verify(a, S, T, k, k-1, 3*k-1, k<=7, order)
    cases = [
        (3, 11, [(0,5),(0,8),(0,9),(1,2),(1,4),(1,6),(1,9),(2,3),(2,4),(2,7),(2,10),(4,9),(5,7),(6,7),(8,10)], {3,9,10}, [({3},2)]),
        (4, 17, [(0,1),(0,10),(0,13),(0,15),(1,7),(1,10),(1,11),(2,4),(2,5),(2,8),(2,11),(2,14),(3,6),(3,9),(3,12),(3,16),(5,6),(7,8),(7,9),(8,9),(9,15),(10,11),(11,12),(13,14),(14,16)], {4,5,15,16}, [({4},2),({5,6},3)]),
        (5, 24, [(0,14),(0,19),(0,22),(1,2),(1,11),(1,12),(1,15),(2,5),(2,6),(2,9),(2,11),(2,16),(2,20),(3,7),(3,8),(3,12),(3,17),(3,21),(4,10),(4,13),(4,18),(4,23),(6,7),(8,9),(9,10),(11,12),(12,13),(12,22),(13,22),(14,18),(15,16),(16,17),(16,18),(17,18),(19,20),(20,21),(21,23)], {5,6,8,22,23}, [({5},2),({6,7},3),({8,9,10},4)])]
    for k, n, edges, T, P in cases:
        a, S = graph(n, edges), set(range(k))
        for c in range(len(P)+1):
            b, U = trim(a, T, P, c)
            if k==5 and c==3:
                b[0].add(2)
                b[2].add(0)
            count += verify(b, S, U, k, c, n-comb(c+1,2), True)
    count += verify(graph(5,[(0,1),(0,3),(0,4),(1,2),(2,3),(3,4)]), {0,3},{0,1},2,1,5,True)
    print(f'PASS: {low_count} trimmed family schedules, 57 high-overlap schedules, 10 small overlap schedules, {count} smaller seeds.')


if __name__ == '__main__':
    main()
