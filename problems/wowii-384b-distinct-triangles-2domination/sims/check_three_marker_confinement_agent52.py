#!/usr/bin/env python3
"""Read exact residual profiles from the pinned compact certificate.

This checks coverage of the analytic theorem, not the preceding integer
certificates or the theorem's graph-theoretic reasoning.
"""
import gzip
import hashlib
from pathlib import Path
import sys

prior = Path(__file__).resolve().parent / "odd-matching-switch-agent3"
sys.path.insert(0, str(prior))
from verify import profiles

blob = (prior / "compact-m3.gz").read_bytes()
assert hashlib.sha1(b"blob " + str(len(blob)).encode() + b"\0" + blob).hexdigest() == "c0b91ccb66f0d9d508b3f069405e3ca3c164164f"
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

rows = {}
for h in range(13, 24, 2):
    q = (h + 1) // 2 - 3
    rows[h] = []
    for prof in profiles(q):
        tag = get()
        if tag == 1:
            rows[h].append(prof)
        elif tag == 2:
            get()
        elif tag >= 3:
            for _ in range(2 * (tag - 2) + 3):
                get()
assert i == len(data)
assert [len(rows[h]) for h in range(13, 24, 2)] == [1, 8, 16, 16, 14, 4]
expected = {
    21: [(0,0,1,2,5,2),(0,0,1,2,6,2),(0,0,2,1,3,4),
         (0,0,2,2,5,3),(1,0,0,1,5,2),(1,0,0,1,6,2),
         (1,0,1,1,3,4),(1,0,1,1,4,3),(1,0,1,1,4,4),
         (1,0,1,1,5,3),(2,0,0,0,4,4),(2,0,0,0,5,3),
         (2,0,0,0,5,4),(2,0,0,0,6,4)],
    23: [(1,0,1,1,4,4),(1,0,1,1,5,3),(2,0,0,0,5,4),(2,0,0,0,6,4)],
}
assert all(rows[h] == p for h,p in expected.items())
regular = exceptional = 0
for h, group in expected.items():
    for a,u,z,b,s,t in group:
        if u == 0 and a+b == 2 and s <= 6:
            regular += 1
        else:
            assert (h,a,u,z,b,s,t) == (21,0,0,2,1,3,4)
            exceptional += 1
assert (regular, exceptional) == (17,1)
print("Pinned m=3 blob verified; full compact byte consumption.")
print("Residual m=3 counts by h: 1, 8, 16, 16, 14, 4.")
print("Final 18 profiles match exactly: 17 main theorem + 1 exceptional.")
print("Remaining m=3 profiles: 0 (conditional on prior certificates and analytic proof).")
