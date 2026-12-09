#!/usr/bin/env python3
"""Exact rational phase-boundary jets and lattice minimization (Agent 19)."""
from fractions import Fraction as F
from math import comb, factorial

z, x = F(6, 7), F(12, 5)
h = x - 1

def mul(a, b, k=5):
    out = [F(0)] * k
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            if i + j < k:
                out[i + j] += ai * bj
    return out

def logjet(poly, k=5):
    t = [sum(c * comb(i,j) * z**(i-j) for i,c in enumerate(poly) if i>=j)
         for j in range(k)]
    u = [F(0)] + [v/t[0] for v in t[1:]]
    p = [F(1)] + [F(0)] * (k-1)
    out = [F(0)] * k
    for j in range(1,k):
        p = mul(p,u,k)
        for i in range(1,k):
            out[i] += F((-1)**(j+1),j)*p[i]
    return [out[i]*factorial(i) for i in range(1,k)]

au, av = logjet([x,-h]), logjet([0,1])
bu, bv = logjet([x/2,0,-h/2]), logjet([0,x,-h/2])
assert au[:2] == [F(-7,6), F(-49,36)]
assert av[:2] == [F(7,6), F(-49,36)]
assert bu[:2] == [F(-7,4), F(-245,48)]
assert bv[:2] == [F(7,9), F(-245,162)]
Q = -(au[1]+av[1])/2
f4 = (au[3]+av[3])/2
assert Q==F(49,36) and f4==F(-2401,216)
assert (au[2]+av[2])/2==0

def axis(l,d,p):
    D=(p*(au[0]-av[0])+l*(bu[0]+bv[0]-2*au[0]-2*av[0])+d*(bu[0]-bv[0]))/2
    E=(p*(au[1]-av[1])+l*(bu[1]+bv[1]-2*au[1]-2*av[1])+d*(bu[1]-bv[1]))/2
    B=(-l-F(p,2))*av[0]+F(l-d,2)*bv[0]
    return B/(av[0]/2)+1/(z*z*Q)-D/(z*Q)+(E+D*D)/(2*Q)+f4/(8*Q*Q)

def correction(l,d,p):
    return axis(l,d,p)+axis(l,-d,-p)

def q(l,d,p):
    return (12*p+13*d)**2+25*l*l-326*l

# Both expressions are degree <=2; zero, signed unit axes and pair sums
# determine every coefficient, without depending on random samples.
basis=[(0,0,0)]
for i in range(3):
    for sign in (-1,1):
        a=[0,0,0]; a[i]=sign; basis.append(tuple(a))
for i in range(3):
    for j in range(i+1,3):
        a=[0,0,0]; a[i]=a[j]=1; basis.append(tuple(a))
for l,d,p in basis:
    assert correction(l,d,p)==F(1,2)+F(q(l,d,p),144)
assert 25*5**2-326*5==-1005 and 25*8**2-326*8==-1008
# Convexity and vertex 163/25 in (6,7) exclude all other l.
assert 6 < F(163,25) < 7
for parity,want in [(0,[(6,0,0)]),(1,[(7,-1,1),(7,1,-1)])]:
    # If |p|>=20 and |d|<=7, |12p+13d|>=149, never optimal.
    vals=[(q(l,d,p),l,d,p) for l in (6,7)
          for d in range(-l,l+1,2) for p in range(-20+parity,21,2)]
    best=min(v[0] for v in vals)
    assert best==-1056
    assert [(l,d,p) for v,l,d,p in vals if v==best]==want
    print('parity',parity,'minimum',best,'offsets',want)
assert F(1,2)+F(-1056,144)==F(-41,6)
print('PASS: exact jets, quadratic identity, lattice minima and prefactor')
