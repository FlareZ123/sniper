#!/usr/bin/env python3
"""Exact diagnostics for the 5/8 cancellation and Agent 89's full cubic.
The all-order analytic bounds are in the manuscript, not inferred from tests.
"""
from fractions import Fraction as Q
from math import comb
from collections import Counter
from itertools import product
import sympy as sp

def comps(n):
    if n==0:
        yield ()
        return
    for mask in range(1<<(n-1)):
        a=[]; p=0
        for i in range(1,n):
            if mask>>(i-1)&1:
                a.append(i-p); p=i
        a.append(n-p)
        yield tuple(a)

def K(m):
    return Q(1) if m==0 else Q(m*m+9*m+14,16)

def P(s,R):
    return s*(R*R+5*R+2)-R*R-R+2

def D(t):
    return t*t+t-2

def Y_mean(n,w,s):
    L=2*w-s; R=n-L
    return sum(Q(2,2**(L+j))*(s-j+1)*K(R-j) for j in range(1,min(s,R)+1))

def X2_mean(n,w):
    m=n-2*w
    return Q(D(m),8*4**w) if m>=2 else Q(0)

for n in range(1,11):
    C=list(comps(n)); denom=2**(n-1)
    types=Counter((len(B),B.count(1)) for B in C)
    marked_intersection=0
    for (w,s),mult in types.items():
        L=2*w-s; R=n-L; t=n-2*w
        total_y=0; total_x2=0
        for A in C:
            x=sum(a>w for a in A)
            y=sum(a<=w and b<=w and a+b>L for i,a in enumerate(A) for b in A[i+1:])
            total_y+=y; total_x2+=comb(x,2)
        assert Q(total_y,denom)==Y_mean(n,w,s)
        assert Q(total_x2,denom)==X2_mean(n,w)
        # If R>=s, the extension past the singleton cutoff is exact except
        # at m=0 (j=R); otherwise truncation at R gives a geometric tail.
        approx=Q(P(s,R),8*2**L)+Q(D(t),8*4**w)
        tail_error=Y_mean(n,w,s)-approx
        assert abs(tail_error)<=Q(10*(n+1)**3,2**n)
        cancel=Y_mean(n,w,s)-X2_mean(n,w)-Q(P(s,R),8*2**L)
        assert abs(cancel)<=Q(12*(n+1)**3,2**n)
    # Independently sum the actual marked product.
    actual=sum(sum(a>len(B) for a in A)*sum(b>len(A) for b in B) for A,B in product(C,repeat=2))
    expected=sum(h*w*comb(n-w-1,h-1)*comb(n-h-1,w-1) for h in range(1,n) for w in range(1,n-h+1))
    assert actual==expected
    # Binomial tilt at w produces exact polynomial at the cancelled scale.
    weighted=sum(Q(mult,denom)*Q(D(n-2*w),4**w) for (w,s),mult in types.items())
    assert weighted==Q(2*(9*n*n-17*n-42),125)*Q(5,8)**n
    print(f'n={n}: exact conditional first/second counts and tilt PASS')

x,z,u,v=sp.symbols('x z u v')
F=u*z/2+z**2/(4*(1-v*z)); G=1/(1-F)
Du=lambda a:u*sp.diff(a,u)
Dv=lambda a:v*sp.diff(a,v)
H=sp.factor((Du(Dv(Dv(G)))+5*Du(Dv(G))+2*Du(G)-Dv(Dv(G))-Dv(G)+2*G).subs({u:1,v:1}))
I=sp.factor(z**2*(z**3+4*z**2-4*z+1)/(z**2-3*z+1)**3)
Kgf=sp.factor(H.subs(z,x/2)-8*I.subs(z,x/4))
r=sp.sqrt(5); rho=(3+r)/8; rhobar=(3-r)/8
cs=[24/sp.Integer(25)-128*r/125,29/sp.Integer(25)-33*r/125,-244/sp.Integer(25)+524*r/125,216/sp.Integer(25)-96*r/25]
claimed=sum(c/(1-rho*x)**j+c.subs(r,-r)/(1-rhobar*x)**j for j,c in enumerate(cs,1))
assert sp.simplify(sp.together(Kgf-claimed))==0
n=sp.symbols('n'); polynomial=sp.expand(sum(c*sp.prod(n+i for i in range(1,j))/sp.factorial(j-1) for j,c in enumerate(cs,1)))
assert polynomial==sp.expand((36-16*r)/25*n**3+(sp.Rational(94,25)-218*r/125)*n**2+(sp.Rational(59,25)-127*r/125)*n+1-117*r/125)
print('H =',H)
print('K =',Kgf)
print('Independent exact rational partial fractions PASS; P =',polynomial)
