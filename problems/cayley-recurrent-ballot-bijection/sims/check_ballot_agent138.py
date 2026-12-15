#!/usr/bin/env python3
"""Independent exact finite checks of the A70 forest/ballot maps and A138 weights."""
from collections import Counter
from functools import lru_cache
from itertools import product
import argparse


def roots(p):
    return tuple(v for v, w in enumerate(p, 1) if w == 0)


def internals(p):
    return set(roots(p)) | (set(p) - {0})


def valid(p):
    if internals(p) != set(range(1, len(internals(p)) + 1)):
        return False
    for v in range(1, len(p) + 1):
        seen = set()
        while v:
            if v in seen:
                return False
            seen.add(v)
            v = p[v - 1]
    return True


def relabel(p, perm):
    ans = [0] * len(p)
    for u, w in enumerate(p, 1):
        ans[perm[u] - 1] = perm[w] if w else 0
    return tuple(ans)


def encode(p):
    n, r = len(p), len(roots(p))
    if n == r:
        return tuple((j,) for j in range(1, r + 1))
    i = len(internals(p))
    v = p[-1]
    assert v and i < n
    short = p[:-1]
    if v in internals(short):
        b = list(encode(short))
        b[v - 1] += (n,)
    else:
        perm = {u: (i if u == v else u - 1 if v < u <= i else u)
                for u in range(1, n)}
        assert tuple(perm[u] for u in roots(short)) == roots(relabel(short, perm))
        b = list(encode(relabel(short, perm)))
        b.insert(v - 1, (n,))
    return tuple(b)


def decode(b, r):
    n, i = sum(map(len, b)), len(b)
    if n == r:
        return (0,) * r
    j = next(j for j, block in enumerate(b) if n in block)
    v = j + 1
    if len(b[j]) > 1:
        short = b[:j] + (tuple(x for x in b[j] if x != n),) + b[j + 1:]
        return decode(short, r) + (v,)
    p = decode(b[:j] + b[j + 1:], r)
    assert i not in internals(p)
    perm = {u: (v if u == i else u + 1 if v <= u < i else u)
            for u in range(1, n)}
    return relabel(p, perm) + (v,)


def normal(b, r):
    n = sum(map(len, b))
    if not r:
        return not n
    pos = [next(j for j, block in enumerate(b) if x in block)
           for x in range(1, r + 1)]
    return (len(set(pos)) == r and pos == sorted(pos)
            and (n == r or any(r + 1 in b[j] for j in pos)))


def merge(b, r, mark):
    n = sum(map(len, b))
    if n == r:
        return ('one' if mark == 0 else 'product', ((),) * r, ((),) * r)
    x = r + 1
    sets, gaps = [], [[]]
    j = None
    for block in b:
        if block[0] <= r:
            if x in block:
                j = len(sets)
            sets.append(tuple(u for u in block if u > x))
            gaps.append([])
        else:
            gaps[-1].append(block)
    assert j is not None
    left, right = gaps[j], gaps[j + 1]
    if mark == 0:
        mid = left + [(x,)] + right
    elif not right:
        sets[j] = (x,) + sets[j]
        mid = left
    else:
        mid = left + [(x,) + right[0]] + right[1:]
    ballots = gaps[:j] + [mid] + gaps[j + 2:]
    return ('product', tuple(sets), tuple(map(tuple, ballots)))


def split(target, r):
    tag, st, bs = target
    n = r + sum(map(len, st)) + sum(len(block) for b in bs for block in b)
    if n == r:
        return tuple((j,) for j in range(1, r + 1)), int(tag == 'product')
    x = r + 1
    if any(x in s for s in st):
        j = next(j for j, s in enumerate(st) if x in s)
        left, right, mark = bs[j], (), 1
    else:
        j, k = next((j, k) for j, b in enumerate(bs) for k, block in enumerate(b) if x in block)
        block = bs[j][k]
        left = bs[j][:k]
        if len(block) == 1:
            right, mark = bs[j][k + 1:], 0
        else:
            right, mark = (tuple(u for u in block if u != x),) + bs[j][k + 1:], 1
    gaps = bs[:j] + (left, right) + bs[j + 1:]
    b = []
    for k in range(r):
        b.extend(gaps[k])
        b.append((k + 1,) + ((x,) if k == j else ()) + tuple(u for u in st[k] if u != x))
    return tuple(b) + gaps[-1], mark


@lru_cache(None)
def all_ballots(n):
    if n == 0:
        return ((),)
    out = []
    for b in all_ballots(n - 1):
        for j in range(len(b)):
            out.append(b[:j] + (b[j] + (n,),) + b[j + 1:])
        for j in range(len(b) + 1):
            out.append(b[:j] + ((n,),) + b[j:])
    return tuple(out)


def targets(n, r):
    # Independently allocate suffix labels to labelled sets or ballot blocks.
    if n == r:
        yield ('one', ((),) * r, ((),) * r)
        yield ('product', ((),) * r, ((),) * r)
        return
    if r == 0:
        return
    current = {(((),) * r, ((),) * r)}
    for x in range(r + 1, n + 1):
        nxt = set()
        for st, bs in current:
            for j in range(r):
                nxt.add((st[:j] + (st[j] + (x,),) + st[j + 1:], bs))
                b = bs[j]
                for k in range(len(b)):
                    nb = b[:k] + (b[k] + (x,),) + b[k + 1:]
                    nxt.add((st, bs[:j] + (nb,) + bs[j + 1:]))
                for k in range(len(b) + 1):
                    nb = b[:k] + ((x,),) + b[k:]
                    nxt.add((st, bs[:j] + (nb,) + bs[j + 1:]))
        current = nxt
    for st, bs in current:
        yield ('product', st, bs)


def main(limit):
    total_f, total_t = 0, 0
    prev = {}
    for n in range(limit + 1):
        found = [set() for _ in range(n + 1)]
        counts = Counter()
        # Enumerate arbitrary parent maps, not maps generated by the bijection.
        for p in product(*(tuple(v for v in range(n + 1) if v != u)
                           for u in range(1, n + 1))):
            if not valid(p):
                continue
            r, i = len(roots(p)), len(internals(p))
            b = encode(p)
            assert normal(b, r) and len(b) == i and decode(b, r) == p
            assert b not in found[r]
            found[r].add(b)
            counts[r, i-r] += 1
        nf, nt = sum(map(len, found)), 0
        for r in range(n + 1):
            expect = {b for b in all_ballots(n) if normal(b, r)}
            assert found[r] == expect
            images = set()
            for b in expect:
                for mark in range(2):
                    y = merge(b, r, mark)
                    assert split(y, r) == (b, mark)
                    assert y not in images
                    images.add(y)
                    if n > r:
                        assert sum(map(len, y[2])) == len(b) - r + 1 - mark
            direct = set(targets(n, r))
            assert direct == images
            for y in direct:
                assert merge(*((lambda bm: (bm[0], r, bm[1]))(split(y, r)))) == y
            nt += len(direct)
            if 0 < r < n:
                if n == r + 1:
                    assert counts[r, 0] == r
                else:
                    for k in range(n-r):
                        assert counts[r, k] == ((r+k)*prev.get((r,k), 0)
                                                + (r+k)*prev.get((r,k-1), 0))
        prev = counts
        total_f += nf
        total_t += nt
        print(f'n={n}: forests={nf}, marked targets={nt}', flush=True)
    print(f'PASS: {total_f} forests and {total_t} marked structures; max n={limit}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-n', type=int, default=7)
    main(parser.parse_args().max_n)
