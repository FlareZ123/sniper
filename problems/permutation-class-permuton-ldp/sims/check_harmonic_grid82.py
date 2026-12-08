#!/usr/bin/env python3
"""Exact finite regression for the 2-by-3 positive-grid encoding and markers.
No sampling or floating-point decisions; the asymptotic proof is analytic.
"""
from itertools import permutations, product, combinations_with_replacement
from math import factorial, comb
from collections import Counter


def weak_compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for b in weak_compositions(n - a, k - 1):
            yield (a,) + b


def words(counts):
    if sum(counts) == 0:
        yield ()
        return
    for i, c in enumerate(counts):
        if c:
            rest = list(counts)
            rest[i] -= 1
            for tail in words(tuple(rest)):
                yield (i,) + tail


def multinomial(counts):
    a = factorial(sum(counts))
    for c in counts:
        a //= factorial(c)
    return a


def gridded_count(n):
    total = 0
    for a in weak_compositions(n, 6):
        cols = [(a[j], a[j + 3]) for j in range(3)]
        rows = [a[:3], a[3:]]
        ways = 1
        for w in cols + rows:
            ways *= multinomial(w)
        total += ways
    return total


def encode(xwords, ywords):
    xlists = {(i, j): [] for i in range(2) for j in range(3)}
    ylists = {(i, j): [] for i in range(2) for j in range(3)}
    n = 0
    cuts = []
    for j, w in enumerate(xwords):
        for i in w:
            n += 1
            xlists[i, j].append(n)
        cuts.append(n)
    v = 0
    ycut = None
    for i, w in enumerate(ywords):
        for j in w:
            v += 1
            ylists[i, j].append(v)
        if i == 0:
            ycut = v
    assert n == v
    p = [0] * n
    for cell in xlists:
        assert len(xlists[cell]) == len(ylists[cell])
        for x, y in zip(xlists[cell], ylists[cell]):
            p[x - 1] = y
    assert sorted(p) == list(range(1, n + 1))
    return tuple(p), (cuts[0], cuts[1], ycut)


def valid_cuts(p):
    # For each possible pair of position cuts, an inversion wholly in a
    # column forces the value cut to lie in its half-open value interval.
    n = len(p)
    inv = [(i + 1, j + 1, p[j], p[i]) for i in range(n) for j in range(i + 1, n) if p[i] > p[j]]
    for a, b in combinations_with_replacement(range(n + 1), 2):
        lo, hi = 0, n
        for x, y, l, h in inv:
            if not (x <= a < y or x <= b < y):
                lo, hi = max(lo, l), min(hi, h - 1)
                if lo > hi:
                    break
        for c in range(lo, hi + 1):
            yield a, b, c


def marked_words(counts, ends):
    rest = tuple(c - 2 for c in counts)
    assert min(rest) >= 0
    for mid in words(rest):
        yield ends + mid + ends


def main():
    # Unrestricted encoding: compare all gridded counts with every
    # permutation and every weak pair of x cuts / one y cut up to n=7.
    total_griddings = total_perms = 0
    for n in range(8):
        direct_count = 0
        for p in permutations(range(1, n + 1)):
            direct_count += sum(1 for _ in valid_cuts(p))
            total_perms += 1
        assert direct_count == gridded_count(n), (n, direct_count, gridded_count(n))
        total_griddings += direct_count
    # All marked words with all cells of size at least 2, n=12..15.
    # Exact audit of marker construction and every alternative gridding.
    marked_count = alt_count = 0
    largest = 0
    for n in range(12, 16):
        for extras in weak_compositions(n - 12, 6):
            a = tuple(x + 2 for x in extras)
            cols = [(a[j], a[j + 3]) for j in range(3)]
            rows = [a[:3], a[3:]]
            pools = [tuple(marked_words(c, (1, 0))) for c in cols]
            pools += [tuple(marked_words(c, (0, 1, 2))) for c in rows]
            for ws in product(*pools):
                p, (s, t, u) = encode(ws[:3], ws[3:])
                assert p[0] > p[-1]
                alts = list(valid_cuts(p))
                assert (s, t, u) in alts
                assert len(alts) <= 45
                codes = set()
                for x, y, z in alts:
                    assert abs(x - s) <= 1 and abs(y - t) <= 1 and abs(z - u) <= 2, (p, (s, t, u), (x, y, z))
                    code = (x + 1 - s) * 15 + (y + 1 - t) * 5 + z + 2 - u
                    assert 0 <= code < 45 and code not in codes
                    codes.add(code)
                marked_count += 1
                alt_count += len(alts)
                largest = max(largest, len(alts))
    print(f'PASS: {total_perms} permutations, {total_griddings} unrestricted griddings through n=7; '
          f'{marked_count} marked encodings, {alt_count} alternative griddings through n=15; maximum observed multiplicity {largest} <=45')


if __name__ == '__main__':
    main()
