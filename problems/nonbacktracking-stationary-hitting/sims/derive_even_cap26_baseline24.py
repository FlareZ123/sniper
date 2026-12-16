#!/usr/bin/env python3
"""Exact Fraction audit for the d=26 local dual with baseline B0=24.

This deliberately discards the positive z=24 cut floor: e_24 is set to zero,
so the reserve uses only K=4,6,...,22 and every cut of size >=24 is absorbed
by the baseline 2/24. The graph-theoretic quotient-tree argument is separate.
"""
from fractions import Fraction as Q

ELL = Q(25, 24)
W0 = Q(2, 27)
B0 = 24
E = {
    4: Q(6050, 32049), 6: Q(625, 5778), 8: Q(50, 729),
    10: Q(800, 17631), 12: Q(2450, 80649), 14: Q(25, 1242),
    16: Q(1250, 96849), 18: Q(200, 25731), 20: Q(50, 11961),
    22: Q(25, 13878),
}
KS = tuple(range(4, 24, 2))
DEGREES = tuple(range(4, 25, 2))

def A(k):
    m = 27-k
    return (Q(m*(m-1), 26*k*27)/(1+26*ELL)
            + Q(m, m+1)/(1+(k-1)*ELL)
            + Q(k*(k-2), 26*(m+1)*28)/(1+27*ELL))

c = (Q(2, 3)-Q(1, 26)+A(24))/28

def M(r):
    if r == 0:
        return Q(0)
    return max(A(2*r)-27*c, r*(A(2)-27*c))

def h(b):
    return Q(1, 26)+c-M(13-b//2)

def e(k):
    return E.get(k, Q(0))

def W(k):
    return Q(2, k)-Q(2, k+2)

def d(k):
    return e(k)-e(k+2)

def a(k):
    return W(k)-d(k)

def rho(k):
    return a(k)/27

def chi(k, j):
    return a(k)*j/22

R = sum((rho(k) for k in KS), Q(0))
def X(j):
    return sum((chi(k, j) for k in KS), Q(0))

def mu(b):
    return Q(b*(b+24), 26*b-1)

def leaf(b):
    return (Q(2,b)-Q(2,B0))*((Q(b)-mu(b))/(b-1))**(b-1)

def C(b):
    return 1+W0+Q(2,B0)-W0*Q(b,2)

def gap(b):
    return 3*h(b)-C(b)-leaf(b)-R-X(26-b)

gaps = {b: gap(b) for b in DEGREES}
gstar = min(gaps.values())
root_offsets = {r: h(2*r)-M(r) for r in range(1,13)}
root_max = max(root_offsets.values())
root_tail_rhs = 1+W0+Q(2,B0)+8*Q(1,3)

def cut_den(z, x, y):
    ap, bp, hp = Q(25-x), Q(y), Q(24+z-2*x)
    return 675*hp-26*(ap*ap+bp*bp)-2*ap*bp

def cut_num(z, x, y):
    ap, bp, hp = Q(25-x), Q(y), Q(24+z-2*x)
    return 50*hp-(ap+bp)**2

for z in KS:
    for x in range(z):
        for y in range(z-x):
            den = cut_den(z,x,y)
            assert den > 0
            assert (W0+e(z))*den <= cut_num(z,x,y)
    x,y = z//2-1,z//2
    assert (W0+e(z))*cut_den(z,x,y) == cut_num(z,x,y)

for k in KS:
    assert d(k) >= 0
    assert a(k) >= 0
    assert a(k) <= 11*d(k)

assert c == Q(6399222989,269646374907)
assert 26*c == Q(12798445978,20742028839)
assert R > 0
assert gstar > Q(1,3), gaps
assert 3*root_max <= root_tail_rhs, (3*root_max,root_tail_rhs)
assert root_offsets[6] == root_max and root_offsets[7] == root_max
assert 3*(h(4)-M(2)) <= 1+W0+Q(2,B0)+5*gaps[4]
assert 3*(h(4)-M(2)) <= 1+W0+Q(2,B0)+6*gaps[4]
assert 3*max(h(4)-M(2),h(6)-M(3)) <= 1+W0+Q(2,B0)+7*min(gaps[4],gaps[6])
assert mu(2) == Q(52,51)
assert leaf(2) == Q(275,306)
assert h(2) == Q(2,3)
assert -Q(49,219) <= M(1) <= c
for i in range(1,12):
    for j in range(1,13-i):
        assert M(i)+M(j) <= M(i+j)

print("B0=24 exact d=26 local-dual audit: PASS")
print("c26 =", c)
print("R24 =", R)
print("gap by degree =", gaps)
print("gstar24 =", gstar)
print("rootMax =", root_max, "attained at r=6,7")
print("root-tail margin =", root_tail_rhs-3*root_max)
