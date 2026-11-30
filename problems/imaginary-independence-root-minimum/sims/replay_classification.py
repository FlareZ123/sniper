#!/usr/bin/env python3
"""Verify the finite classification replay outputs using exact arithmetic."""
import sys
import re
from collections import Counter
from itertools import permutations
from minimum_imaginary import gcd_degree_Q

p = [1,13,44,61,70,56,28,8,1]
assert gcd_degree_Q(p[::2],p[1::2]) == 1
assert sum((-1)**j*c for j,c in enumerate(p[::2])) == 0
assert sum((-1)**j*c for j,c in enumerate(p[1::2])) == 0

def canonical(edges):
    support = sorted(set().union(*map(set,edges)))
    return len(support), min(
        tuple(sorted(tuple(sorted((perm[support.index(a)],perm[support.index(b)])))
                     for a,b in edges))
        for perm in permutations(range(len(support)))
    )

def main():
    if len(sys.argv) != 5:
        raise SystemExit("usage: replay_classification.py vectors.txt r7.txt r8.txt large.txt")
    counts = Counter()
    with open(sys.argv[1]) as f:
        for line in f:
            r,deg,h,b,*v = map(int,line.split())
            assert (r,deg,h,b) in [(7,1,1,0),(8,1,1,0)]
            assert len(v) == r+1
            counts[r] += 1
    assert counts == {7:117,8:1723}
    with open(sys.argv[2]) as f:
        assert f.read().strip() == "RESULT 13 7 degree=9816831 pass=9 interval=9 shapes=1 roots=0"
    classes = set()
    leaves = 0
    final = None
    with open(sys.argv[3]) as f:
        for line in f:
            if line.startswith("RESULT"):
                final = line.strip()
                continue
            assert line.startswith("ROOT n=13 r=8 ")
            m = re.search(r"rows=([\d,]+) H=([\d,]+) poly=([\d,]+)",line)
            rows,adj,poly = [list(map(int,s.strip(",").split(","))) for s in m.groups()]
            assert adj == [28,28,3,3,3] and poly == p
            assert len(rows) == 5 and all(0 < x < 256 and x.bit_count()==2 for x in rows)
            assert all(not x&y for x in rows[:2] for y in rows[2:])
            edges = [tuple(j for j in range(8) if mask>>j&1) for mask in rows]
            classes.add((canonical(edges[:2]),canonical(edges[2:])))
            leaves += 1
    assert leaves == 43 and len(classes) == 21
    assert Counter(a[0] for a,b in classes) == {2:8,3:7,4:6}
    assert final == "RESULT 13 8 degree=993870 pass=9503 interval=810 shapes=98986 roots=43"
    expected_totals = [
        "TOTAL 9 outside=11 cases=8763301 vectors=22988 mod=4",
        "TOTAL 10 outside=4 cases=31036 vectors=1790 mod=0",
        "TOTAL 11 outside=2 cases=142 vectors=66 mod=0",
        "TOTAL 12 outside=1 cases=1 vectors=1 mod=0",
        "TOTAL 13 outside=1 cases=0 vectors=0 mod=0"
    ]
    totals=[]; mod=0
    with open(sys.argv[4]) as f:
        for line in f:
            if line.startswith("MOD"):
                r,*v = map(int,line.split()[1:])
                assert r == 9 and len(v) == r+1
                assert gcd_degree_Q(v[::2],v[1::2]) == 0
                mod += 1
            else:
                totals.append(line.strip())
    assert mod == 4 and totals == expected_totals
    print("CLASSIFICATION PASSED: 21 isomorphism classes; only imaginary roots ±i")

if __name__ == "__main__":
    main()
