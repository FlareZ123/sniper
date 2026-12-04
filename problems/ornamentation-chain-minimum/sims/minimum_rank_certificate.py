"""Independent exact census for first three ornamentation-chain minima."""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import factorial

@lru_cache(None)
def partitions(n, low=1):
    if n == 0:
        return ((),)
    return tuple((i,) + p for i in range(low, n+1)
                 for p in partitions(n-i, i))

@lru_cache(None)
def trees(n):
    if n == 1:
        return ((),)
    out = []
    for p in partitions(n-1):
        groups = [tuple(combinations_with_replacement(trees(s), k))
                  for s, k in sorted(Counter(p).items())]
        for items in product(*groups):
            out.append(tuple(sorted(t for group in items for t in group)))
    assert len(out) == len(set(out))
    return tuple(out)

def count(t):
    parent, depths = [], []
    def walk(v, p, h):
        i = len(parent)
        parent.append(p)
        depths.append(h)
        for c in v:
            walk(c, i, h+1)
    walk(t, -1, 0)
    target = tuple(depths[1:])
    @lru_cache(None)
    def extend(s):
        if s == target:
            return 1
        a = 0
        for i, k in enumerate(s, 1):
            h = depths[i]
            if k < h and (k == h-1 or s[parent[i]-1] > k):
                a += extend(s[:i-1] + (k+1,) + s[i:])
        return a
    return extend((0,) * len(target))

def path(n):
    return () if n == 1 else (path(n-1),)

def subdivided_star(n, t):
    assert n-1 >= 2*t
    return tuple(sorted([path(2)]*t + [() for _ in range(n-1-2*t)]))

if __name__ == '__main__':
    expected = [(1,1,None),(1,1,1),(2,1,1),(4,2,2),(9,12,12),
                (20,112,286),(48,720,33592),(115,5040,5250960),
                (286,40320,681080400),(719,362880,81729648000)]
    total = 0
    for n, (nt, emin, umin) in enumerate(expected, 1):
        data = sorted((count(t), t) for t in trees(n))
        total += len(data)
        vals = sorted(set(e for e, t in data))
        unary = min((e for e, t in data if len(t) == 1), default=None)
        assert (len(data), vals[0], unary) == (nt, emin, umin)
        winners = [t for e,t in data if e == vals[0]]
        target = path(n) if n <= 5 else tuple(sorted((path(3),(),()))) if n == 6 else ((),)*(n-1)
        assert winners == [target]
        if n >= 7:
            assert vals[1] == factorial(n)//6
            assert [t for e,t in data if e == vals[1]] == [subdivided_star(n,1)]
        if n >= 9:
            assert vals[2] == factorial(n+1)//36
            assert [t for e,t in data if e == vals[2]] == [subdivided_star(n,2)]
        print(n, len(data), vals[:3], unary, flush=True)
    assert total == 1205
    print('Independent exhaustive certificate: 1205 rooted types; PASS')
