#!/usr/bin/env python3
"""Exact scalar certificate for all prism slice sums 6, dimensions n>=160.
Requires SymPy for Sturm counts. No floating-point proof inequalities."""
from fractions import Fraction as F
from math import factorial
import sympy as sp

N=160
M=256
# For each upper endpoint U, rational lambda_a for a=1,...,5.
REGIONS=[(F(1,40),(86,86,85,75,47)),
         (F(1,20),(85,85,83,70,42)),
         (F(1,10),(84,84,80,64,36)),
         (F(1,5),(82,82,74,56,30)),
         (F(3,10),(80,80,70,50,26)),
         (F(1,2),(75,75,62,43,21)),
         (F(1),(70,60,45,30,15))]
COS_UP={1:F(-1),2:F(0),3:F(1,2),4:F(708,1000),5:F(81,100)}
COS6_LO=F(866,1000)
COS6_HI=F(1733,2000)
SCALE=10**8
v=sp.Symbol('v')

def rat(x):
    return sp.Rational(x.numerator,x.denominator)

def upper_root(U,a):
    lo,hi=0,10000
    while hi-lo>1:
        m=(lo+hi)//2
        if F(m,10000)**a>=U: hi=m
        else: lo=m
    return F(hi,10000)

def ratio_check(U,a,lam):
    # cos(pi/6)>COS6_LO, cos(pi/a)<=COS_UP[a].
    # D_a^2(1-lambda*u)^2-D_6^2 >= v^a P(v), u=v^a.
    P=sp.Poly(sp.cancel(((1-2*rat(COS_UP[a])*v**6+v**12)*(1-rat(lam)*v**a)**2
          -(1-2*rat(COS6_LO)*v**a+v**(2*a)))/v**a),v,domain=sp.QQ)
    q=rat(upper_root(U,a))
    assert P.eval(0)>0 and P.eval(q)>0,(U,a,lam,P.eval(0),P.eval(q))
    assert P.count_roots(0,q)==0,(U,a,lam,P)
    assert 1-lam*U>0

def ceiling_root(power,a):
    # Smallest integer m such that (m/SCALE)^a >= power.
    numerator=power.numerator*SCALE**a
    denominator=power.denominator
    lo,hi=0,SCALE
    while hi**a*denominator<numerator: hi*=2
    while hi-lo>1:
        m=(hi+lo)//2
        if m**a*denominator>=numerator: hi=m
        else: lo=m
    assert hi**a*denominator>=numerator
    return hi

def bound_term(a,j,lam,zlo):
    p=F(6*j,a)
    z=max(zlo, M*p/(lam*(M-p)))
    # Exact a-th power of N^(j-p) z^p (1+lambda*z/M)^(-M)/j!.
    power=F(N)**(a*j-6*j)*z**(6*j)*(1+lam*z/M)**(-M*a)/factorial(j)**a
    return ceiling_root(power,a)

def main():
    assert COS6_LO**2<F(3,4)<COS6_HI**2
    assert COS_UP[4]**2>F(1,2)
    # cos(pi/5)=(1+sqrt(5))/4 < .81.
    assert (4*COS_UP[5]-1)**2>5
    lower=F(0)
    all_checks=0
    for U,lam_int in REGIONS:
        zlo=N*lower
        if U<=F(1,2):
            # phi'(x)=1/[2*(1-sqrt(3)x+x^2)], denominator decreases on [0,U].
            zlo=max(zlo,2*F(314,100)*(1-2*COS6_HI*U+U**2))
        total=0
        for a,k in enumerate(lam_int,1):
            lam=F(k,100)
            ratio_check(U,a,lam); all_checks+=1
            for j in range(1,7-a): total+=bound_term(a,j,lam,zlo);all_checks+=1
        assert F(total,SCALE)<F(31,100),(lower,U,total)
        print(f'{lower}..{U}: z>={zlo}; correction <= {total}/{SCALE}')
        lower=U
    # Base error E=(2/6)(r_mid^n+r_far^n) <=(2/3)r_mid^n.
    # For u<=.1, r_mid^2 <= 1-1.7u and z>=5.2.
    assert 2*COS6_LO/(1+F(1,10)**2)>F(17,10)
    assert 2*F(314,100)*(1-2*COS6_HI*F(1,10)+F(1,100))>F(26,5)
    base_small=F(2,3)*(1+F(85,100)*F(26,5)/M)**(-M)
    # For .1<=u<=1, r_mid^2<=1-1.732*.1/1.01, use n>=160.
    base_middle=F(2,3)*(1-2*COS6_LO*F(10,101))**(N//2)
    assert base_small<F(1,100) and base_middle<F(1,100)
    assert F(31,100)+F(1,100)<F(1,3)
    print(f'PASS: {all_checks} exact ratio/term checks; base error < 1/100; total < 8/25 < 1/3')

if __name__=='__main__': main()
