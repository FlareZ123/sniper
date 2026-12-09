"""Exact certificate for the critical-q and small-q theorems (Agent 16)."""
from fractions import Fraction as F
from math import comb
import sympy as sp

n,i,d,x,y=sp.symbols('n i d x y',integer=True)
N=2*n*(n+1-i*(i+1))+i**3-i
D=(n+1)*(n+1-i)*(2*n-i)*(2*n-1-i)
K=3*n*(n+1)
P=sp.expand((2*N+K*i)*(2*n-i)**2*(2*n-i-2)-8*K*(i+1)*(n-i)**2*(n+1-i))
assert sp.expand(N+D-n*(n-i)*(2*n+2-i)*(2*n+1-i))==0
for j in range(5):
    cs=sp.Poly(P.subs(i,j).subs(n,x+12),x).coeffs()
    assert len(cs)==6 and min(cs)>0
cs=sp.Poly(P.subs(n,d+i).subs({i:x+5,d:y+1}),x,y).coeffs()
assert len(cs)==26 and min(cs)>0
for nn in range(3,12):
    tangent=sum((2**j*F(comb(2*nn-j,nn-j),comb(2*nn,nn)))**3 *
                F(int(N.subs({n:nn,i:j})),int(D.subs({n:nn,i:j})))
                for j in range(nn+1))
    assert tangent>0
assert 10**3>31**2
assert 2**15*3**4>40**4
assert F(15,2)*F(3,20)/F(23,20)==F(45,46)
assert F(960,31*2187)<F(1,46)
q=F(16,24**8)
assert q==F(1,6879707136)
def R(nn):
    return sum(comb(nn+k,k)**8*q**k for k in range(nn+1))
assert R(23)*R(25)<R(24)**2
print("PASS: 56 positive polynomial coefficients, 9 exact tangent sums, radical and tail comparisons, rational m=8 n=24 counterexample.")
