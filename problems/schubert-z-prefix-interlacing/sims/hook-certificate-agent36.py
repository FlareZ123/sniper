#!/usr/bin/env python3
"""Exact checks for the all-rank Schubert hook-board theorem.
The symbolic checks are unbounded in n and a; the path checks are only
independent finite tests of the combinatorial normalization.
"""
from collections import defaultdict
from math import comb
import sympy as sp

n, a, X, b, c, y, u = sp.symbols('n a X b c y u')
H = (n+3)*(n+4)
D = (n+3)*(a*n*(n+1)+n+4) + n*(n+4-3*a)*X
K = n*((a-1)*n*n+(7*a-3)*n+4+(n+4-3*a)*X)
D1, K1 = D.subs(a,1), K.subs(a,1)
# Formal two-step substitution with R_n and R_{n-1} independent.
# Formula F_n=(n+2)R_n+R_{n+2}-u R_{n+1}.
A, B = sp.symbols('A B')
Rp = ((2*n+3)*u*A-n*(u*u+4)*B)/(n+3)
Rpp = ((2*n+5)*u*Rp-(n+1)*(u*u+4)*A)/(n+4)
F = (n+2)*A+Rpp-u*Rp
assert sp.cancel(H*F-D1.subs(X,u*u)*A+u*K1.subs(X,u*u)*B)==0
Rm = ((2*n+1)*u*B-(n+2)*A)/((n-1)*(u*u+4))
Fm = (D1.subs({n:n-1,X:u*u})*B-u*K1.subs({n:n-1,X:u*u})*Rm)/H.subs(n,n-1)
S = a*F-(a-1)*u*Fm-(a-1)*(A-u*B)
assert sp.cancel(H*S-D.subs(X,u*u)*A+u*K.subs(X,u*u)*B)==0

V = 4*n*D*D.subs(n,n+1)-X*(((2*n+3)*D.subs(n,n+1)-(n+3)*K.subs(n,n+1))*K-n*D*D.subs(n,n+1))
p0 = 4*(a*n*n+(a+1)*n+4)*(a*n*n+(3*a+1)*n+2*a+5)
p1 = n**4+(7-a)*n**3+(21+7*a-9*a*a)*n*n+(59-32*a-9*a*a)*n+20-4*a
p2 = 3*(4*a-n-5)
assert sp.expand(V-n*(n+3)*(n+4)*(p0+p1*X+p2*X**2))==0
Bnd = (n+1)*(n+3)/3
P = sp.Poly(sp.expand(3*(p0*(1+y)**2+p1*Bnd*y*(1+y)+p2*Bnd**2*y*y).subs({n:b+2,a:c+1})-b**4*y*(1+y)*(c*c-b*c+b*b)),y,c,b)
assert min(P.coeffs())>0
for j in range(3):
    assert P.coeff_monomial(y**j)>0
# Exact R-root fourth-moment caps, using e1^2-2e2.
def fourth(m):
    return (m*(m-1)/2)**2-m*(m-1)*(m-2)*(m-3)/6
for bound,m in [(Bnd,n-1),(n*(n+7)/3,n)]:
    assert min(sp.Poly(sp.expand((bound**2-fourth(m)).subs(n,b+2)),b).coeffs())>0

g = n*(n-1)*(n+3*a+1)/6
assert sp.expand(g.subs(n,n+1)-g-n*(n-1)/2-n*(a+1))==0

def R(m):
    return sum((-1)**k*comb(m,2*k)*(comb(2*k,k)//(k+1))*u**(m-2*k) for k in range(m//2+1))

# Direct signed Motzkin DP: retain positive-height count and first-height flag.
def direct(m):
    dp={(0,0,0,0):1}  # height, number of upsteps, positive positions, first flag
    for step in range(1,m+1):
        nxt=defaultdict(int)
        for (height,k,h,e),count in dp.items():
            for dh in (-1,0,1):
                nh=height+dh
                if nh<0 or nh>m-step:
                    continue
                nxt[nh,k+(dh==1),h+(nh>0),int(nh>0) if step==1 else e]+=count
        dp=nxt
    return sp.expand(sum(count*(-1)**k*(1+h+(a-1)*e*h)*u**(m-2*k) for (height,k,h,e),count in dp.items()))
for m in range(2,31):
    p=direct(m)
    expected=sp.expand(D.subs({n:m,X:u*u})*R(m)-u*K.subs({n:m,X:u*u})*R(m-1))
    assert sp.expand(H.subs(n,m)*p-expected)==0, m
    assert sp.expand(-p.coeff(u,m-2)-g.subs(n,m))==0, m
print('PASS: all symbolic identities and positivity certificates; 29 direct symbolic-a path-DP checks')
