#!/usr/bin/env python3
"""Exact algebraic interior-rounding constants at x=2 (requires SymPy)."""
import sympy as s
z=s.symbols('z')
P=3*z**3-12*z**2+18*z-8
def red(a):
    n,d=s.fraction(s.cancel(a))
    return s.rem(s.rem(n,P,z)*s.invert(s.rem(d,P,z),P,z),P,z).expand()
factors=[2-z,z,(2-z*z)/2,z*(2-z/2)]
au,av,bu,bv=[[red(s.diff(s.log(f),z,k)) for k in range(1,5)] for f in factors]
r=red(au[0]+av[0]); ss=red(bu[0]+bv[0])
c=red(r/(2*r-ss)); c1=red(1-2*c)
gamma=red((bu[0]-bv[0])/(au[0]-av[0]))
f=[red((c1*(au[i]+av[i])+c*(bu[i]+bv[i]))/2) for i in range(4)]
A=red((ss-2*r)/2); B=red((au[0]-av[0])/2)
T=red((bu[1]+bv[1]-2*au[1]-2*av[1])/2)
Q=red(-f[1]); L=red((c1*av[0]+c*bv[0])/2)
a1=red((c1*av[1]+c*bv[1])/2)
a2=red((c1*av[2]+c*bv[2])/2)
lin=red(2*(-av[0]+bv[0]/2)/L+2*(a1/L)*A/Q+T/Q+f[2]*A/Q**2)
Bu=red(A*A/Q); Be=red(B*B/Q)
ust=red(-lin/(2*Bu))
K0=red(a2/(L*Q)+f[2]*(a1/L)/Q**2+f[3]/(4*Q**2)+5*f[2]**2/(12*Q**3))
Ks=red(K0-Bu*ust**2)
M=red((gamma*av[0]-bv[0])/2)
Q1=red(-((bu[1]-bv[1])-gamma*(au[1]-av[1]))/2)
H=red(Q1**2/(2*Q**2)-M**2/L**2)
for actual,expected in [
    (c,2*z/3),(gamma,(15*z**2-36*z+34)/16),
    (ust,(1464*z**2-5592*z+8939)/741),
    (Bu,27*(9*z**2-28*z+22)/608),
    (Be,3*(6*z**2-17*z+16)/19),
    (H,-9*(547*z**2+5024*z-4510)/92416),
    (Ks,-(1100562579*z**2-3304587588*z+3306682066)/111280416)]:
    assert s.expand(actual-expected)==0
assert red(81*c**3-216*c**2+216*c-64)==0
assert red(64*gamma**3-72*gamma**2+48*gamma-37)==0
assert all((81*i**3-216*i**2+216*i-64)%5 for i in range(5))
assert all((64*i**3-72*i**2+48*i-37)%5 for i in range(5))
assert 81%5 and 64%5
print('PASS: exact quotient-field constants and irreducible cubics')
