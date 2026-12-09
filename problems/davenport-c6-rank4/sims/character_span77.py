#!/usr/bin/env python3
"""Exact degree-three character-span diagnostics, with no numerical ranks."""
import collections
import itertools

COLS = tuple(range(4, 16))
D = [sum((((w & t).bit_count() & 1) << j) for j, t in enumerate(COLS))
     for w in range(16)]
M3 = [m for m in range(1 << 12) if m.bit_count() == 3]
M4 = [m for m in range(1 << 12) if m.bit_count() == 4]


def classes(masks, k):
    groups = collections.defaultdict(list)
    for m in masks:
        coset = [m ^ d for d in D]
        if min(t.bit_count() for t in coset) == k:
            groups[min(coset)].append(m)
    return list(groups.values())


C3, C4 = classes(M3, 3), classes(M4, 4)
GOOD = [v[0] for v in C3 if len(v) == 1]


def punctured(g):
    b = 1 << g
    return [[m ^ b for m in v if m & b] for v in C4]


def rank(mat, p):
    bas = {}
    for a in mat:
        a = list(a)
        for j in range(len(a)):
            if not a[j]:
                continue
            if j in bas:
                c = a[j]
                a = [(x-c*y) % p for x, y in zip(a, bas[j])]
            else:
                t = pow(a[j], -1, p)
                bas[j] = [(x*t) % p for x in a]
                break
    return len(bas)


def matrices(Y, p=5):
    n = len(Y[0])
    mons = list(itertools.combinations_with_replacement(range(n), 3))
    idx = {a: i for i, a in enumerate(mons)}

    def prod(m):
        a, b, c = [Y[i] for i in range(12) if m >> i & 1]
        out = [0]*len(mons)
        for i, j, k in itertools.product(range(n), repeat=3):
            t = idx[tuple(sorted((i, j, k)))]
            out[t] = (out[t]+a[i]*b[j]*c[k]) % p
        return out

    products = {m: prod(m) for m in M3}

    def sumvec(ms):
        return [sum(products[m][j] for m in ms) % p for j in range(len(mons))]

    old = [[products[m] for m in GOOD if not (m & (1 << g))] for g in range(12)]
    new = [[sumvec(ms) for ms in punctured(g)] for g in range(12)]
    signed = [[[sum((-1 if m & (1 << g) else 1)*products[m][j] for m in cl) % p
                for j in range(len(mons))] for cl in C3] for g in range(12)]
    return [products[m] for m in GOOD], [sumvec(v) for v in C3], old, new, signed


def ranks(Y, p=5):
    good, all3, old, new, signed = matrices(Y, p)
    return rank(good,p),rank(all3,p),[rank(a,p) for a in old],[rank(a,p) for a in new],[rank(a,p) for a in signed]


def digits(a, n):
    return tuple(a//5**i % 5 for i in range(n))


STRICT = [(4,1,0,2),(4,1,3,2),(3,0,3,1),(2,4,4,1),
          (3,4,2,1),(3,3,4,0),(0,0,2,2),(3,2,4,3),
          (2,4,2,4),(4,3,4,1),(4,4,0,1),(0,4,2,4)]


def self_test():
    assert collections.Counter(map(len,C3)) == {1:28,2:72,3:16}
    assert collections.Counter(map(len,C4)) == {3:1,5:48,6:12}
    for g in range(12):
        groups = punctured(g)
        assert collections.Counter(map(len,groups)) == {1:21,2:36,3:4}
        assert {ms[0] for ms in groups if len(ms)==1} == {m for m in GOOD if not(m & (1<<g))}
        assert {frozenset(ms) for ms in groups} == {frozenset(cl) for cl in C3 if all(not m & (1<<g) for m in cl)}
        assert max(sum(bool(m & (1<<g)) for m in cl) for cl in C3)==1
    fixtures = [
        ('A17 rank-three abstract normal form', [digits(a,3) for a in
         (17,17,23,23,55,55,80,80,68,68,93,93)], None),
        ('A56 excluded reducible normal form', [digits(a,4) for a in
         (1,1,5,5,25,25,125,125,505,505,105,105)], None),
        ('arbitrary rank-four strictness fixture',STRICT,None)]
    for name,Y,expected in fixtures:
        r = ranks(Y)
        if expected is not None:
            assert r == expected
        print(name, r)
    r = ranks(STRICT)
    assert r[2][0] == 19 and r[3] == [20]*12 and r[4] == [20]*12
    print('All character-class and rank checks passed.')


if __name__ == '__main__':
    self_test()
