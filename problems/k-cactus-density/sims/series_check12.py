#!/usr/bin/env python3
"""Exact degree-four formal series of conditional forced-edge probabilities.
No sampling or numerical approximations. Requires SymPy for polynomial algebra.
Analytic error estimates are separate, in the manuscript.
"""
from fractions import Fraction
from math import factorial
from itertools import product
import sympy as S
import sys
FULL = "--full" in sys.argv

t,u,v=S.symbols('t u v')
D=4

def trunc(p):
    p=S.Poly(S.expand(p),t)
    return S.expand(sum(c*t**i for (i,),c in p.terms() if i<=D))

def mul(*args):
    p=S.Integer(1)
    for a in args: p=trunc(p*a)
    return p

def inv1minus(p):
    assert p.subs(t,0)==0
    return trunc(sum(p**i for i in range(D+1)))

def term(j,eps,eta=None):
    # u=m/h, v=h^2/A, t=1/h; binomial coefficient absorbs t^-j.
    P=eta is not None
    e=eps+(eta or 0)
    d=2 if P else 1
    p=S.Rational((-1)**(e+j)*2**j,factorial(j))*v**(e+j)*t**(j+2*e)
    p=mul(p,*(u-(d+i)*t for i in range(j)))
    if P:
        p=mul(p,*(1-S.Rational(e+j+i,2)*v*t**2 for i in range(j)),
              *(inv1minus(i*v*t**2) for q in (eps+j,eta+j) for i in range(q)),
              1-j*v*t**2-(j+2*eta)*v**2*t**3)
    else:
        q=eps+j
        p=mul(p,*(1-v*t-i*v*t**2 for i in range(q)),
              *(inv1minus(i*v*t**2) for _ in range(2) for i in range(q)),
              1-j*v*t**2+j*v**2*t**3)
    return p

P=trunc(sum(term(j,e,n) for e,n in product((0,1),repeat=2) for j in range(5-2*(e+n))))
D_=trunc(sum(term(j,e) for e in (0,1) for j in range(5-2*e)))

def log1(p):
    x=p-1
    return trunc(sum(S.Rational((-1)**(i+1),i)*trunc(x**i) for i in range(1,5)))

lp,ld=log1(P),log1(D_)
expectedP=-2*u*v*t+(2*v)*t**2+u*v**2*t**3+(-3*v**2+(u*u+2*u)*v**3)*t**4
expectedD=-2*u*v*t+(v+2*u*v**2)*t**2-v**2*t**3+(2*u*u*v**3-v**2/2)*t**4
# D expression: ((2m-1)h-1/2)/A^2 -> 2u*v^2 t^2? check dimensions below.
print('P normalized:',P)
print('D normalized:',D_)
print('log P:',lp)
print('log D:',ld)
print('log diff:',S.expand(lp-ld))
assert S.expand(lp-expectedP)==0
assert S.expand(ld-expectedD)==0
print('PASS: exact four coefficient identities for both log ratios')

# Coefficientwise positive majorants. All inequalities use exact rationals.
V=S.Integer(2) if FULL else S.Rational(7,5)
z=S.Rational(1,100)

def majorant_term(j,eps,eta=None):
    isP=eta is not None
    e=eps+(eta or 0)
    d=2 if isP else 1
    p=S.Rational(2**j,factorial(j))*V**(e+j)*t**(j+2*e)
    p*=S.prod(1+(d+i)*t for i in range(j))
    if isP:
        p*=S.prod(1+S.Rational(e+j+i,2)*V*t**2 for i in range(j))
        p/=S.prod(1-i*V*t**2 for q in (eps+j,eta+j) for i in range(q))
        p*=1+j*V*t**2+(j+2*eta)*V**2*t**3
    else:
        q=eps+j
        p*=S.prod(1+V*t+i*V*t**2 for i in range(q))
        p/=S.prod((1-i*V*t**2)**2 for i in range(q))
        p*=1+j*V*t**2+j*V**2*t**3
    return p

MP=sum(majorant_term(j,e,n) for e,n in product((0,1),repeat=2) for j in range(5-2*(e+n)))
MD=sum(majorant_term(j,e) for e in (0,1) for j in range(5-2*e))
NP=2*V*t+2*V*t**2+V**2*t**3+(3*V**2+3*V**3)*t**4
ND=2*V*t+(V+2*V**2)*t**2+V**2*t**3+(2*V**3+V**2/2)*t**4

def tail_bounds(M,N,bound):
    # Upper bound on exp(N(z)) by positive geometric series after order 12.
    a=N.subs(t,z)
    assert 0<a<1
    eu=sum(a**i/factorial(i) for i in range(13)) + a**13/factorial(13)/(1-a/14)
    m0=S.series(M,t,0,5).removeO().subs(t,z)
    e0=trunc(sum(trunc(N**i)/factorial(i) for i in range(5))).subs(t,z)
    mt=(M.subs(t,z)-m0)/z**5
    et=(eu-e0)/z**5
    assert 0<=mt and 0<=et and mt+et<bound
    print('PASS: majorant tails <',bound, '(display:',float(mt+et),')')

BP,BD=(3000,3500) if FULL else (610,690)
tail_bounds(MP,NP,BP)
tail_bounds(MD,ND,BD)

# Sum bound for forced probabilities at each weighted degree.
# Includes factor 2 for Hamilton ratios; degree 1 admits a sharper bound.
from math import comb
W={w:sum(2*comb(2,e)*2**(w-2*e)*V**(w-e)/factorial(w-2*e)
         for e in range(3) if w>=2*e) for w in range(1,6)}
W2,W34,W5,BE,BL,hmin=(24,54,269,1020,9000,50000) if FULL else (14,24,70,320,2000,10000)
assert W[2]<=W2
assert W[3]+W[4]/10000<W34
assert 2*W[5]<W5
s=S.Rational(1,10000)
err=V**2*(2*V*40+W2*10000*s+W34*200000*s**2)+W5
assert err<BE
assert NP.subs(t,s)<S.Rational(1,1000)
assert ND.subs(t,s)<S.Rational(1,1000)
assert (BE+max(BP,BD))*s**5<S.Rational(9,1000)
assert (2*BE+BP+BD)*S.Rational(100,99)*(1+2*s)**2<BL
assert S.Rational(BL,hmin)<S.Rational(9,40)
print('PASS: weighted forced-event tails, logarithm and integer margin constants')
