#!/usr/bin/env python3
"""Exact rational certificate; Python 3 + SymPy. No floating-point decisions."""
from fractions import Fraction as F
from math import comb
import sympy as s

M=100000
A,B,C,b=43256,33932,23485,17620
x=s.symbols('x')

def K(u,v,w):
    L=u+v
    p=(M-w)**2+4*M*w*x*x
    q=L*L+b*b+2*L*b*x
    R=sum(comb(4,j)*comb(2,k)*L**(4-j)*b**j*M**(2-k)*w**k*s.chebyshevt(4+2*k-j,x)
          for j in range(5) for k in range(3))
    return s.Poly(2*(q-4*p)**3+27*p*q*q+27*R,x)

def bernstein(poly,l,r):
    n=poly.degree()
    coeff=[F(poly.nth(i)) for i in range(n+1)]
    mon=[sum(coeff[i]*comb(i,k)*l**(i-k)*(r-l)**k for i in range(k,n+1)) for k in range(n+1)]
    return [sum(mon[k]*F(comb(j,k),comb(n,k)) for k in range(j+1)) for j in range(n+1)]

def certify(poly):
    stack=[(F(-1),F(1),0)]; leaves=0; depth=0; upper=None
    while stack:
        l,r,d=stack.pop(); ctrl=bernstein(poly,l,r)
        if max(ctrl)<0:
            leaves+=1;depth=max(depth,d);upper=max(ctrl) if upper is None else max(upper,max(ctrl))
        else:
            assert d<20, (l,r,d)
            m=(l+r)/2;stack.extend([(l,m,d+1),(m,r,d+1)])
    return leaves,depth,upper

for u,v,w in [(A,B,C),(A,C,B),(B,C,A)]:
    assert 0<=w<M
    poly=K(u,v,w)
    leaves,depth,upper=certify(poly)
    assert upper/M**6 < F(-1,10000)
    print('face',w,'degree',poly.degree(),'leaves',leaves,'depth',depth,'strict upper bound',upper/M**6)

def unit(t):
    t=s.Rational(t.numerator,t.denominator)
    return (1-t*t+2*s.I*t)/(1+t*t)
Y=unit(F(-491,500));Z=unit(F(-401,400))
assert s.simplify(Y*s.conjugate(Y))==1 and s.simplify(Z*s.conjugate(Z))==1
U=1+s.Rational(C,M)*Y*Z
V=s.Rational(A,M)*Y+s.Rational(B,M)*Z+s.Rational(b,M)*Y*Z
p=s.expand_complex(U*s.conjugate(U)).expand()
q=s.expand_complex(V*s.conjugate(V)).expand()
R=s.re(s.expand_complex((Y*Z)**(-4)*V**4*s.conjugate(U)**2)).expand()
D=s.factor(2*(q-4*p)**3+27*p*q*q+27*R)
assert D.is_Rational and D>s.Rational(1,1000),D
print('Y =',s.expand_complex(Y),'Z =',s.expand_complex(Z))
print('exact unequal-phase D =',D)
print('PASS: all three equal-phase slices strictly stable, but full P unstable')
