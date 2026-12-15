#!/usr/bin/env python3
"""Replay the exact finite inputs of Agent 75's analytic order-26 (9,4) proof.
Pinned canonical recurrence: order27_high_agent30.py blob fb6578c28b8f86cb2631be0b644037772f8e8b60.
The graph proof is in ../im-results/order26-coverage-agent75.md; this is not a graph census.
"""
from fractions import Fraction as Q
from math import comb
from order27_high_agent30 import cost

RECTANGLES = [
    (3,1,2,4), (2,1,5,5), (3,0,0,11),
    (3,1,0,7), (1,1,10,5), (1,1,5,6),
]
checked=0
for r,s,xmax,ymax in RECTANGLES:
    for x in range(xmax+1):
        for y in range(ymax+1):
            c=cost(23,7,4,(9,4),3,(2,1),0,3,r,s,x,y)
            assert c<=7-r-s, (r,s,x,y,c)
            checked+=1
pair=13*comb(5,2)+9*comb(4,2)
triple=13*comb(5,3)+9*comb(4,3)
assert pair==184 and pair<6*comb(9,2)
assert triple==166 and triple<2*comb(9,3)
avoid=13*Q(comb(5,3),comb(8,3))+8*Q(5,8)*Q(comb(4,3),comb(7,3))
assert avoid==Q(81,28) and avoid<3
assert 21*4+2*6<10*10
assert 35*6>pair
assert 23*5+1-11*10==6
assert 5*2>6
for dz in range(11,17):
    assert 22-dz>5 and 21-dz<=10
assert 22-17==5 and 21-17<=5
assert 22-10>5+1
assert 6>5
assert 8*7>13*4
assert 6-5==1
assert 10*4>9*4+1
print(f"PASS: {checked} exact repair states; degree-nine pair/triple averages {pair}, {triple}; avoid-blue mean {avoid}; both exterior sizes closed analytically")
