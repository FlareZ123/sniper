"""Literal standard zero-forcing diagnostics for Critic's smaller fast-join construction."""
from collections import Counter
from itertools import product

def adjacency(v, bipartite):
    return [sum(1 << j for j, (t, y) in enumerate(v)
                if i != j and (not bipartite or s != t)
                and (x & y).bit_count() % 2)
            for i, (s, x) in enumerate(v)]

def step(w, a):
    f = 0
    for i, mask in enumerate(a):
        if not (w >> i & 1):
            z = mask & w
            if z and not (z & (z - 1)):
                f |= z
    return w & ~f

def time(w, a):
    k = 0
    while w:
        u = step(w, a)
        if u == w:
            return -1
        w = u
        k += 1
    return k

def vertices(m, bipartite):
    types = ([(s, x) for s in (0, 1) for x in range(1, 4)]
             if bipartite else [(0, x) for x in range(1, 8)])
    return [t for t, k in zip(types, m) for _ in range(k)]

def census(bipartite):
    k = 6 if bipartite else 7
    tested = 0
    counts = Counter()
    for m in product((1, 2), repeat=k):
        v = vertices(m, bipartite)
        a = adjacency(v, bipartite)
        slow = False
        for w in range(1, 1 << len(v)):
            tested += 1
            if time(w, a) >= 2:
                slow = True
                break
        assert slow == (1 in m), m
        counts[slow] += 1
    print("bipartite" if bipartite else "symmetric", dict(counts), "masks", tested)

if __name__ == "__main__":
    v = vertices((2,) * 6, True)
    a = adjacency(v, True)
    times = Counter()
    maximum = 0
    for w in range(1 << len(v)):
        t = time(w, a)
        times[t] += 1
        if t >= 0:
            maximum = max(maximum, w.bit_count())
    assert times == {-1: 3735, 0: 1, 1: 360}
    assert maximum == 4
    print("12-vertex census", dict(times), "maximum white", maximum)
    census(True)
    census(False)
