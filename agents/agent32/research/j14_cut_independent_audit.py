#!/usr/bin/env python3
"""Independent exact audit of A104's J=14 local separator boundary.

Reconstruct all integer profiles and the quadratic cut without importing
A104's Python verifier. Inputs are the pinned Lean source and pencil census.
"""
from pathlib import Path
import re
import sys


def profiles(total, cap=18, k=6):
    if total < 0 or cap < 0:
        return
    if k == 1:
        if total <= cap:
            yield (total,)
        return
    for n in range(min(total // k, cap) + 1):
        for tail in profiles(total - n * k, cap - n, k - 1):
            yield tail + (n,)


def choose2(n):
    return n * (n - 1) // 2


def local_cut(t, p):
    a, b, c, d, e, f = p
    return (
        -15 + 100 * (a + b + c - d - e - f)
        + 61 * choose2(a) + choose2(b) + 92 * choose2(c)
        + 75 * choose2(d) + 6 * choose2(e) + 37 * choose2(f)
        + 18*a*b - 100*a*c + 4*a*d - 14*a*e + 100*a*f
        - 14*b*c - 24*b*d + 10*b*e + 37*b*f
        + 100*c*d - 7*c*e - 100*c*f - 67*d*e + 13*d*f - 60*e*f
        + (-100 if t == 1 else 100)
        + t * (12*a - 44*b + 46*c + 100*(d + e + f))
    )


def lean_excluded(path):
    source = Path(path).read_text()
    block = source.split("def excluded : List P := [", 1)[1].split("]", 1)[0]
    rows = re.findall(
        r"\u27e8\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*\u27e9",
        block,
    )
    return {tuple(map(int, row)) for row in rows}


def catalog(path):
    result = set()
    for line in Path(path).read_text().splitlines():
        if not line.startswith("P "):
            continue
        p = tuple(map(int, line.split()[1:7]))
        assert len(p) == 6 and all(0 <= x < 16 for x in p)
        assert sum((i + 1) * x for i, x in enumerate(p)) == 29
        assert 5 <= sum(p) <= 17
        result.add(p)
    return result


def main(lean_path, census_path):
    excluded = lean_excluded(lean_path)
    assert len(excluded) == 38
    unit = catalog(census_path)
    assert len(unit) == 367
    assert not (excluded & unit)

    negatives = {0: set(), 1: set(), 2: set()}
    valid_counts = {}
    for t in range(3):
        valid = 0
        for p in profiles(12 + 17*t):
            if sum(p) > 18 or (t == 0 and sum(p) < 3) or sum(p[:5]) == 0:
                continue
            valid += 1
            if local_cut(t, p) < 0:
                negatives[t].add(p)
        valid_counts[t] = valid

    assert not negatives[0] and not negatives[2]
    assert negatives[1] == excluded
    assert all(sum(p) < 18 for p in excluded)
    assert all(p not in unit for p in excluded)

    full_support = {
        p for p in profiles(29) if sum(p) == 18 and sum(p[:5]) > 0
    }
    assert full_support and not (full_support & excluded)

    print("profile counts:", valid_counts)
    print("negative profiles by t:", {t: len(v) for t, v in negatives.items()})
    print("excluded profiles:", len(excluded), "catalog profiles:", len(unit))
    print("PASS: exact 38-set equality, catalog disjointness, and full-support relaxation")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: audit_j14cut_independent.py J14Cut104.lean lacunary.out")
    main(sys.argv[1], sys.argv[2])
