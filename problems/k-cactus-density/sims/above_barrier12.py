#!/usr/bin/env python3
"""Exact coefficient and numerical-constant certificate for the effective upper barrier.
Requires sympy. No random or floating-point computations, no graph census.
"""
from fractions import Fraction as F
from math import comb
import sympy as sp
x,w,beta,alpha,i,y = sp.symbols('x w beta alpha i y')

def trunc(p, n=4):
    p = sp.Poly(sp.expand(p),x)
    return sp.expand(sum(c*x**k[0] for k,c in p.terms() if k[0] < n))

def inv(p,n=4):
    q=trunc(1-p,n)
    t=sp.Integer(1); ans=t
    for _ in range(1,n):
        t=trunc(t*q,n); ans+=t
    return trunc(ans,n)

def log1(q,n=4):
    q=trunc(q,n); t=sp.Integer(1); ans=0
    for j in range(1,n):
        t=trunc(t*q,n); ans+=(-1)**(j+1)*t/j
        if t==0: break
    return trunc(ans,n)

B=1+w-y
f=log1((B-1)*x-2*x*x,5)-log1(B*x-2*x*x,5)
mom=[1/x,(1/x-1)/2,(1/x-1)*(2/x-1)*x/6,(1/x-1)**2*x/4]
s=sp.Poly(sp.expand(f),y)
H=trunc(sp.expand(sum(c*mom[k[0]] for k,c in s.terms())),4)
assert sp.expand(H-(-1+w*x-(w*w+sp.Rational(5,3))*x*x+(w**3+sp.Rational(7,2)*w)*x**3))==0
D=1+(w-1)*x-2*x*x
A=1+w*x-2*x*x
U=1+alpha*x+(i-2)*x*x
N=1+(1+w)*x-2*x*x
lam=trunc(U*D*inv(A)**2,4)
L=trunc(lam+log1(x*x*inv(D,5),5)/x-x**3/2,4)
L=sp.expand(L.subs(alpha,w-2*beta))
expected=1-2*beta*x+(2*beta*w+2*beta+i+1)*x*x+(-2*beta*w*w-4*beta*w-i*w-2*w-4*beta-i)*x**3
assert sp.expand(L-expected)==0
M=trunc(alpha*log1(x*x*inv(N,6),5)/x+(1/(2*x*x)+(sp.Rational(1,2)+beta)/x-2)*log1(x**4*trunc(inv(N,6)**2,2),6),4)
expected=alpha*x+(-alpha*(w+1)+sp.Rational(1,2))*x*x+(alpha*w*w+2*alpha*w+sp.Rational(3,2)*alpha-beta-sp.Rational(1,2))*x**3
assert sp.expand((M-expected).subs(alpha,w-2*beta))==0
R=sp.expand((H+L-M).subs(alpha,w-2*beta))
assert sp.expand(R-((w+i-sp.Rational(7,6))*x*x+(-2*w*w-i*w-i+sp.Rational(1,2))*x**3))==0
print('Exact Hamilton, clique omission, matching omission and ratio coefficients PASS')
def bell(n):
    bs=[1]
    for j in range(n): bs.append(sum(comb(j,k)*bs[k] for k in range(j+1)))
    return bs[n]
for p in [2,3,4,6,8]:
    moment=3*sum(comb(p,k)*4**(p-k)*bell(k) for k in range(p+1))
    assert moment < 10**(p+3), (p,moment)
    print('moment',p,moment)
z=F(1,100)
q=13*z+2*z*z
assert q < F(1,5)
assert 2*q/(1-q) < 1
maj_lam=(1+10*z+2*z*z)*(1+11*z+2*z*z)/(1-12*z-2*z*z)**2
qD=z*z/(1-11*z-2*z*z)
maj_L=maj_lam+qD/(z*(1-qD))+z**3/2
qN=z*z/(1-13*z-2*z*z)
qN2=qN*qN
maj_M=10*qN/(z*(1-qN))+(1/(2*z*z)+F(3,2)/z+2)*qN2/(1-qN2)
assert maj_L<3 and maj_M<1
for deg in (4,5):
    p=sp.Poly(sp.expand(sum(c*mom[k[0]] for k,c in s.terms())).coeff(x,deg),w)
    assert sum(abs(c)*12**k[0] for k,c in p.terms()) < 100000
assert max(abs(-2*t*t-j*t-j+F(1,2)) for t in (0,12) for j in (0,1))<303
assert F(400)*49<20000
h=10**50
assert F(2*10**20,h)<F(1,18)
assert F(4*10**12,10**20)<F(1,100)
assert F(1,5)*F(1000*10**15,1)>10**15
assert F(1181,1000)*3*h*h/(h-1)+2<4*h
print('Exact finite moment, majorant, rigidity and rounding bounds PASS')
