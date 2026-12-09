#!/usr/bin/env python3
"""Literal C7 fixed-center two-color witness. Not a full game winner."""
from itertools import product
Q=range(5)
T=['1231220022333432242210012','4341342402100001000010000',
   '2244222000330002204033111','1311323040334432244223011',
   '1331340442133032002210012','3344322442300111001013011',
   '3311122000330002200010000']
def f(i,a,c): return int(T[i][5*a+c])
assert all(f(i,a,c) not in (a,c) for i,a,c in product(range(7),Q,Q))
n=0
for w in product(Q,repeat=7):
    if w[0]>=2 or any(w[i]==w[(i+1)%7] for i in range(7)): continue
    n+=1
    assert any(f(i,w[i-1],w[(i+1)%7])==w[i] for i in range(7))
assert n==6552
assert [T[0].count(str(b)) for b in Q]==[4,4,10,5,2]
masks=[sum(1<<j for j,(a,c) in enumerate(product([x for x in Q if x!=b],repeat=2)) if f(0,a,c)==b) for b in range(2)]
assert masks==[12291,20485] and all(m.bit_count()==4 for m in masks)
print("PASS: 6552 proper worlds; two four-hit center colors")
