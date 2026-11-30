#!/usr/bin/env python3
"""Exact local certificate: triangular local locating-domination density >= 7/33.
Only standard-library integer arithmetic; no optimizer or external data needed.
"""
from itertools import product
DIRECTIONS = [(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]
POINTS = sorted((x,y) for x,y in product(range(-2,3), repeat=2)
                if max(abs(x),abs(y),abs(x-y)) <= 2)
INDEX = {p:i for i,p in enumerate(POINTS)}
PSET = set(POINTS)
SCALE, BOUND = 53064,11256
# (coefficient, first support mask, second support mask).
TERMS = [
    (-781, 2, 16), (-744, 1, 16), (-3971, 16, 512),
    (-470, 12, 320), (46, 40, 513), (-86, 12, 160),
    (-58, 72, 1152), (-256, 18, 528), (-570, 10, 288),
    (368, 40, 1280), (-106, 21, 552), (-13, 517, 1282),
    (-882, 161, 5136), (242, 133, 4176), (550, 1153, 1154),
    (-184, 148, 4672), (1498, 524, 5136), (32, 194, 5124),
    (-1402, 322, 1281), (-184, 644, 4176), (-184, 4161, 10241),
    (-148, 515, 1296), (-202, 322, 5136),
]
def shift(s,v):return {(x+v[0],y+v[1]) for x,y in s}
def support(mask):return {p for i,p in enumerate(POINTS) if mask>>i&1}
def mask(s):return sum(1<<INDEX[p] for p in s)
def transforms(s):
    for flip in range(2):
        t={(y,x) for x,y in s} if flip else set(s)
        for _ in range(6):
            yield t
            t={(x-y,x) for x,y in t}
def canonical(s):
    return min(tuple(sorted(shift(t,(-min(t)[0],-min(t)[1])))) for t in transforms(s))
BALL = {(0,0),*DIRECTIONS}
TEMPLATES = [BALL] + [(BALL^shift(BALL,d))|{(0,0),d} for d in DIRECTIONS[:3]]
LOCAL = sorted({mask(shift(s,v)) for v in POINTS for s in TEMPLATES if shift(s,v)<=PSET})
assert len(POINTS)==19 and len(LOCAL)==19
# Local inequality SCALE*x(0) - BOUND - sum(coeff*(symmetrized monomial differences)) >= 0.
energy = [0]*(1<<len(POINTS))
energy[0] = -BOUND
energy[1<<INDEX[(0,0)]] += SCALE
for coeff,p,q in TERMS:
    a,b=support(p),support(q)
    assert a and b and canonical(a)==canonical(b), (p,q)
    for t in transforms(a): energy[mask(t)]-=coeff
    for t in transforms(b): energy[mask(t)]+=coeff
# Exact subset zeta transform evaluates the polynomial at every binary pattern.
for j in range(len(POINTS)):
    step=1<<j
    for base in range(0,len(energy),2*step):
        for i in range(base,base+step): energy[i+step]+=energy[i]
valid=0; minimum=None
for m,e in enumerate(energy):
    if all(m&c for c in LOCAL):
        valid+=1
        minimum=e if minimum is None else min(minimum,e)
        assert e>=0, (m,e)
assert valid==487786 and minimum==0
assert 33*BOUND==7*SCALE
# Explicit upper construction: (x mod 3,y mod 3) in {(0,0),(0,1)}.
C={(0,0),(0,1)}
for v in product(range(3),repeat=2):
    for s in TEMPLATES:
        assert any(((x+v[0])%3,(y+v[1])%3) in C for x,y in s)
print(f'PASS: {valid} admissible masks; minimum residual {minimum}; exact lower 7/33; upper 2/9.')
