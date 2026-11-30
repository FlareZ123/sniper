#!/usr/bin/env python3
"""Exact proof replay for the 3-connected cubic strengthening."""
from itertools import combinations
from runpy import run_path
from pathlib import Path
group = run_path(str(Path(__file__).with_name("review-b-agent3.py")))["group"]
E=[(0,3),(0,10),(0,14),(1,4),(1,5),(1,13),(2,7),(2,12),(2,17),
   (3,8),(3,13),(4,9),(4,16),(5,6),(5,9),(6,7),(6,16),(7,16),
   (8,10),(8,14),(9,15),(10,17),(11,12),(11,14),(11,15),(12,15),(13,17)]
n=18
A=[set() for _ in range(n)]
for u,v in E:
    assert u!=v and v not in A[u]
    A[u].add(v);A[v].add(u)
assert all(len(a)==3 for a in A)
for i,j in combinations(range(n),2):
    seen={i,j}
    Q=[next(v for v in range(n) if v not in seen)]
    seen.update(Q)
    while Q:
        v=Q.pop()
        for w in A[v]-seen:
            seen.add(w);Q.append(w)
    assert len(seen)==n
print("all 153 two-vertex deletions connected")
W4,b4=group(n,E,4)
W5,b5=group(n,E,5)
W6,b6=group(n,E,6)
assert not W4
assert len(W5)==1 and b5==0
assert W5[0]==[(0,1,1,8,17),(1,1,10,10,10),(1,3,3,13,13),
              (2,4,5,14,14),(6,7,14,14,16),(9,9,11,12,14),(9,14,15,15,15)]
assert len(W6)==69 and b6==86
assert any((1,4,5,7,9,12) in C for C in W6)
print("PASS: gon=5, mfgon=6, vertex connectivity 3")
