#!/usr/bin/env python3
"""Audit the exact n=15 scalar histogram over every prime 53 <= p <= 251.

Input is the complete CSV emitted by histdual.cpp compiled with SIZE=15.
A row with pass4>0 is a surviving necessary-condition multiplicity profile;
minw records the smallest maximum difference multiplicity among such profiles.
This is a screening certificate, not the full finite-field exclusion.
"""
import csv
import sys

def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, int(n**0.5) + 1))

expected = [p for p in range(53, 252) if is_prime(p)]
seen = set()
survivors = []
with open(sys.argv[1], newline="", encoding="utf-8") as f:
    for row in csv.reader(f):
        if not row:
            continue
        if len(row) != 9:
            raise SystemExit(f"malformed row ({len(row)} fields): {row}")
        p, r, m, total, pass1, pass2, pass3, pass4, minw = map(int, row)
        if p not in expected or not (14 <= r <= 24 and 15 <= m <= 26):
            raise SystemExit(f"out-of-range row: {row}")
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
              f"r_m={[ (x[1],x[2]) for x in xs ]}")
for x in small:
    print("LOW_MULTIPLICITY", *x)
