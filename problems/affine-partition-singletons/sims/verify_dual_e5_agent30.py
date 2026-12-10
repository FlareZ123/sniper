#!/usr/bin/env python3
"""Exact integer verifier for the F17 mass-204 e=5 obstruction.

No numerical optimization or third-party dependency is needed. The certificates
are fixed integer Farkas vectors; feasibility was explored using scipy/HiGHS.
"""
from itertools import combinations
from math import comb
from pathlib import Path
import json, gzip


def hist(W, E, k=6):
    if W < 0 or E < 0:
        return
    if k == 1:
        if E == 5 * W:
            yield (W,)
        return
    cost = k * (6 - k)
    for n in range(min(W // k, E // cost if cost else W // k) + 1):
        for h in hist(W - n * k, E - n * cost, k - 1):
            yield h + (n,)


def patterns(total, cap=18, k=6):
    if total < 0 or cap < 0:
        return
    if k == 1:
        if total <= cap:
            yield (total,)
        return
    for n in range(min(total // k, cap) + 1):
        for p in patterns(total - n * k, cap - n, k - 1):
            yield p + (n,)


def direction_profiles(T, V):
    # t>=4 would contribute at least 12 to V; here V is 8 or 10.
    for n3 in range(V // 6 + 1):
        n2 = (V - 6 * n3) // 2
        n1 = T - 3 * n3 - 2 * n2
        n0 = 307 - n1 - n2 - n3
        ts = (n0, n1, n2, n3) if n3 else (n0, n1, n2)
        if min(ts) >= 0:
            yield ts


def features(p):
    return (1, *p, *(comb(x, 2) for x in p),
            *(p[i] * p[j] for i, j in combinations(range(6), 2)))


def rhs(h, ts):
    return (307, *(18 * x for x in h), *(comb(x, 2) for x in h),
            *(h[i] * h[j] for i, j in combinations(range(6), 2)), *ts)


def columns(ts):
    for t, n in enumerate(ts):
        if n == 0:
            continue
        for p in patterns(12 + 17 * t):
            if sum(p[:5]) == 0 or (t == 0 and sum(p) < 3):
                continue
            yield features(p) + tuple(int(t == j) for j in range(len(ts)))


def dot(x, y):
    assert len(x) == len(y)
    return sum(a * b for a, b in zip(x, y))


def verify(data):
    expected = {(V, ts) for V in (8, 10) for ts in direction_profiles(102, V)}
    assert len(data) == len(expected) == 4
    observed = set()
    for rec in data:
        V, ts = rec['V'], tuple(rec['ts'])
        assert (V, ts) in expected and (V, ts) not in observed
        observed.add((V, ts))
        E = 13 + 17 * (20 - V)
        hlist = [h for h in hist(301, E)
                 if sum(h[:5]) >= 31 and h[5] <= 33 and sum(h) >= 59]
        assert len(hlist) == {8:1107, 10:146}[V]
        cs = list(columns(ts))
        assert len(cs) == {3:4067, 4:7024}[len(ts)]
        ys = rec['universal']
        assert not rec['individual']
        for y in ys:
            assert all(type(a) is int for a in y)
            assert min(dot(y, c) for c in cs) >= 0
        for h in hlist:
            assert any(dot(y, rhs(h, ts)) < 0 for y in ys), (V, ts, h)
        print(f'V={V} t={ts}: {len(hlist)} histograms, {len(cs)} columns, {len(ys)} exact cuts; all excluded')
    assert observed == expected


if __name__ == '__main__':
    verify(json.loads(gzip.decompress(Path(__file__).with_name('seventeen204_e5_certificates.json.gz').read_bytes())))
