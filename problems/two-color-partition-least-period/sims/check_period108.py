"""Exact reduced rational denominator regression; no floating point."""
import sympy as s
from math import lcm
import sys
x=s.symbols('x')
a,b=s.Poly(1,x),s.Poly(1-x,x)
for k in range(2,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 31):
    active=[d for d in range(1,2*k-2,2) if (k-2)%d >= (d-1)//2]
    expected=s.Poly(1,x)
    for d in active:
        expected *= s.Poly(s.cyclotomic_poly(d,x),x)
    assert b.monic()==expected.monic(), (k,b,expected)
    assert 2*lcm(*active)==2*lcm(*range(k-1+(k%2==1),2*k-2,2))
    print(k,'P',2*lcm(*active),'denominator degree',b.degree(),flush=True)
    a,b=(s.Poly(1-x**(k-1),x)*a+s.Poly(x**(k-1),x)*b),s.Poly(1-x**(2*k-1),x)*b
    g=s.gcd(a,b);a=a.exquo(g);b=b.exquo(g)
