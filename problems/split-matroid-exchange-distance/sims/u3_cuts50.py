"""Replay the literal graph-cut certificates emitted by u3_kernel50.
Usage: python3 u3_cuts50.py cuts3.txt cuts5.txt cuts7.txt
The C++ enumerator supplies coverage; this checker checks each positive cut
without any assumption about the matching of doubled literal labels.
"""
from itertools import combinations
import sys
import hashlib

expected = {3: 2, 5: 42, 7: 36}
seen = {n: 0 for n in expected}
for path in sys.argv[1:]:
    raw = open(path, "rb").read()
    for line in raw.decode().splitlines():
        ns, a, b, sm = line.split()
        n, S = int(ns), int(sm)
        assert n in expected and 0 < S < (1 << n) - 1
        edges = tuple(combinations(range(n), 2))
        def parse(t):
            h, e = t.split(":")
            h, e = tuple(map(int, h)), tuple(map(int, e))
            assert len(h) == 3 and all(0 <= i < n for i in h)
            assert len(e) == len(edges) and all(0 <= v <= 3 for v in e)
            assert all(h.count(i) + sum(v for p,v in zip(edges,e) if i in p) == 3
                       for i in range(n))
            return h,e
        hx, x = parse(a)
        hy, y = parse(b)
        assert all(i != j for i,j in zip(hx,hy))
        T = ((1 << n)-1) ^ S
        def inside(g,M):
            return sum(v for (i,j),v in zip(edges,g) if M>>i&1 and M>>j&1)
        ux = inside(x,S)+inside(x,T)
        uy = inside(y,S)+inside(y,T)
        sd = sum(((S>>i)^(S>>j))&1 for i,j in zip(hx,hy))
        ub2 = ux+uy+sd
        assert ub2 <= 3 or (ub2 <= 5 and
            ((inside(x,S)==inside(y,S)==0) or (inside(x,T)==inside(y,T)==0)))
        seen[n] += 1
    print(path, hashlib.sha256(raw).hexdigest())
assert seen == expected, seen
print("PASS", seen)
