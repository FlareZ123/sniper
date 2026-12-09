#!/usr/bin/env python3
"""Exact arithmetic replay of Agent54's first nonintegral strip repair.
No external dependencies. The earlier C_b table is a stated input, not recomputed.
"""
from fractions import Fraction as F
from math import gcd

D, r, b = 58075341924600, 131, 39
C = F(D, r)
w41 = {12:1,13:1,14:1,17:2,21:1,23:1,26:1,27:1,29:5,31:2,32:1,33:1,34:1,37:3,38:1,41:2}
w46 = {7:1,8:1,19:1,20:1,22:1,23:2,25:2,27:2,29:5,31:2,33:1,37:2,46:1}
for w, extra, count, rho in [
    (w41,41,25,F(335,8762407589583648)),
    (w46,46,22,F(1,6044040109800)),
]:
    assert set(w) <= set(range(2,b)) | {extra}
    assert sum(w.values()) == count
    assert 1-sum(F(c,x) for x,c in w.items()) == rho
    assert 1/rho > C
    print("forced red",extra,"residual",rho)
assert D%65 == D%66 == D%39 == 0
assert gcd(65,r)==1 and C/66>6
for s0 in range(r):
    t = 2*r+s0
    M = t*C
    alpha = F(65*t,r)
    s = 65*t % r
    if s <= 65:
        t1 = 65*t//r
    else:
        t1 = -(-65*t//r)
    t2 = t-t1
    z1,z2 = D//65*t1, D//66*t2
    assert t1>0 and t2>0 and F(t1,z1)+F(t2,z2)==1/C
    assert min(z1,z2) >= M-C
    assert max(z1,z2) >= M
    if s==65:
        assert t%r==1 and min(z1,z2)==M-C and min(z1,z2)%b==0
    else:
        assert min(z1,z2)>=M-C+C/66
for h in range(6,200):
    v=h%2
    u=(h-7*v)//2
    assert u>=0 and 2*u+7*v==h
B=F(381637961218800,227*41)
assert F(381637961218800,227*40)>B
assert F(8762407589583648,335*43)>B
assert F(474873369570600,999)>B
assert F(955**9,15750000000*1000)>B
assert B>40_000_000_000
print("PASS: both identities, all",r,"rounding residue classes, exact slope cutoff",B)
