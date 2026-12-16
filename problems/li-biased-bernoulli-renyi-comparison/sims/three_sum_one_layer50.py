#!/usr/bin/env python3
"""Exact 3-sum scalar and K4 interface-census certificate."""
from fractions import Fraction as Q
from itertools import combinations
g=Q(45,64);e=Q(5,16);s=g*g
assert Q(7,2)*g**4==Q(28704375,33554432)<1
# Each K4 factor: triangle T on 3 vertices plus 3 star spokes.
# Triangle-interface line state counts and weights:
A=g**3              # full rank3 on 3 external spokes
B=3*g*e**2          # rank1 external sets avoiding triangle span
C=[g*g*e]*3         # rank2 external sets with each of 3 line states
D=[C[(i+1)%3]+C[(i+2)%3] for i in range(3)]
assert all(d==2*g*g*e for d in D)
Z=A*B+B*A+sum(C[i]*D[i] for i in range(3))
assert Z==12*g**4*e**2
# Direct binary representation of the pushout of two K4 factors:
# coordinates (t0,t1,u1,u2), six spokes in F2^4
cols=[4,5,7,8,9,11]
def rank(mask):
    piv=[0]*4
    for i,x in enumerate(cols):
        if mask>>i&1:
            while x:
                k=x.bit_length()-1
                if piv[k]:x^=piv[k]
                else:piv[k]=x;break
    return sum(bool(v) for v in piv)
bases=sum(rank(sum(1<<j for j in c))==4 for c in combinations(range(6),4))
assert bases==12
assert Z==bases*g**4*e**2
print("PASS: binary 3-sum exact gluing and 7g^4/2<1")
