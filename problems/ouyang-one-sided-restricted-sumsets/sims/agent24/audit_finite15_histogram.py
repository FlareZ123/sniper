#!/usr/bin/env python3
"""Aggregate exact n=15 scalar-histogram receipts for primes 53..251.

Each input file is p<prime>.csv, emitted by histdual.cpp compiled with SIZE=15.
A row with pass4>0 is a surviving necessary-condition multiplicity profile;
minw is the smallest maximum difference multiplicity among those profiles.
This screening census is not itself the full finite-field exclusion.
"""
import csv
import glob
import json
import os
import sys

def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, int(n ** 0.5) + 1))

directory, p0, p1 = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
expected = [p for p in range(p0, p1 + 1) if is_prime(p)]
files = sorted(glob.glob(os.path.join(directory, "p*.csv")))
by_name = {}
for path in files:
    name = os.path.basename(path)
    try:
        p = int(name[1:-4])
    except ValueError:
        raise SystemExit(f"unexpected artifact filename: {name}")
    if p in by_name:
        raise SystemExit(f"duplicate artifact for p={p}")
    by_name[p] = path
if sorted(by_name) != expected:
    raise SystemExit(f"prime artifact coverage mismatch: missing={sorted(set(expected)-set(by_name))}, extra={sorted(set(by_name)-set(expected))}")

seen = set()
survivors = []
for p, path in sorted(by_name.items()):
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.reader(f):
            if not row:
                continue
            if len(row) != 9:
                raise SystemExit(f"malformed row in {path} ({len(row)} fields): {row}")
            rp, r, m, total, pass1, pass2, pass3, pass4, minw = map(int, row)
            if rp != p or not (14 <= r <= 24 and 15 <= m <= 26):
                raise SystemExit(f"out-of-range row in {path}: {row}")
            key = (p, r, m)
            if key in seen:
                raise SystemExit(f"duplicate histogram row: {key}")
            seen.add(key)
            if minw < 1 or minw > 15 or pass4 < 0:
                raise SystemExit(f"invalid histogram summary: {row}")
            if pass4:
                survivors.append((p, r, m, pass4, minw))

small = [x for x in survivors if x[4] < 8]
by_prime = {p: [] for p in expected}
for x in survivors:
    by_prime[x[0]].append(x)
print(f"prime_count={len(expected)}")
print(f"histogram_rows={len(seen)}")
print(f"surviving_profiles={len(survivors)}")
print(f"profiles_with_max_multiplicity_below_8={len(small)}")
for p in expected:
    xs = by_prime[p]
    if xs:
        print(f"p={p}: rows={len(xs)} min_w={min(x[4] for x in xs)} "
              f"r_m={[(x[1], x[2]) for x in xs]}")
for x in small:
    print("LOW_MULTIPLICITY", *x)
