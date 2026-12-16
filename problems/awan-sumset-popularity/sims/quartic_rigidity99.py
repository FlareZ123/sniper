#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the five-point centered-quartic theorem.
No sampling or inference of the geometric low-rank condition is used.
Requires Python 3 and SymPy.
"""
from collections import Counter
from math import gcd, comb, lcm
import sympy as sp

x, y, N, H, r, u, t, s = sp.symbols('x y N H r u t s')
S = [-256, -16*y, 16*x*x, -4*y**3, 8*x*x*y*y-8*x**4]
D = 5*N*N-6
P24 = S[4] - 2*N*S[3] + (3*N*N-5)*S[2]/sp.Integer(2) - N*(N*N-5)*S[1]/sp.Integer(2) + (N**4-10*N*N+9)*S[0]/sp.Integer(16) - 24*D
Q = x*x+N*y-N*N
R = 4*y*y-4*x*x+4*N*y+8*N*N-20
assert sp.expand(P24-2*Q*R)==0
assert sp.expand((N-2*x-3)*(N-2*x-1)*(N-2*x+1)*(N-2*x+3) - (N**4-10*N*N+9+(-8*N**3+40*N)*x+(24*N**2-40)*x*x-32*N*x**3+16*x**4))==0
assert sp.expand((4*r*u-N*t)**2-N*N*(t*t-24*r*s)-40*r*s-8*r*(2*r*u*u-N*t*u+(3*N*N-5)*s))==0
for rr in range(3,60,2):
    nn=rr*rr
    for j in range(rr+1):
        assert Q.subs({N:nn,x:rr*j,y:nn-j*j})==0
print('PASS: centered identity, discriminant identity, explicit square-center factor family')

# Realize the abstract moment data as an integer signed sum of powers,
# after one fixed scaling. These are NOT asserted to be actual fan joins.
pts=[(a+1,b+1) for a in range(5) for b in range(5-a)]
exps=[(i,j) for d in range(5) for i in range(d+1) for j in [d-i]]
mat=sp.Matrix([[a**i*b**j for a,b in pts] for i,j in exps])
rhs=sp.Matrix([sp.Poly(S[i+j],x,y).coeff_monomial(x**i*y**j)/comb(i+j,i) for i,j in exps])
w=mat.inv()*rhs
scale=lcm(*(int(v.q) for v in w))
w=[int(v*scale) for v in w]
for d in range(5):
    assert sp.expand(sum(c*(a*x+b*y)**d for c,(a,b) in zip(w,pts))-scale*S[d])==0
print('PASS: signed moment realization, scale',scale,'nonzero weights',[(pt,c) for pt,c in zip(pts,w) if c])
for rr in range(3,200,2):
    nn=rr*rr; h=(nn-5)//2
    if h>=2 and 0<scale*(5*nn*nn-6)<comb(h+4,4):
        first=(rr,h);break
else: raise AssertionError('large-h example not reached')
print('First checked admissible abstract deficit:',first)

# Root-count lemma for all residues, not just invertible residues.
def factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            yield p,e
        p+=1
    if n>1:yield n,1
checks=0
for nn in range(2,700):
    fac=list(factors(nn)); sq=1
    for p,e in fac:sq*=p**(e//2)
    cap=2**(len(fac)+1)
    cnt=Counter(z*z%nn for z in range(nn))
    for b,c in cnt.items():
        assert c<=cap*sq
        assert c*c<=cap*cap*gcd(nn,b)
        checks+=1
print('PASS: square-root residue bounds',checks)
for nn in range(3,10000,2):
    A=3*nn*nn-5; B=nn*nn-5
    assert gcd(A,nn)<=5
    assert gcd(A,B)<=10
    assert gcd(A,nn*B)<=50
    assert gcd(A,nn*nn*B)<=250
print('PASS: large-modulus gcd bounds 4999 odd centers')
