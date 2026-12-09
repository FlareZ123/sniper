#!/usr/bin/env python3
"""Deterministic literal-subsequence checks for adjacent rank-gap padding.
Not a finite substitute for the analytic certificate theorem.
"""
from itertools import combinations
from random import Random
from math import prod

RNG = Random(350912)


def literal(word, pat):
    dp = [1] + [0] * len(pat)
    for a in word:
        for j in range(len(pat) - 1, -1, -1):
            if a == pat[j]:
                dp[j + 1] += dp[j]
    return dp[-1]


def alphabet(m, f, n):
    # p ranks one-based; rare gap immediately after abundance f.
    rare = tuple(range(f, f + n))
    abundance = tuple(range(f)) + tuple(range(f + n, m - 1 + n))
    return rare, abundance


def split(word, rare):
    v, gaps = [], [[]]
    rare = set(rare)
    for a in word:
        if a in rare:
            v.append(a)
            gaps.append([])
        else:
            gaps[-1].append(a)
    return v, gaps


def join(v, gaps):
    w = []
    for j, a in enumerate(v):
        w += gaps[j] + [a]
    return w + gaps[-1]


def counts(word, p, labels):
    m = max(p)
    return {S: literal(word, tuple(S[x - 1] for x in p))
            for S in combinations(sorted(labels), m)}


def certificate(v, gaps, p, rare, abundance):
    m = max(p)
    rare = set(rare)
    choices, by_set = [], {}
    for S in combinations(sorted(rare | set(abundance)), m):
        target = [S[x - 1] for x in p]
        sr = rare.intersection(S)
        a = [j for j, x in enumerate(v) if x in sr]
        b = [j for j, x in enumerate(target) if x in sr]
        if [v[j] for j in a] != [target[j] for j in b]:
            by_set[S] = 0
            continue
        # All copies of each selected rare rank are forced.
        assert len(a) == len(b) and a
        aa, bb = [-1] + a + [len(v)], [-1] + b + [len(target)]
        factors = []
        for j in range(len(aa) - 1):
            w = target[bb[j] + 1:bb[j + 1]]
            if w:
                lo, hi = aa[j] + 1, aa[j + 1]
                concat = [x for g in gaps[lo:hi + 1] for x in g]
                factors.append((S, lo, hi, tuple(w), literal(concat, w)))
        val = prod(x[-1] for x in factors)
        by_set[S] = val
        if factors:
            if val:
                choices.extend(factors)
            else:
                choices.append(min((x for x in factors if x[-1] == 0),
                                   key=lambda x: x[2] - x[1]))
    J = {j for _, lo, hi, _, _ in choices for j in range(lo, hi + 1)}
    assert by_set == counts(join(v, gaps), p, rare | set(abundance))
    assert len(J) >= len(rare)
    return choices, J, by_set


def clone_seed(p, q, i):
    m, f = max(p), p[0]
    rare, ab = alphabet(m, f, i)
    r = f + 1
    w = []
    for a in p:
        if a == r:
            w += rare
        else:
            w.append(ab[a - 1 if a < r else a - 2])
    v, g = split(w, rare)
    cert, J, cs = certificate(v, g, p, rare, ab)
    assert sum(cs.values()) == i
    assert set(range(len(g))) - J
    return v, g, rare, ab, cert, J, cs


def random_gap(ab, cap=3):
    return [RNG.choice(ab) for _ in range(RNG.randrange(cap + 1))] if ab else []


def pad(v, gaps, p, q, rare, ab, cert, J, cs, r):
    m, f, n = max(p), p[0], len(rare)
    free = sorted(set(range(len(gaps))) - J)
    assert free
    at = RNG.choice(free)
    remap = lambda a: a + r if a >= f + n else a
    vv = [remap(a) for a in v]
    aa = tuple(remap(a) for a in ab)
    nr = list(range(f + n, f + n + r))
    RNG.shuffle(nr)
    more = [a for a in nr for _ in range(q - 1)]
    RNG.shuffle(more)
    pref = [random_gap(tuple(a for a in aa if a != aa[f - 1])) for _ in nr]
    # New prefix gaps, old gaps (one split by new rare positions), all
    # old selected gap words held fixed; arbitrary remaining free words.
    g0 = [[remap(a) for a in g] if j in J else random_gap(aa)
          for j, g in enumerate(gaps)]
    v1 = nr + vv[:at] + more + vv[at:]
    g1 = pref + g0[:at] + [random_gap(aa) for _ in range(len(more) + 1)] + g0[at + 1:]
    rr = tuple(sorted(set(rare) | set(nr)))
    w1 = join(v1, g1)
    nc = counts(w1, p, rr + aa)
    for S, c in cs.items():
        assert nc[tuple(remap(a) for a in S)] == c
    assert sum(nc.values()) == sum(cs.values())
    # Exact certificate selected-gap union after keeping old choices and
    # selecting deficient prefixes for compatible new singleton sets.
    oldJ1 = set()
    for j in J:
        assert j != at
        oldJ1.add(r + j + (len(more) if j > at else 0))
    J1 = set(range(r)) | oldJ1
    assert len(J1) - len(rr) == len(J) - n
    # Every old selected interval still has the same literal count.
    for S, lo, hi, w, c in cert:
        shift_lo = r + lo + (len(more) if lo > at else 0)
        shift_hi = r + hi + (len(more) if hi > at else 0)
        assert not lo <= at <= hi
        if lo == 0:
            shift_lo = 0  # old prefix extends over new prefix gaps
        ww = [a for g in g1[shift_lo:shift_hi + 1] for a in g]
        assert literal(ww, tuple(remap(a) for a in w)) == c
    return True


def delete_one(v, gaps, p, rare, ab, cert, J, cs):
    active = {a for S, c in cs.items() if c for a in S if a in rare}
    inactive = list(set(rare) - active)
    if not inactive or len(rare) <= 1:
        return False
    R = RNG.choice(inactive)
    # Old gap j maps to count of retained rare positions preceding it.
    idx = [0]
    for a in v:
        idx.append(idx[-1] + int(a != R))
    v1 = [a for a in v if a != R]
    g1 = [[] for _ in range(len(v1) + 1)]
    for j, g in enumerate(gaps):
        g1[idx[j]] += g
    J1 = set()
    for S, lo, hi, w, c in cert:
        if R in S:
            continue
        a, b = idx[lo], idx[hi]
        assert all(j in J for j, k in enumerate(idx) if a <= k <= b)
        J1.update(range(a, b + 1))
        assert literal([x for g in g1[a:b + 1] for x in g], w) == c
    assert len(J1) + 1 <= len(J)
    if len(J) < len(gaps):
        assert len(J1) < len(g1)
    rr = tuple(x for x in rare if x != R)
    assert sum(counts(join(v1, g1), p, rr + ab).values()) == sum(cs.values())
    return True


def pattern(m, q):
    # Every maximal run has length >=2, even if shuffled chunks merge.
    chunks = []
    for a in range(1, m + 1):
        rem = q
        while rem:
            options = [d for d in range(2, rem + 1) if rem - d != 1]
            d = RNG.choice(options)
            chunks.append([a] * d)
            rem -= d
    RNG.shuffle(chunks)
    p = tuple(a for c in chunks for a in c)
    if p[0] == m:
        p = tuple(m + 1 - a for a in p)
    return p


def main():
    # Exhaustive rank-block arithmetic for all subset sizes and below counts.
    dchecks = 0
    for m in range(2, 31):
        b = m - 1
        for f in range(1, m):
            for s in range(1, m + 1):
                for t in range(f + 1):
                    u = m - s - t
                    if not 0 <= u <= b - f:
                        continue
                    assert t + s >= f + 1
                    assert t == f or t < f < t + s
                    dchecks += 1
    seeds = arbitrary = deleted = 0
    for m in range(2, 6):
        for q in range(2, 7):
            for _ in range(18):
                p = pattern(m, q)
                for i in range(1, 5):
                    v, g, rr, ab, cert, J, cs = clone_seed(p, q, i)
                    pad(v, g, p, q, rr, ab, cert, J, cs, RNG.randint(1, 3))
                    seeds += 1
                n = RNG.randint(1, 6)
                rr, ab = alphabet(m, p[0], n)
                v = [a for a in rr for _ in range(q)]
                RNG.shuffle(v)
                g = [random_gap(ab, 5) for _ in range(len(v) + 1)]
                cert, J, cs = certificate(v, g, p, rr, ab)
                if delete_one(v, g, p, rr, ab, cert, J, cs):
                    deleted += 1
                if len(J) < len(g):
                    pad(v, g, p, q, rr, ab, cert, J, cs, RNG.randint(1, 3))
                    arbitrary += 1
    print(f"PASS rank blocks {dchecks}; clone seeds/padding {seeds}; arbitrary certificates/padding {arbitrary}; inactive deletions {deleted}")


if __name__ == '__main__':
    main()
