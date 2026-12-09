#!/usr/bin/env python3
"""Finite diagnostics for the 100/110 asymptotic proof (not a proof premise)."""
from itertools import combinations
from random import Random
from math import ceil


def valid_ascent(w):
    if not w or w[0] != 0:
        return False
    a = 0
    for x, y in zip(w, w[1:]):
        if not 0 <= y <= 1 + a:
            return False
        a += x < y
    return True


def literal(w, pat):
    return not any((a > b == c if pat == 100 else a == b > c)
                   for a, b, c in combinations(w, 3))


def fast(w, pat):
    if pat == 100:
        m = -1
        nonrecords = set()
        for x in w:
            if x < m:
                if x in nonrecords:
                    return False
                nonrecords.add(x)
            else:
                m = x
        return True
    seen = set()
    floor = 0
    for x in w:
        if x < floor:
            return False
        if x in seen:
            floor = x
        seen.add(x)
    return True


def verify100(w):
    m = 0
    a = d = t = W = 0
    r = 1
    nonrecords = set()
    for x, y in zip(w, w[1:]):
        if x > y:
            d += 1
            W += m - t
            assert m - t <= r - d
        a += x < y
        if y >= m:
            m = y
            r += 1
        else:
            assert y not in nonrecords
            nonrecords.add(y)
            t += 1
        assert 0 <= m - t <= r - 1 - d
        assert m <= a
    assert d <= r - 1
    assert W <= r * (r - 1) // 2


def verify110(w):
    a = 0
    seen = {0}
    U = W = 1
    r = A = Df = Dr = 0
    repeat_values = []
    SA = SDf = 0
    for x, y in zip(w, w[1:]):
        fresh = y not in seen
        if x > y:
            W += U
            if fresh:
                Df += 1
                SDf += U
                U -= 1
            else:
                Dr += 1
        elif x < y and not fresh:
            A += 1
            SA += U
            U += 1
        if not fresh:
            repeat_values.append(y)
            r += 1
        a += x < y
        seen.add(y)
        assert U == a + 2 - len(seen)
        assert 0 <= U <= 1 + A
        assert Df <= A + 1
        assert 2 * SDf == 1 + 2 * SA + A + Df - U * U
    assert repeat_values == sorted(repeat_values)
    assert Df + Dr <= r + 1
    assert W <= r * (r + 1) // 2 + r + 2


def exhaustive(N=9):
    states = [((0,), 0)]
    counts = []
    for n in range(1, N + 1):
        c100 = c110 = 0
        for w, a in states:
            for pat, verify in ((100, verify100), (110, verify110)):
                v = literal(w, pat)
                assert fast(w, pat) == v
                if v:
                    verify(w)
                    if pat == 100:
                        c100 += 1
                    else:
                        c110 += 1
        counts.append((n, len(states), c100, c110))
        if n < N:
            states = [(w + (y,), a + (w[-1] < y)) for w, a in states
                      for y in range(a + 2)]
    return counts


def extend(w, a, ys):
    for y in ys:
        assert 0 <= y <= a + 1
        a += w[-1] < y
        w.append(y)
    return a


def construct100(rng, k, cap, batch):
    w = list(range(k + 1))
    a = M = k
    used = set()
    for i in range(k):
        pool = sorted(set(range(M)) - used)
        weight = max(0, k - i - batch * cap)
        assert len(pool) >= weight
        l = rng.randint(0, min(cap, weight))
        block = sorted(rng.sample(pool[:weight], l))
        a = extend(w, a, block)
        used.update(block)
        if (i + 1) % batch == 0 or i + 1 == k:
            M = a + 1
            a = extend(w, a, [M])
            assert M == a
    assert valid_ascent(w) and fast(w, 100)
    verify100(w)
    if len(w) <= 150:
        assert literal(w, 100)
    return len(w)


def construct110(rng, k, s, cap):
    h = 2 * ceil(k / s) + 1
    w = list(range(h + 1)) * 2
    a = 2 * h
    anchors = set()
    for i in range(0, k, s):
        pool = sorted(set(range(h + 1, a + 2)) - anchors)
        assert len(pool) >= h // 2
        l = min(s, k - i)
        if l > h // 2:
            raise ValueError('choose parameters with s <= h//2')
        block = sorted(rng.sample(pool[:h // 2], l))
        a = extend(w, a, block)
        anchors.update(block)
    assert len(anchors) == k
    a = extend(w, a, sorted(anchors))
    Q = max(anchors)
    assert a + 1 - Q >= k - 1
    used = set()
    for i in range(k - 1):
        pool = sorted(set(range(Q + 1, a + 2)) - used)
        weight = k - 1 - i
        assert len(pool) >= weight
        l = rng.randint(0, min(cap, weight))
        block = sorted(rng.sample(pool[:weight], l))
        a = extend(w, a, block)
        used.update(block)
    assert valid_ascent(w) and fast(w, 110)
    verify110(w)
    if len(w) <= 150:
        assert literal(w, 110)
    return len(w)


if __name__ == '__main__':
    print('n, all ascent sequences, 100-avoiding, 110-avoiding')
    for row in exhaustive():
        print(*row)
    rng = Random(20261203)
    lengths100, lengths110 = [], []
    for _ in range(200):
        k = rng.randint(20, 200)
        cap = rng.randint(2, 5)
        batch = rng.randint(1, max(1, k // (2 * cap)))
        lengths100.append(construct100(rng, k, cap, batch))
        s = rng.randint(2, min(5, int(k ** 0.5)))
        lengths110.append(construct110(rng, k, s, cap))
    print('400 reservoir constructions checked; length ranges:',
          (min(lengths100), max(lengths100)),
          (min(lengths110), max(lengths110)))
    print('PASS: literal patterns, characterization, pool inequalities, reservoirs')
