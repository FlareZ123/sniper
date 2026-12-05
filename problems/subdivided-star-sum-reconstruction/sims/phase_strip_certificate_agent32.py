#!/usr/bin/env python3
"""Finite arithmetic sublemmas for the phase-strip theorem (SymPy, exact)."""
import sympy as sp
x=sp.Symbol('x')
phi3=1+x+x*x
# Generic 1, k=1; generic 2, k=1 with x the odd-order square root.
f1=sp.expand(x**6*(1+x)*phi3*(1-x)-(1+x*x)*((x**6+1)*(1+x)-x**14))
f2=sp.expand(x**2*(1+x*x)*(1+x*x+x**4)*(1-1/x)-2*((1+x**6)*x*x*(1+x*x)-1))
for f in (f1,f2):
    fr=sp.expand(x**sp.degree(f)*f.subs(x,1/x))
    a,b=sp.Poly(f,x,modulus=5),sp.Poly(fr,x,modulus=5)
    assert a.degree()==sp.degree(f) and b.degree()==sp.degree(fr)
    assert sp.gcd(a,b).degree()==0
print('PASS two reciprocal polynomial coprimality certificates modulo 5')

count=0
for n,i,h in ((24,21,8),(42,23,30)):
    phi=sp.cyclotomic_poly(n,x)
    def z(e): return x**(e%n)
    def red(f): return sp.rem(sp.expand(f),phi,x)
    X,Y=z(i),z(h)
    A=1+x*X-(1+x)*z(2*i+h)
    # The phase row is a*G+b*T=0; multiply gap row by (1-x).
    a,b=red(A+1-Y),red(-(1-Y)*(1-x))
    for k in range(1,14):
        si=h-(2*k+1)*i
        c=red((1+x)**k*phi3*(1-X))
        e=red(-(1-x)*((1+x)**k+(-1)**k*(z(1+k-si)-(1+x)*z(si))))
        assert red(a*e-b*c)!=0,(n,i,h,k)
        count+=1
assert count==26
print('PASS 26 nonzero exceptional phase determinants, k=1..13')
