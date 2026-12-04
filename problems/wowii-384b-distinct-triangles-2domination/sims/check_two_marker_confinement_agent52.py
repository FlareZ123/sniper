#!/usr/bin/env python3
"""Exact compact-profile coverage; analytic proof and old certificates are separate."""
from collections import Counter
import gzip
import hashlib
from pathlib import Path
import sys

prior = Path(__file__).resolve().parent / "odd-matching-switch-agent3"
sys.path.insert(0, str(prior))
from verify import profiles

blob = (prior / "compact-m2.gz").read_bytes()
assert hashlib.sha1(b"blob " + str(len(blob)).encode() + b"\0" + blob).hexdigest() == "1c95422fc79e4c44f1b25cb584dd38ed021325d5"
data = gzip.decompress(blob)
i = 0

def get():
    global i
    n = shift = 0
    while True:
        assert i < len(data) and shift <= 128
        b = data[i]
        i += 1
        n |= (b & 127) << shift
        if b < 128:
            return n
        shift += 7

def reason(prof):
    a,u,z,b,s,t = prof
    if u or a+b != 2:
        return None
    if z:
        return "positive_z"
    if a == 0:
        return "a0"
    if a == 1 and (t != 2 or s < 6):
        return "a1"
    if a == 2 and (t < 2 or s < {2:7,3:6,4:5}.get(t,0)):
        return "a2"
    return None

counts = Counter()
by_h = []
regular_remaining = 0
for h in range(13, 24, 2):
    total = excluded = 0
    for prof in profiles((h+1)//2-2):
        tag = get()
        if tag == 1:
            total += 1
            r = reason(prof)
            if r:
                excluded += 1
                counts[r] += 1
            elif prof[1] == 0 and prof[0]+prof[3] == 2:
                regular_remaining += 1
        elif tag == 2:
            get()
        elif tag >= 3:
            for _ in range(2*(tag-2)+3):
                get()
    by_h.append((total,excluded,total-excluded))
    print(f"h={h}: input {total}, excluded {excluded}, remaining {total-excluded}")
assert i == len(data)
assert by_h == [(63,27,36),(96,52,44),(103,57,46),(83,46,37),(66,33,33),(52,25,27)]
assert counts == {"positive_z":140,"a0":11,"a1":35,"a2":54}
assert regular_remaining == 25
print("Pinned m=2 compact blob verified; complete byte consumption.")
print("Exclusions: positive_z=140, a0=11, a1=35, a2=54; total=240.")
print("Residual m=2: 223 (25 regular); overall: 1191 + 223 = 1414.")
