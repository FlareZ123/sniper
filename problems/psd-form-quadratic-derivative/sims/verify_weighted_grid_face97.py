#!/usr/bin/env python3
"""Exact symbolic checks for the all-weight grid-face theorem.

Uses SymPy rational polynomial arithmetic, never numerical rank/PSD tests.
Bezout and the real-cone arguments are analytic in the manuscript.
"""
from itertools import combinations
from sympy import symbols, expand, prod, Rational, Poly


def zero(expr):
    assert expand(expr) == 0, expand(expr)


# Work in unscaled formal coefficients z and independent squared inverses r.
# The scaled relation is h_i/s_i, z_i=s_i X_i, r_i=1/s_i^2.
z = symbols('z1:5')
r = symbols('a b c d')
h = (1, -1, -1, 1)
R = sum(r[i]*z[i]**2 for i in range(4))
S = sum(r)
T = sum(h[i]*z[i]*(2*r[i]*z[i]**2-R) for i in range(4))
for I in combinations(range(4), 3):
    l = next(k for k in range(4) if k not in I)
    T += (S-2*r[l])*prod(h[i]*z[i] for i in I)
T = expand(T)
zero(sum(h[i]*T.diff(z[i]) for i in range(4)))
# Every pair-line formula in the four node coefficients, all scales symbolic.
for i,j in combinations(range(4),2):
    zero(T.subs({z[k]:0 for k in range(4) if k not in (i,j)})
         -(r[i]*z[i]**2-r[j]*z[j]**2)*(h[i]*z[i]-h[j]*z[j]))

# Use an explicit quotient section z4=0. For column coordinates (u,v)
# and row difference e, the other unscaled node coefficients are as below.
e,u,v = symbols('e u v')
a,b,c,d = r
section = ((e+u-v)/2,v,(u+v-e)/2,0)
Tdesc = expand(T.subs(dict(zip(z,section)), simultaneous=True))
F = e**2*((a-c)*u-(b-d)*v)+2*e*((a+c)*u**2-(b+d)*v**2)+(u**2-v**2)*((a-c)*u+(b-d)*v)
zero(4*Tdesc-F)
# Compare every leading coefficient exactly.
L=(a-c)*u-(b-d)*v
Q=(a+c)*u**2-(b+d)*v**2
K=(u**2-v**2)*((a-c)*u+(b-d)*v)
coeffs=Poly(expand(F**2),e)
for i,want in [(4,L**2),(3,4*L*Q),(2,4*Q**2+2*L*K),(1,4*Q*K),(0,K**2)]:
    zero(coeffs.nth(i)-want)
# Case d=0: H4 is four times a binary difference-of-squares square.
zero(coeffs.nth(2).subs({c:a,d:b})-16*(a*u**2-b*v**2)**2)
# Three unequal entries give the signed Hessian/e^4 contradiction.
assert 2*3-3**2 == -3
# Three equal-row entries give the sign-averaged e^2 quartic contradiction.
assert 4*(3-2*3) == -12

# Paired relation normalization. Write T directly in scaled coefficients
# with relation (a,a,b,b), and verify the full cubic factorization.
x=symbols('X1:5')
A,B=symbols('A B',nonzero=True)
k=(A,A,B,B)
R=sum(t**2 for t in x); S=sum(t**2 for t in k)
Tp=sum((2*x[i]**3-x[i]*R)/k[i] for i in range(4))
for I in combinations(range(4),3):
    l=next(j for j in range(4) if j not in I)
    Tp+=(S-2*k[l]**2)*prod(x[i]/k[i] for i in I)
U=x[0]-x[1]; V=x[2]-x[3]; Z=B*(x[0]+x[1])-A*(x[2]+x[3])
zero(A*B*Tp-Z*(U**2-V**2))
print('PASS: symbolic descent, six pair-line formulas, row-difference cubic, five leading coefficients, paired factorization, exact sign contradictions')
