#!/usr/bin/env python3
"""Literal tests for uniform-m regular 1221 estimates; standard Python only."""
from itertools import permutations, combinations, combinations_with_replacement, product
from math import comb, factorial
from functools import lru_cache


def avoids(w):
    first, last = {}, {}
    for i, x in enumerate(w):
        first.setdefault(x, i)
        last[x] = i
    for a, i in first.items():
        seen = set()
        for b in w[i + 1:last[a]]:
            if b > a:
                if b in seen:
                    return False
                seen.add(b)
    return True


def free_counts(w):
    labels = set(w)
    first = {a: w.index(a) for a in labels}
    last = {a: len(w) - 1 - w[::-1].index(a) for a in labels}
    f = {a: 0 for a in labels}
    c = {a: 0 for a in labels}
    for i, b in enumerate(w):
        (c if any(a < b and first[a] < i < last[a] for a in labels) else f)[b] += 1
    return f, c


def multiset_words(labels, m):
    labels = tuple(labels)
    n = len(labels)
    counts = [m] * n
    out = []
    def walk():
        if len(out) == n * m:
            w = tuple(out)
            if avoids(w):
                yield w
            return
        for i, a in enumerate(labels):
            if counts[i]:
                counts[i] -= 1
                out.append(a)
                yield from walk()
                out.pop()
                counts[i] += 1
    yield from walk()


def shuffle_internal(w, order, gaps):
    ins = [[] for _ in range(len(w) + 1)]
    for x, g in zip(order, gaps):
        ins[g].append(x)
    res = []
    for i, x in enumerate(w):
        res += ins[i]
        res.append(x)
    return tuple(res)


def merged(m, l, s, r):
    k = l + s + r
    top = tuple(range(l + s + 1, k + 1))
    low = tuple(range(1, l + s + 1))
    seen = set()
    count = 0
    for A in combinations(low, l):
        B = tuple(x for x in low if x not in A)
        for X, Y in product(multiset_words(A, m), multiset_words(B, m)):
            for i, j in product(range(m - 2), repeat=2):
                prefix = tuple(x for a in top[::-1]
                               for x in [a] * (m - 2 - (i if a == top[0] else j if a == top[-1] else 0)))
                mid = (top[0],) * i
                suffix = (top[-1],) * j
                for order in permutations(top):
                    for gx in combinations_with_replacement(range(1, len(X)), r):
                        U = shuffle_internal(X, order, gx)
                        for gy in combinations_with_replacement(range(1, len(Y)), r):
                            V = shuffle_internal(Y, top, gy)
                            w = prefix + U + mid + V + suffix
                            assert all(w.count(a) == m for a in range(1, k + 1))
                            assert avoids(w), w
                            assert w not in seen, w
                            seen.add(w)
                            count += 1
    exp = (comb(l + s, l) * sum(1 for _ in multiset_words(range(l), m))
           * sum(1 for _ in multiset_words(range(s), m)) * factorial(r) * (m - 2) ** 2
           * comb(m*l+r-2, r) * comb(m*s+r-2, r))
    assert count == exp, (m,l,s,r,count,exp)
    return count


def balanced_trees(labels):
    labels = tuple(labels)
    if not labels:
        yield None
        return
    b = max(labels)
    low = tuple(x for x in labels if x != b)
    l = len(low)//2
    for L in combinations(low, l):
        R = tuple(x for x in low if x not in L)
        for x,y in product(balanced_trees(L),balanced_trees(R)):
            yield (b,x,y)


def tree_word(t, parent=None):
    if t is None:
        return (), {}
    b, x, y = t
    w = (b,) if parent is None else (b,parent,b)
    degree = {b: int(x is not None)+int(y is not None)}
    for t2 in (x,y):
        if t2 is not None:
            child, ds = tree_word(t2,b)
            w += child + (b,)
            degree.update(ds)
    return w,degree


@lru_cache(None)
def hook(k):
    if k <= 1:
        return 1
    return k * hook((k-1)//2) * hook(k//2)


def tree_test(k):
    seen=set()
    for t in balanced_trees(range(1,k+1)):
        w,d=tree_word(t)
        assert avoids(w) and all(a!=b for a,b in zip(w,w[1:]))
        f,c=free_counts(w)
        assert sum(f.values()) == 3*k-2
        for b in range(1,k+1):
            assert c[b] == d[b]
            assert f[b] == 1+d[b]+int(b!=k)
        assert w not in seen
        seen.add(w)
    assert len(seen) == factorial(k)//hook(k)
    return len(seen)


if __name__ == '__main__':
    total=0
    for m,l,s,r in [(3,1,1,2),(4,1,1,2),(5,1,1,2),(6,1,1,2),
                    (3,1,1,3),(4,1,1,3),(3,2,1,2),(4,2,1,2)]:
        n=merged(m,l,s,r);total+=n
        print('merge',m,l,s,r,n,flush=True)
    ntrees=0
    for k in range(1,10):
        n=tree_test(k);ntrees+=n
        print('tree',k,n,flush=True)
    print('PASS',total,'distinct merges;',ntrees,'distinct tree skeletons')
