#!/usr/bin/env python3
"""Independent exact checks for Agent4's path cup-stacking candidate.

1. Enumerate ordered rooted tree shapes, then all edge signs. This does not
   build labelled-forest states by disjoint unions as the author's census does.
2. Direct bitmask optimization over occupied original labels (no interval,
   tightness, one-sidedness, or Pell-potential assumptions). Split off the
   unique root child group containing the least remaining label. For a group
   with s vertices, its child root must be parent +/- s. Every transition
   corresponds to one legal rooted move tree and conversely every such tree
   supplies such a transition. Minimize exact integer costs.
"""
from functools import lru_cache
from itertools import product

@lru_cache(None)
def forests(n):
    if n == 0:
        return ((),)
    return tuple((t,) + f for s in range(1, n + 1)
                 for t in trees(s) for f in forests(n - s))

@lru_cache(None)
def trees(n):
    return forests(n - 1)

@lru_cache(None)
def size(t):
    return 1 + sum(map(size, t))

def cost(t):
    return size(t) + sum(map(cost, t))

def place(t, x, signs):
    yield x
    for sub in t:
        yield from place(sub, x + next(signs) * size(sub), signs)

def W(d):
    d = abs(d)
    if d == 0:
        return 0
    c, nxt, S, h = 1, 2, 1, 0
    while d > S:
        c, nxt = nxt, 2*nxt + c
        S += c
        h += 1
    return 2 + h

def crossing():
    results = []
    for k in range(3, 8):
        distinct = set()
        valid = mixed = 0
        for t in trees(k):
            c = cost(t)
            for signs in product((-1, 1), repeat=k-1):
                labels = tuple(sorted(place(t, k, iter(signs))))
                if 0 in labels or len(set(labels)) != k:
                    continue
                valid += 1
                if labels[0] < 0:
                    mixed += 1
                    distinct.add((labels, c))
        best = min((2*c - sum(map(W, a)) for a,c in distinct), default=None)
        print('k, shapes, valid embeddings, mixed embeddings, distinct mixed states, min defect:',
              k, len(trees(k)), valid, mixed, len(distinct), best)
        results.append(best)
    assert results == [None, 9, 12, 14, 17], results

INF = 10**9

@lru_cache(None)
def optimum(mask, r):
    assert mask & (1 << r)
    rem = mask ^ (1 << r)
    if not rem:
        return 0
    pivot = rem & -rem
    rest = rem ^ pivot
    best = INF
    sub = rest
    while True:
        A = sub | pivot
        s = A.bit_count()
        complement = mask ^ A
        for c in (r-s, r+s):
            if c < 0 or not (A & (1 << c)):
                continue
            a = optimum(A, c)
            if a + s < best:
                b = optimum(complement, r)
                best = min(best, a+s+b)
        if sub == 0:
            break
        sub = (sub-1) & rest
    return best

def intervals(n):
    F = [0]
    for m in range(1, n+1):
        F.append(min(m-j + F[m-2*j-1] + 2*F[j] for j in range((m-1)//2+1)))
    return F

def verify_formula(n):
    F = intervals(n)
    c, nxt, S, T, h = 1, 2, 1, 0, 0
    for m in range(1,n+1):
        while m > S:
            c, nxt = nxt, 2*nxt+c
            h += 1
            S += c
            T += h*c
        r = m-(S-c)
        twoB = 2*m+T-h*c+h*r
        if h >= 4:
            delta = r%2 if h%2 else 2*(r%4 in (2,3))
            assert 2*F[m] == twoB+delta
        else:
            assert 0 <= 2*F[m]-twoB <= (4 if m==14 else 2)
    print('interval recurrence and Pell formula agree through',n)
    return F

def finite_game():
    F = intervals(14)
    for n in range(1,13):
        v = tuple(optimum((1<<n)-1, r) for r in range(n))
        want = tuple(F[r]+F[n-1-r] for r in range(n))
        assert v == want, (n,v,want)
        print('direct full game',n,v)
    v = optimum((1<<15)-1,0)
    assert v == 31, v
    print('direct full game endpoint 15:',v,'cache:',optimum.cache_info())

if __name__ == '__main__':
    crossing()
    verify_formula(10000)
    finite_game()
