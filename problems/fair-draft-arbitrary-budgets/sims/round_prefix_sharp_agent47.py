#!/usr/bin/env python3
"""Exact diagnostics for round-prefix-sharp-agent47.md; no third-party packages."""
from fractions import Fraction as F
from itertools import permutations, product

A, B, C = 0, 1, 2
ARCS = ((B, A), (A, B), (B, C), (C, B))


def defects(word, h):
    out = []
    maxima = []
    for i, j in ARCS:
        retained = max(0, word.count(j) - h)
        seen = height = 0
        heights = []
        for owner in word:
            if owner == i:
                height -= 1
            elif owner == j:
                seen += 1
                if seen <= retained:
                    height += 1
            heights.append(height)
        future = heights[-1] if heights else 0
        delta = 0
        for owner, height in zip(reversed(word), reversed(heights)):
            future = max(future, height)
            delta += height if owner in (i, j) else future
        out.append(delta)
        maxima.append(max([0] + heights))
    return out, maxima


def multiset_words(counts, prefix=()):
    if not any(counts):
        yield prefix
        return
    for a, n in enumerate(counts):
        if n:
            nxt = list(counts)
            nxt[a] -= 1
            yield from multiset_words(tuple(nxt), prefix + (a,))


def scores(word):
    n = len(word)
    return [sum(n - t for t, a in enumerate(word) if a == i) for i in range(3)]


def inversion_counts(word, h, x):
    retained = word.count(x) - h
    seen = ip = iz = 0
    for t, a in enumerate(word):
        if a == x:
            seen += 1
            later = word[t + 1:].count(B)
            if seen <= retained:
                ip += later
            else:
                iz += later
    return ip, iz


def check_rounds():
    perms = list(permutations(range(3)))
    count = 0
    for T in range(1, 5):
        for rounds in product(perms, repeat=T):
            word = tuple(a for rnd in rounds for a in rnd)
            ds, _ = defects(word, 0)
            for leaf, offset in ((A, 0), (C, 2)):
                p, q = ds[offset:offset + 2]
                a = sum(rnd.index(leaf) < rnd.index(B) for rnd in rounds)
                if rounds[-1].index(B) < rounds[-1].index(leaf):
                    assert p >= 3 * a - T - 1
                    assert q >= 2 * T - 2 * a - 1
                    assert 2 * p + 3 * q >= 4 * T - 5
                else:
                    assert 3 * p + 2 * q >= 4 * T - 5
            count += 1
    return count


def check_tails():
    count = 0
    for h in (1, 2):
        for u, v in product(range(h + 1), repeat=2):
            ra, rc = h + u, h + v
            for word in multiset_words((ra, h, rc)):
                ds, ms = defects(word, h)
                ca, la, cc, lc = [-d for d in ds]
                fa, _, fc = scores(word)
                assert la == fa and lc == fc
                moved = (B,) * h + tuple(a for a in word if a != B)
                f0a, _, f0c = scores(moved)
                ipa, iza = inversion_counts(word, h, A)
                ipc, izc = inversion_counts(word, h, C)
                assert fa == f0a + ipa + iza
                assert fc == f0c + ipc + izc
                qu = F(3 * h * h + h - u * (u + 1), 2)
                qv = F(3 * h * h + h - v * (v + 1), 2)
                c0a = qu + rc * (h - u)
                c0c = qv + ra * (h - v)
                assert ca <= c0a - 2 * ipa - iza
                assert cc <= c0c - 2 * ipc - izc
                K = max(ms)
                assert iza <= h * (h - u + K)
                assert izc <= h * (h - v + K)
                fm = F((ra + rc) * (ra + rc + 1), 2)
                minus_bound = 3 * fm + 2 * (c0a + c0c) + h * (2 * h - u - v + 2 * K)
                assert 3 * (la + lc) + 2 * (ca + cc) <= minus_bound
                assert minus_bound <= 28 * h * h + 6 * h + 2 * h * K
                plus_bound = 2 * fm + 3 * (c0a + c0c)
                assert 2 * (la + lc) + 3 * (ca + cc) <= plus_bound
                assert plus_bound <= F(45 * h * h, 2) + 5 * h
                fmixed = F(3 * ra * (ra + 1), 2) + rc * (rc + 1) + 3 * ra * rc
                mixed_bound = 2 * c0a + 3 * c0c + fmixed + h * (h - u + K)
                assert 2 * ca + 3 * la + 3 * cc + 2 * lc <= mixed_bound
                assert mixed_bound <= 27 * h * h + F(11 * h, 2) + h * K
                count += 1
    return count


def check_polynomials():
    count = 0
    for i, j in product(range(101), repeat=2):
        a, b = F(i, 100), F(j, 100)
        p = 18 + 5 * (a + b) + (a - b) ** 2 / 2
        q = 19 + 4 * (a + b) - (a * a + b * b) / 2 - 4 * a * b
        r = 19 + 6 * a + 4 * b + a * a / 2 - 2 * a * b - b * b / 2
        assert p <= 28 and q <= F(45, 2) and r <= 27
        count += 1
    return count


def check_attainment():
    count = 0
    for h in range(2, 51):
        T = 7 * h * h // 2 - 3
        a = (T + h * h) // 3
        assert 0 < a < T
        prefix = (A, C, B) * a + (B, C, A) * (T - a)
        tail = (B,) * h + (A, C) * (2 * h)
        td, _ = defects(tail, h)
        assert td == [-h * h, -4 * h * h - 2 * h, -h * h, -4 * h * h]
        pd, _ = defects(prefix, 0)
        assert pd == [3 * a - T, 2 * T - 2 * a, 3 * a - T, 2 * T - 2 * a - 1]
        ds, _ = defects(prefix + tail, h)
        assert ds == [x + y for x, y in zip(pd, td)]
        assert max(ds) <= 0
        count += 1
    return count


def check_head_warning():
    count = 0
    leading = (F(9, 8), F(-1), F(-3, 4), F(5, 4))
    for R in range(2, 82, 2):
        word = (A,) * R + (B,) * (R // 2) + (B, C) * (R // 2) + (C,) * (R // 2)
        ds, _ = defects(word, 0)
        for d, e in zip(ds, leading):
            assert abs(d - e * R * R) <= 5 * R
        # A long balanced core may increase head third-party maxima by O(1),
        # hence only O(R) in the head; the negative quadratic remains.
        count += 1
    return count


if __name__ == '__main__':
    print({'round_words': check_rounds(), 'tails': check_tails(),
           'rational_polynomial_cases': check_polynomials(),
           'attaining_words': check_attainment(),
           'head_obstructions': check_head_warning(), 'status': 'PASS'})
