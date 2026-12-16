#!/usr/bin/env python3
"""Finite certificates for the exact period/preperiod companion theorem.
Run from sims/ (with Python assertions enabled); the first verifier supplies
independent set-mex recurrence and the initial translating-front words.
No extrapolation in m is made: the manuscript proves the all-m induction.
"""
from verify_fronts104 import grundy, mex, S, L, R

m0 = 35
c0 = 84*m0+32
t0 = m0-7
r0 = 17+5*t0
G = grundy(c0, (r0+25)*c0)
profiles = {}
for i in range(-1,18):
    n = (r0+i)*c0+179*(t0+i//5)
    profiles[i] = (G[n:n+12], G[n+400:n+1300], G[n+1300:n+1312])

def C(i,y):
    a,b,d = profiles[i]
    return a[y%12] if y<400 else b[y-400] if y<1300 else d[(y-1300)%12]

def delta(i):
    return 179 if i%5==0 else 0

for y in range(-12,1344):
    assert C(-1,y)==(R(4,y) if y<809 else L(0,y-799)), ('anchor',y)
for i in range(18):
    for y in range(-12,1344):
        assert C(i,y)==mex([C(i-1,y+delta(i))]+[C(i,y-s) for s in S]), ('rec',i,y)
for i in range(-1,17):
    for y in range(12):
        assert C(i,1320+y)==C(i+1,1320+y-8-delta(i+1)-1200), ('wrap',i,y)
for y in range(-12,1344):
    assert C(17,y)==C(17,y%12), ('pure',y)
for y in range(12):
    assert C(17,y)==mex([C(17,(y-8)%12)]+[C(17,(y-s)%12) for s in S]), ('pure mex',y)
for p in range(1,12):
    assert any(C(17,y)!=C(17,(y+p)%12) for y in range(12))
    assert any((C(17,y)==0)!=(C(17,(y+p)%12)==0) for y in range(12))
assert ''.join(str(C(17,y)) for y in range(12)) == '010123401232'
assert (C(16,703),C(16,715)) == (6,2)
assert (C(16,694),C(16,706)) == (5,0)
for y in range(704,1344):
    assert C(16,y)==C(16,y+12), ('nim last',y)
for y in range(695,1344):
    assert (C(16,y)==0)==(C(16,y+12)==0), ('outcome last',y)
print('PASS: collision anchor, 18*1356 recurrences, 18*12 wrap, pure tail, primitive periods, last mismatches.')
print('Pure word 010123401232; nim last mismatch at y=703, outcome at y=694.')
