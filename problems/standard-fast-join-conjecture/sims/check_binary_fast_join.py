#!/usr/bin/env python3
"""Independent exact standard forcing replay for doubled F_2 dot-product graphs."""
from collections import Counter
from itertools import combinations


def bits(mask):
    while mask:
        bit = mask & -mask
        mask ^= bit
        yield bit.bit_length() - 1


def dot(x, y):
    return (x & y).bit_count() & 1


def graph(d):
    labels = [x for x in range(1, 1 << d) for _ in range(2)]
    rows = [sum(1 << j for j, y in enumerate(labels)
                if j != i and dot(x, y)) for i, x in enumerate(labels)]
    return labels, rows


def targets(rows, white):
    result = 0
    for u in bits(((1 << len(rows)) - 1) ^ white):
        x = rows[u] & white
        if x and x & (x - 1) == 0:
            result |= x
    return result


def propagation(rows, white):
    t = 0
    while white:
        x = targets(rows, white)
        if not x:
            return -1
        white ^= x
        t += 1
    return t


def independent(labels):
    pivots = {}
    for x in labels:
        while x:
            i = x.bit_length() - 1
            if i not in pivots:
                pivots[i] = x
                break
            x ^= pivots[i]
        if not x:
            return False
    return True


def connected(rows):
    seen, frontier = 0, 1
    while frontier:
        seen |= frontier
        new = 0
        for i in bits(frontier):
            new |= rows[i]
        frontier = new & ~seen
    return seen == (1 << len(rows)) - 1


def verify(d, all_labelled):
    labels, rows = graph(d)
    n = len(rows)
    full = (1 << n) - 1
    assert connected(rows)
    assert connected([full ^ (1 << i) ^ a for i, a in enumerate(rows)])
    masks = range(1 << n) if all_labelled else (
        sum(1 << (2*i) for i in bits(w)) for w in range(1 << (n//2)))
    counts = Counter()
    max_white = 0
    for w in masks:
        expected = independent([labels[i] for i in bits(w)])
        t = propagation(rows, w)
        assert (t >= 0) == expected, (d, w, t, expected)
        assert t in (-1, 0, 1), (d, w, t)
        counts[t] += 1
        if t >= 0:
            max_white = max(max_white, w.bit_count())
    assert max_white == d
    print('d', d, 'n', n, 'masks', sum(counts.values()),
          'time counts', sorted(counts.items()), 'Z', n-max_white, 'PASS')
    return rows


if __name__ == '__main__':
    a = verify(3, True)
    assert a == [13106, 13105, 15416, 15412, 3855, 3855, 16256,
                 16192, 3315, 3315, 1020, 1020, 8399, 4303]
    verify(4, False)
