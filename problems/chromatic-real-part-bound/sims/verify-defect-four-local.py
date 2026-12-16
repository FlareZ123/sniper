#!/usr/bin/env python3
"""Exhaustive local certificate for the defect-four chromatic-root theorem."""
from itertools import combinations
from collections import Counter
from fractions import Fraction


def parts(n):
    if n == 0:
        yield ()
        return
    for p in parts(n - 1):
        yield p + ((n - 1,),)
        for i, b in enumerate(p):
            yield p[:i] + (b + (n - 1,),) + p[i + 1:]


def data(n):
    edges = list(combinations(range(n), 2))
    em = {e: 1 << i for i, e in enumerate(edges)}
    ps = list(parts(n))
    masks = [sum(em[e] for b in p for e in combinations(b, 2)) for p in ps]
    ds = [n - len(p) for p in ps]
    o, ins = Counter(), Counter()
    for i, p in enumerate(ps):
        if ds[i] == n - 2:  # exactly two nonempty blocks
            for u in p[0]:
                for v in p[1]:
                    ins[masks[i] | em[tuple(sorted((u, v)))]] += 1
        for j, q in enumerate(ps):
            if ds[i] + ds[j] != n - 1:
                continue
            m = masks[i] | masks[j]
            seen = 1
            while True:
                previous = seen
                for k, (u, v) in enumerate(edges):
                    if m >> k & 1 and ((seen >> u & 1) or (seen >> v & 1)):
                        seen |= (1 << u) | (1 << v)
                if previous == seen:
                    break
            if seen == (1 << n) - 1:
                o[ds[i], m] += 1
    I = [0] * (1 << len(edges))
    O = [[0] * len(I) for _ in range(n)]
    for m, c in ins.items():
        I[m] = c
    for (r, m), c in o.items():
        O[r][m] = c
    # Subset zeta transform: each count now includes every required-edge
    # mask contained in the host graph, not just exact equality.
    for k in range(len(edges)):
        bit = 1 << k
        for m in range(len(I)):
            if m & bit:
                I[m] += I[m ^ bit]
                for r in range(n):
                    O[r][m] += O[r][m ^ bit]
    return I, O


def conv(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] += x * y
    return c


def intparts(n, lo=1):
    if n == 0:
        yield ()
    for k in range(lo, n + 1):
        for p in intparts(n - k, k):
            yield (k,) + p


def main():
    all_data = {n: data(n) for n in range(2, 7)}
    minima = {}
    tested = 0
    for types in intparts(5):
        for s in set(types):
            n = s + 1
            I, O = all_data[n]
            other = [1]
            rem = list(types)
            rem.remove(s)
            for k in rem:
                _, P = all_data[k + 1]
                other = conv(other, [row[-1] for row in P])
            local = None
            # Exclude complete M: its existence would give rank five.
            for m, x in enumerate(I[:-1]):
                if x == 0:
                    continue
                y = conv(other, [row[m] for row in O])[2]
                assert y >= 3 * x, (types, n, m, x, y)
                tested += 1
                val = Fraction(y, x)
                if local is None or val < local:
                    local = val
            if local is not None:
                minima[types, n] = local
                print(types, n, local)
    assert minima == {
        ((1, 1, 1, 2), 3): Fraction(3),
        ((1, 1, 3), 4): Fraction(3),
        ((1, 2, 2), 3): Fraction(7),
        ((1, 4), 5): Fraction(7, 2),
        ((2, 3), 3): Fraction(24),
        ((2, 3), 4): Fraction(7),
        ((5,), 6): Fraction(8),
    }, minima
    print("PASS:", tested, "nonzero local input cases")


if __name__ == "__main__":
    main()
