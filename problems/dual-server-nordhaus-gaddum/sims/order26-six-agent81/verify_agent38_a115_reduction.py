#!/usr/bin/env python3
"""Replay order-26 b=6 certificates after removing singleton-triangle profiles."""
from fractions import Fraction as F
from pathlib import Path
import base64
import gzip
import json
import verify as base
import verify_completion as comp

ROOT = Path(__file__).parent
REMOVED = {"weak": 0, "four_triangle": 0}
ORIG_PROFILES = base.profiles


def profiles_no_weak(d, k, l, count=True):
    q = base.A - d
    for g, hs, cross, caps in ORIG_PROFILES(d, k, l):
        h = hs[0] + hs[1]
        j = hs[2] + hs[3]
        if h == 1 and j == q - 1:
            if count:
                REMOVED["weak"] += 1
            continue
        caps = (0,) + caps[1:]
        yield g, hs, cross, caps


base.profiles = profiles_no_weak
comp.base_profiles = profiles_no_weak
ORIG_FOUR = comp.four_profiles


def four_profiles_no_triangle(d, k, l, sc, count=True):
    q = comp.A - d
    for g, hs, cross, caps in ORIG_FOUR(d, k, l, sc):
        h = hs[0] + hs[1]
        j = hs[2] + hs[3]
        special = h == 1 and g >= 2 and j == q and hs[3] > 0
        if sc == 0 and special:
            if count:
                REMOVED["four_triangle"] += 1
            continue
        yield g, hs, cross, caps


def missing_regions(M, rows):
    present = {row[0] for row in rows}
    return [g for g, multiplicity in enumerate(M) if multiplicity and g not in present]


def replay_compact():
    expected = {
        (d, k, l)
        for d in (5, 6, 7)
        for k in range(base.K[d], d + 1)
        for l in range(base.n - d)
    }
    residual = {(5, 5, 0)} | {(6, 6, l) for l in range(4)}
    seen = set()
    impossible = []
    worst = (F(0), None)
    profiles_checked = 0
    for d in (5, 6, 7):
        data = json.loads(gzip.decompress(base64.b64decode((ROOT / f"compact-d{d}.b64").read_text())))
        for k, l, D, ws, theta, lam in data:
            row = (d, k, l)
            assert row in expected - residual and row not in seen
            seen.add(row)
            cert = dict(
                n=base.n,
                A=base.A,
                d=d,
                k=k,
                l=l,
                denom=D,
                weights=[([a[0], a[1:5], a[5:9]], a[9]) for a in ws],
                theta=theta,
                **{"lambda": lam},
            )
            M = (k, d - k, l, base.n - d - 1 - l)
            rows = list(profiles_no_weak(d, k, l, count=False))
            missing = missing_regions(M, rows)
            if missing:
                impossible.append((row, missing))
                continue
            bound, count = base.check(cert)
            profiles_checked += count
            if bound > worst[0]:
                worst = (bound, row)
    assert seen == expected - residual, (expected - residual - seen, seen - expected)
    print(
        "COMPACT:", len(seen), "rows;", profiles_checked, "profiles checked;",
        len(impossible), "rows impossible after triangle removal; worst", worst[0], "at", worst[1]
    )
    return len(seen), len(impossible)


def replay_four():
    expected = {
        (4, k, l, -1) for k in (3, 4) for l in range(22)
    } | {
        (d, d, l, sc) for d, l in ((5, 0), (6, 2), (6, 3)) for sc in (0, 1)
    }
    data = comp.load(ROOT / "completion-four.b64")
    seen = set()
    impossible = []
    worst = (F(-10**9), None)
    count = 0
    for d, k, l, sc, D, ws, theta, lam in data:
        key = (d, k, l, sc)
        assert key in expected and key not in seen
        seen.add(key)
        M = (k, d - k, l, comp.n - d - 1 - l)
        rows = list(four_profiles_no_triangle(d, k, l, sc, count=False))
        missing = missing_regions(M, rows)
        if missing:
            impossible.append((key, missing))
            continue
        value, np = comp.check(M, 2, 0, D, ws, theta, lam, four_profiles_no_triangle(d, k, l, sc))
        count += np
        if value > worst[0]:
            worst = (value, key)
    assert seen == expected
    print(
        "FOUR:", len(seen), "rows;", count, "profiles checked;",
        len(impossible), "rows impossible after triangle removal; worst", worst[0], "at", worst[1]
    )
    return len(seen), len(impossible)


def replay_five(l):
    expected = {
        ((a, b, 6 - a - b, l, 19 - l), repair)
        for a in range(7)
        for b in range(7 - a)
        for repair in (0, 1)
        if not repair or 6 - a - b > 0
    }
    data = comp.load(ROOT / f"completion-five-l{l}.b64")
    seen = set()
    impossible = []
    triangle_rows = 0
    worst = (F(-10**9), None)
    count = 0
    for M, repair, D, ws, theta, lam in data:
        M = tuple(M)
        key = (M, repair)
        assert key in expected and key not in seen
        seen.add(key)
        if repair == 0 and M[2] > 0:
            triangle_rows += 1
            continue
        rows = list(comp.five_profiles(M, repair))
        missing = missing_regions(M, rows)
        if missing:
            impossible.append((key, missing))
            continue
        value, np = comp.check(M, 3, repair, D, ws, theta, lam, comp.five_profiles(M, repair))
        count += np
        if value > worst[0]:
            worst = (value, key)
    assert seen == expected
    print(
        f"FIVE l={l}:", len(seen), "rows;", count, "profiles checked;",
        triangle_rows, "repair=0/T2 rows excluded by A115;",
        len(impossible), "rows impossible after profile reduction; worst", worst[0], "at", worst[1]
    )
    return len(seen), triangle_rows, len(impossible)


def main():
    replay_compact()
    replay_four()
    replay_five(0)
    replay_five(1)
    print("REMOVED PROFILES:", REMOVED)


if __name__ == "__main__":
    main()
