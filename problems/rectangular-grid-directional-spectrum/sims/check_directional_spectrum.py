"""Exact attainable (cycle count, horizontal edge count) for grid 2-factors.

Independent transfer enumerator and explicit edge-set construction.
Run: python3 problems/rectangular-grid-directional-spectrum/sims/check_directional_spectrum.py
"""
from functools import lru_cache


def predicted(m, w):
    if w % 2:
        if m % 2:
            return set()
        return {(c, m*w-h) for c, h in predicted(w, m)}
    a, b = m//2, w//2
    return {(c, 2*c+4*k)
            for c in range(1, a*b+1)
            for k in range(max(0, b-c), min(a*b-c, a*(b-1))+1)}


@lru_cache(None)
def transitions(m, incoming, pairing):
    """Previous paths are contracted to edges; retain full connectivity."""
    result = []
    for vert in range(1 << (m-1)):
        outgoing = 0
        for y in range(m):
            d = ((incoming >> y) & 1)
            if y:
                d += (vert >> (y-1)) & 1
            if y+1 < m:
                d += (vert >> y) & 1
            if d not in (1, 2):
                break
            if d == 1:
                outgoing |= 1 << y
        else:
            parents = list(range(m))

            def root(x):
                while parents[x] != x:
                    x = parents[x]
                return x

            def join(x, y):
                parents[root(x)] = root(y)

            for x, y in pairing:
                join(x, y)
            for y in range(m-1):
                if (vert >> y) & 1:
                    join(y, y+1)
            groups = {root(y): [] for y in range(m)}
            for y in range(m):
                if (outgoing >> y) & 1:
                    groups[root(y)].append(y)
            assert all(len(g) in (0, 2) for g in groups.values())
            new_pairs = tuple(sorted(tuple(g) for g in groups.values() if g))
            closed = sum(not g for g in groups.values())
            result.append((outgoing, new_pairs, closed, outgoing.bit_count()))
    return tuple(result)


def transfer_spectra(m, max_w):
    """No filtering by conjectured bounds or evenness."""
    states = {(0, (), 0, 0)}
    for w in range(1, max_w+1):
        next_states = set()
        for incoming, pairing, c, h in states:
            for outgoing, new_pairs, added_c, added_h in transitions(m, incoming, pairing):
                next_states.add((outgoing, new_pairs, c+added_c, h+added_h))
        states = next_states
        if w >= 2:
            yield w, {(c, h) for outgoing, pairing, c, h in states if outgoing == 0}


def edge(x, y):
    return tuple(sorted((x, y)))


def construct(m, w, c, h):
    assert w % 2 == 0
    a, b = m//2, w//2
    k = (h-2*c)//4
    kp = max(k, b-1)
    assert kp <= min(k+c-1, a*(b-1))
    optional = kp-(b-1)
    horizontal, vertical = [], []
    for i in range(a):
        for j in range(b):
            if j and (not i or optional):
                horizontal.append((i, j))
                if i:
                    optional -= 1
            elif i:
                vertical.append((i, j))
    assert optional == 0
    E = set()
    for i in range(a):
        for j in range(b):
            p, q, r, s = ((2*j, 2*i), (2*j+1, 2*i),
                          (2*j+1, 2*i+1), (2*j, 2*i+1))
            E.update((edge(p, q), edge(q, r), edge(r, s), edge(s, p)))
    for i, j in horizontal[:k]:
        x, y = 2*j, 2*i
        E.remove(edge((x-1, y), (x-1, y+1)))
        E.remove(edge((x, y), (x, y+1)))
        E.update((edge((x-1, y), (x, y)), edge((x-1, y+1), (x, y+1))))
    for i, j in vertical[:a*b-c-k]:
        x, y = 2*j, 2*i
        E.remove(edge((x, y-1), (x+1, y-1)))
        E.remove(edge((x, y), (x+1, y)))
        E.update((edge((x, y-1), (x, y)), edge((x+1, y-1), (x+1, y))))
    if m % 2:
        for j in range(b):
            x, y = 2*j, m-2
            E.remove(edge((x, y), (x+1, y)))
            E.update((edge((x, y), (x, y+1)),
                      edge((x, y+1), (x+1, y+1)),
                      edge((x+1, y+1), (x+1, y))))
    return E


def inspect(m, w, E):
    adj = {(x, y): [] for x in range(w) for y in range(m)}
    for p, q in E:
        assert abs(p[0]-q[0])+abs(p[1]-q[1]) == 1
        adj[p].append(q)
        adj[q].append(p)
    assert all(len(neigh) == 2 for neigh in adj.values())
    remaining = set(adj)
    c = 0
    while remaining:
        c += 1
        stack = [remaining.pop()]
        while stack:
            for q in adj[stack.pop()]:
                if q in remaining:
                    remaining.remove(q)
                    stack.append(q)
    return c, sum(p[1] == q[1] for p, q in E)


def main():
    n = 0
    for m in range(2, 9):
        for w, actual in transfer_spectra(m, 12):
            expect = predicted(m, w)
            assert actual == expect, (m, w, actual-expect, expect-actual)
            n += 1
    print("Independent exact transfer spectra:", n, "rectangles", flush=True)
    total = 0
    for m in range(2, 14):
        for w in range(2, 18, 2):
            for c, h in predicted(m, w):
                E = construct(m, w, c, h)
                assert inspect(m, w, E) == (c, h), (m, w, c, h)
                total += 1
    print("Validated explicit constructions:", total, flush=True)


if __name__ == "__main__":
    main()
