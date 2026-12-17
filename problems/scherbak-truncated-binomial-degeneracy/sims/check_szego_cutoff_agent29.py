#!/usr/bin/env python3
"""Exact scalar certificates for the rank-three Szego-type cutoff.
No floating point. Universal analytic inequalities are proved in the note.
"""
from fractions import Fraction as F
from math import factorial

# Raw-loss peak bounds for b>=400 and rho<=2/7.
q=F(2,7); K=q*(1+q)/(1-q)**2
assert K==F(18,25)
assert K*16/(16+(1-q)*400)<F(2,17)
D=F(1,400)+F(1,15)+F(1,6000)
assert F(1,400)+F(2,15)+D<F(6,25)
assert F(4,27)*(1+F(3,2)*D)**3<F(6,25)
mid=F(401)/(401+(1-q)*400)
assert K*mid<(1-2*F(6,25))*(1-F(4,5)**2/4)
assert 2*q*mid<1-2*F(6,25)/F(4,5)
D=F(2,400)+F(1,160000)
assert F(3,400)+4*D<F(1,10)
assert F(5**5,6**6)*(1+3*D)**6<F(1,10)
assert K<(1-2*F(1,10))*(1-F(3,5)**2/4)
assert 2*q<1-2*F(1,10)/F(3,5)

# All power-series coefficients: scale by s^(k+1), s>=399/400.
s=F(399,400); Q=q/s; T=2*q/s
assert F(3,2)*Q<1 and F(3,2)*T<1 and 2*T>1
assert 2*Q/s+2*T**3<1

# Exp upper bound using first omitted term and geometric tail.
def exp_upper(x, n=16):
    assert 0<x<n+2
    return sum(x**j/factorial(j) for j in range(n+1)) + x**(n+1)/factorial(n+1)/(1-x/F(n+2))
assert sum(F(9,7)**j/factorial(j) for j in range(5))>F(7,2)
assert exp_upper(F(23,18))<F(18,5)*F(997,1000)
assert exp_upper(1+F(125,451))<F(451,125)*F(199,200)

# Fixed slope certificates, monotone in a and H.
rows=[(120,F(1,4),F(451,125),F(199,200),64),
      (560,F(5,19),F(18,5),F(997,1000),128),
      (1100,F(4,15),F(18,5),F(997,1000),200),
      (11000,F(20,73),F(18,5),F(997,1000),500)]
for A,q,C,theta,J in rows:
    R=q*C; b0=F(A)/q; H=A*(1/q-1)+1
    assert b0.denominator==H.denominator==1
    assert b0>=400 and 0<R<1 and q<=F(2,7) and C>=F(7,2)
    assert exp_upper(1+1/C)<C*theta
    assert (F(5,3)+R/(1-R))*theta**int(b0)<1
    p=S=F(1)
    for j in range(1,J+1):
        p*=F(A-j,A)*H/(H+j)
        S+=p*R**j
    L=1-(1-R)*S
    threshold=(1-2*q)/(R+2*q)
    assert L<threshold
    assert threshold-L>F(1,1000)
    print(f"a >= {A}: b < {1/q} a; exact {J+1}-coefficient certificate PASS")

# Effective asymptotic b < C_* a + 18 sqrt(a), a>=2500.
assert F(18,5)+F(18,50)==F(99,25)<4
assert F(99,25)**2*F(7,5)/81==F(847,3125)<F(3,11)
assert (1-F(3,11))/(1+F(3,11))==F(4,7)
assert F(7,2)*F(9,4)>7
assert F(5,3)/50+F(4,9)<F(1,2)
print("PASS all exact annulus, series, finite slope and effective asymptotic constants")
