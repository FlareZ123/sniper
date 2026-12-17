#!/usr/bin/env python3
"""Exact normalized support and heavy-profile checks for capped recharts.
All arithmetic is integral or mod 17; no solver, no randomized pruning.
"""
from itertools import combinations, product
from math import prod, comb

valid = []
tested = 0
for L in combinations(range(2,17),7):
    tested += 1
    T = (0,1)+L
    d = [prod((z-y)%17 for y in T if y!=z)%17 for z in T]
    assert all(d)
    if len({x*x%17 for x in d[2:]}) != 1:
        continue
    r = [d[2]*pow(x,-1,17)%17 for x in d[:2]]
    valid.append((L,tuple(min(x,17-x) for x in r)))
assert tested == 6435
assert valid == [
 ((2,3,5,9,10,14,16),(1,8)),
 ((2,4,8,9,13,15,16),(8,1)),
 ((2,6,7,9,11,12,16),(8,8))]
table = set()
for D,L,c in product(range(17),repeat=3):
    R = [(D+L*s+c*pow(s,8,17))%17 for s in range(17)]
    if sum(R)==34:
        table.add((D,L,min(c,17-c),sum(comb(r,2) for r in R)))
assert table == {(2,0,0,17),(2,0,1,25),(2,0,2,49),
                 (10,0,7,69),(10,0,8,53)}
for D,c in product(range(17),(4,13)):
    assert sum((D+c*pow(s,8,17))%17 for s in range(17))!=51
assert sum((11+9*pow(s,8,17))%17 for s in range(17))==51
assert sum(comb((11+9*pow(s,8,17))%17,2) for s in range(17))==87
print("PASS normalized support census: 6435, three supports; exact row tables")
