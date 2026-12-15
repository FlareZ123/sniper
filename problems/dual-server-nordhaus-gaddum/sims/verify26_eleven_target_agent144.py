#!/usr/bin/env python3
"""Exact arithmetic used by the eleven-target covering proof.
Dependency: order27_high_agent30.py, pinned blob fb6578c28b8f86cb2631be0b644037772f8e8b60.
"""
from itertools import product
from order27_high_agent30 import cost

caps = (20,9,7,4,2,1,1,1,0,0,0,0)
for y, cap in enumerate(caps):
    for x in range(cap+1):
        assert cost(23,7,4,(8,3),3,(2,1),0,3,2,1,x,y) <= 4, (x,y)
assert min(sum(caps[y]+1 for y in ys)
           for ys in product(range(1,7), repeat=3) if sum(ys)<=9) == 15
assert min(sum(caps[y]+1 for y in ys)
           for ys in product(range(1,5), repeat=3) if sum(ys)<=8) >= 18
survivors = set()
for s in product(range(6), repeat=3):
    if sum(s)!=5:
        continue
    y = tuple(5-i for i in s)
    if 0 not in y and sum(caps[j]+1 for j in y)<=14:
        survivors.add(tuple(sorted(s, reverse=True)))
assert survivors == {(3,1,1),(2,2,1)}, survivors
print("PASS: recolor caps, trace thresholds and five-singleton residual partitions")
