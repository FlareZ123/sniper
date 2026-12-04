#!/usr/bin/env python3
"""Symbolic all-dimension coefficient certificates, plus finite exact diagnostics.
Requires sympy; exact arithmetic only. The growing-deficit theorem is analytic.
"""
import sympy as s
from math import factorial, prod, comb
from fractions import Fraction as F
from check_high_design_agent33 import kernel, ev
r,z,x,y=s.symbols('r z x y')
ff=lambda v,n:s.S(1)*s.prod(v-j for j in range(n))

def coeff(r,z,t,dimshift=0):
    return (-1)**t*ff(r,2*t)/(2**t*factorial(t)*s.prod(z+dimshift-2*j for j in range(t)))

def betaW(j):
    main=sum(coeff(r,z,t)*coeff(r,z,j-t) for t in range(j+1))
    for a in range(1,j//2+1):
        A=ff(r,2*a)/(2**a*factorial(a)*s.prod(z-4*a+2+2*b for b in range(a)))
        h=2**a*factorial(a)/s.prod(z-2*b for b in range(a))
        b=j-2*a
        main+=h*(1-h)*A*A*sum(coeff(r-2*a,z-4*a,t,-2)*coeff(r-2*a,z-4*a,b-t,-2) for t in range(b+1))
    return s.factor(main*s.prod(z-2*b for b in range(j))/ff(r,j))

def coeff_sign(expr,m0):
    n,d=s.fraction(s.factor(expr))
    cs=[]
    for a in [n,d]:
        p=s.Poly(a.subs({r:m0+x,z:2*(m0+x)+y},simultaneous=True),x,y)
        cs.append(p.coeffs())
    assert all(v>=0 for l in cs for v in l),(expr,m0)
    assert d.subs({r:m0,z:2*m0})>0
    return sum(len(l) for l in cs)

def main():
    B=[s.S(1)];W=[s.S(1)];count=0
    for j in range(1,6):
        B.append(betaW(j))
        W.append(s.factor(-sum(W[i]*B[j-i].subs({r:r-i,z:z-2*i},simultaneous=True) for i in range(j))))
        if j>=3:
            count+=coeff_sign(W[j],2*j+2)
            count+=coeff_sign(W[j].subs(z,2*r)-W[j],2*j+2)
            assert W[j].subs({r:2*j+2,z:2*(2*j+2)})>0
            wn,wd=s.fraction(W[j]);assert wn.subs({r:2*j+2,z:2*(2*j+2)})>0
    assert W[1]==r-1 or s.expand(W[1]-(r-1))==0
    assert s.factor(W[2]-(r*r-3*r+1)/2)==0
    assert s.factor(W[3]-(r-1)*((r*r-5*r+3)/6+r*(r-3)/(z*(z-6))))==0
    for k,m0 in [(4,9),(5,12),(6,14)]:
        S=s.factor(sum(v.subs(z,2*r) for v in W[:k]))
        a=s.Rational(factorial(m0),prod(range(1,2*m0,2)))
        assert 0<a*S.subs(r,m0)<1
        count+=coeff_sign((2*r+1)*S-(r+1)*S.subs(r,r+1),m0)
        print('all d, k=',k,'m>=',m0,'initial sum upper=',a*S.subs(r,m0),'PASS')
    checks=0
    for d in [2,3,7,30,1000]:
        for m in [12,14,20]:
            v={2*m:1/ev(d,2*m,0)}; a=ev(d,m,m)/ev(d,2*m,0)
            for j in range(6):
                k=m-j; P=kernel(d,k,'W'); w=v.get(2*k,0)/P[2*k]
                assert w/a==F(W[j].subs({r:m,z:d+2*m-2}))
                for t,b in P.items():v[t]=v.get(t,0)-w*b
                checks+=1
    for d in [2,3,10,1000]:
        for rr in [16,20,30,40]:
            P=kernel(d,rr,'L')
            for j in range(1, min(5,rr//2)+1):
                be=ev(d,rr-j,rr-j)*P[2*rr-2*j]
                assert abs((-1)**j*be/F(comb(rr,j))-1)<=F(20*j*j,rr)
                checks+=1
    print('PASS',count,'shifted symbolic coefficient signs;',checks,'exact independent diagnostics')

if __name__=='__main__': main()
