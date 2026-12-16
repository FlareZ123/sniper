#!/usr/bin/env python3
"""Verify complete disjoint row coverage of Agent58 type-3 packing runs."""
import hashlib
import sys
from collections import Counter

def sha(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def main():
    mode, inp, *files = sys.argv[1:]
    assert mode in ("marked", "split", "split2") and files
    n = 3899115 if mode == "split2" else 1412200
    expected = (2138514,1570146,190455) if mode == "split2" else (753427,580139,78634)
    digest = ("589da44bffc666fd6832e9917fc5e0603de30aff5bb38b029c2095dfff9d9c35"
              if mode == "split2" else "1319dfde1e7d595863a9d1122b1197377e9e61072ebf38e647823d3581ca6875")
    assert sha(inp) == digest
    with open(inp) as f:
        kinds = [int(x.split()[0]) for x in f]
    assert len(kinds) == n
    cols = 10 if mode == "marked" else 9
    leaf = 7 if mode == "marked" else 5
    totals = [0]*cols
    counts = Counter()
    seen = bytearray(n)
    marked = 0
    for p in files:
        h = hashlib.sha256()
        count = 0
        with open(p,"rb") as f:
            for line in f:
                h.update(line)
                a = list(map(int,line.split()))
                assert len(a) == cols and all(v >= 0 for v in a)
                i,k = a[:2]
                assert i < n and not seen[i] and kinds[i] == k
                seen[i] = 1
                counts[k] += 1
                marked += mode == "marked" and a[2] > 0
                totals = [x+y for x,y in zip(totals,a)]
                count += 1
        print(p, count, h.hexdigest())
    assert all(seen) and tuple(counts[k] for k in range(3)) == expected
    print("counts", tuple(counts[k] for k in range(3)))
    if mode == "marked": print("with marked candidates", marked)
    print("column totals (excluding id,k)", totals[2:])
    print("surviving bottom rows", totals[leaf])
    assert totals[leaf] == 0, "relaxed packing witness found"

if __name__ == "__main__":
    main()
