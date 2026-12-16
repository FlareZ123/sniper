"""Independent inverse-trimming certificate (no original solver imported).
Trees are None (leaf) or (left,right); a forest has implicit trailing leaves.
Run: python3 inverse_trim_agent1.py
"""
from functools import lru_cache
from collections import defaultdict


def canon(f):
    f = list(f)
    while f and f[-1] is None:
        f.pop()
    return tuple(f)


def leaves(t):
    return 1 if t is None else leaves(t[0]) + leaves(t[1])


def from_code(c):
    f = [None]
    for k in reversed(c):
        t = None
        for _ in range(k):
            right = f.pop(0) if f else None
            t = (t, right)
        f.insert(0, t)
    return canon(f)


def code(f, width=8):
    counts = defaultdict(int)
    def walk(t, i):
        if t is None:
            return i + 1
        counts[i] += 1
        return walk(t[1], walk(t[0], i))
    i = 1
    for t in f:
        i = walk(t, i)
    return tuple(counts[i] for i in range(1, max(width, i - 1) + 1))


def cherries(f):
    result = []
    def walk(t, i):
        if t is None:
            return i + 1
        if t == (None, None):
            result.append(i)
        return walk(t[1], walk(t[0], i))
    i = 1
    for t in f:
        i = walk(t, i)
    return tuple(result)


def split(f, j):
    assert j >= 1
    f = list(f)
    while sum(map(leaves, f)) < j:
        f.append(None)
    def walk(t, i):
        if t is None:
            return ((None, None) if i == j else None), i + 1
        a, k = walk(t[0], i)
        b, k = walk(t[1], k)
        return (a, b), k
    i = 1
    for k, t in enumerate(f):
        f[k], i = walk(t, i)
    return canon(f)


def trim(f, j):
    assert j in cherries(f)
    def walk(t, i):
        if t is None:
            return None, i + 1
        if t == (None, None) and i == j:
            return None, i + 2
        a, k = walk(t[0], i)
        b, k = walk(t[1], k)
        return (a, b), k
    i = 1
    out = []
    for t in f:
        u, i = walk(t, i)
        out.append(u)
    return canon(out)


@lru_cache(None)
def inverse_restrict(h, i):
    # Coefficient of P_h in R_i P_f is positive exactly for f in this set.
    if not h:
        return frozenset({()})
    j = max(cherries(h))
    g = trim(h, j)
    if i > j + 1:
        return frozenset(split(f, j) for f in inverse_restrict(g, i - 1))
    if i <= j:
        return frozenset(split(f, j + 1) for f in inverse_restrict(g, i))
    return (frozenset(split(f, j) for f in inverse_restrict(g, j + 1)) |
            frozenset(split(f, j + 1) for f in inverse_restrict(g, j)))


@lru_cache(None)
def down(g):
    if not g:
        return frozenset()
    j = max(cherries(g))
    h = trim(g, j)
    return frozenset(split(f, j) for f in down(h)) | inverse_restrict(h, j)


def fmt(f):
    return ''.join(map(str, code(f)))


def connected_components(edges):
    graph = defaultdict(set)
    for a, b in edges:
        graph[a].add(b)
        graph[b].add(a)
    remaining = set(graph)
    comps = []
    while remaining:
        v = remaining.pop()
        stack = [v]
        comp = {v}
        while stack:
            v = stack.pop()
            for w in graph[v] & remaining:
                remaining.remove(w)
                stack.append(w)
                comp.add(w)
        comps.append(comp)
    return sorted(map(sorted, comps))


def main():
    x = from_code((0,1,0,1,1,0,1))
    y = from_code((1,2,3,1))
    assert fmt(x) == '01011010' and fmt(y) == '12310000'
    assert cherries(y) == (4,)
    rows = {}
    edges = set()
    for b in down(y):
        a_set = {a for a in down(b) if x in down(a)}
        rows[fmt(b)] = sorted(map(fmt, a_set))
        edges.update((fmt(a), fmt(b)) for a in a_set)
    for b, a in sorted(rows.items()):
        print(b, ' '.join(a) or '-')
    comps = connected_components(edges)
    assert len(rows) == 30
    assert len(edges) == 16
    assert sorted(map(len, comps)) == [7,7]
    assert comps == [
        ['01013000','02020010','02040000','02101010','02103000','02210010','02300010'],
        ['01022000','01120010','01201010','01230000','01302000','11210010','11300010'],
    ]
    print('components', comps)
    # Verify a finite sample of the all-rank right-cherry extension.
    h = y
    for _ in range(8):
        j, = cherries(h)
        g = split(h, j + 1)
        assert cherries(g) == (j+1,)
        assert max(i for i, v in enumerate(code(g), 1) if v) == j+1
        assert h in down(g)
        h = g
    print('PASS: 30 coatoms, 16 interval edges, two components; rank 7..15 extension')


if __name__ == '__main__':
    main()
