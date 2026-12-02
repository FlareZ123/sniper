#!/usr/bin/env python3
"""Exact certificate for both arms length two, plus finite algebra checks.
Requires Python 3 and SymPy. No numerical roots.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, prod
import sympy as sp

b, r, x, t, u = sp.symbols('b r x t u')
C = b+r-1
T = C+1
R = 0
for j in range(3):
    W = comb(2,j)*(-1)**j*sp.rf(x+1,j)/factorial(j)*sp.rf(r,j)/sp.rf(T,j)
    for q in range(3):
        V = ((-1)**(2-q)*sp.rf(b-(2-q),2-q)/factorial(2-q)
             *sp.rf(C-x,q)*sp.rf(b,q)/(factorial(q)*sp.rf(C,q))
             *(C+j)/(C+j+q))
        R += W*V
num,den = sp.fraction(sp.factor(R))
assert sp.expand(den-4*T**2*(T-1)*(T+1)*(T+2)*(T+3)) == 0
P = sp.Poly(num,x)
assert P.degree()==4
assert sp.expand(num-num.subs({b:r,r:b}, simultaneous=True))==0
A,B,D,E,F0 = P.all_coeffs()
assert sp.expand(A-b*r*(b+1)*(r+1)*(T+1)*(T+2))==0
# Newton power sums of the roots of A^3 P(x/A), monic degree 4.
p1=-B
p2=B**2-2*A*D
p3=-B**3+3*A*B*D-3*A*A*E
p4=B**4-4*A*B**2*D+4*A*A*B*E+2*A*A*D**2-4*A**3*F0
H2=4*p2-p1**2
H3=4*(p2*p4-p3*p3)-p1*(p1*p4-p2*p3)+p2*(p1*p3-p2*p2)
Disc=sp.discriminant(P,x)

@lru_cache(None)
def shift_monom(i,j):
    """Sparse expansion of (u+v+3)^i (u+3)^j, dict on (u,v) exponents."""
    out=defaultdict(int)
    for e in range(i+1):
        for f in range(i-e+1):
            c=comb(i,e)*comb(i-e,f)*3**(i-e-f)
            for g in range(j+1):
                out[e+g,f]+=c*comb(j,g)*3**(j-g)
    return out

def shifted(poly):
    out=defaultdict(int)
    for (i,j),a in sp.Poly(poly,b,r,domain=sp.ZZ).terms():
        for ij,c in shift_monom(i,j).items():
            out[ij]+=int(a)*c
    return {ij:c for ij,c in out.items() if c}

def coeff_positive(poly):
    z=shifted(poly)
    assert min(z.values())>0 and z.get((0,0),0)>0
    return len(z)

for name,pol in [('H2',H2),('H3',H3)]:
    const,fac=sp.factor_list(pol)
    assert const>0
    print(name,'positive coefficient factor sizes',[(coeff_positive(f),e) for f,e in fac])

# Homogeneous residual discriminant certificate.
const,fac=sp.factor_list(Disc)
assert const==16
big=[(f,e) for f,e in fac if sp.total_degree(f)>1]
assert len(big)==1 and sp.total_degree(big[0][0])==31 and big[0][1]==1
for f,e in fac:
    if sp.total_degree(f)==1: coeff_positive(f)
Z=shifted(big[0][0]); assert Z[(0,0)]>0
sturm_degrees=[]
for n in range(32):
    a=[Z.get((n-i,i),0) for i in range(n+1)]
    if min(a)>=0: continue
    h=sp.Poly.from_list(a[::-1],t,domain=sp.ZZ)
    assert h.eval(0)>=0 and h.LC()>0
    # Even multiplicities cannot change sign; remove the root at zero.
    for q,e in h.sqf_list()[1]:
        if e%2==0: continue
        while q.eval(0)==0:
            q=q.exquo(sp.Poly(t,t))
        assert q.count_roots(0,sp.oo)==0, (n,q)
    trial=next(h.eval(j) for j in range(1,n+2) if h.eval(j)!=0)
    assert trial>0
    sturm_degrees.append(n)
print('discriminant residual homogeneous Sturm degrees',sturm_degrees)
assert sturm_degrees==list(range(22,32))
assert all(coeff_positive((-1)**i*a)>0 for i,a in enumerate(P.all_coeffs()))
for a in sp.Poly(num.subs(x,C-1+x),x).all_coeffs(): coeff_positive(a)
print('b,r>=3 quartic Hermite and interval certificates PASS')

# b=2 (r>=2); symmetry handles r=2. Now h-1=C.
def positive_univariate(pol,allow_zero=False):
    a=sp.Poly(pol.subs({b:2,r:u+2}),u,domain=sp.ZZ)
    if a.is_zero:
        assert allow_zero
    else:
        assert min(a.coeffs())>0 and a.eval(0)>0
for a in [H2,H3,Disc]: positive_univariate(a)
for i,a in enumerate(P.all_coeffs()): positive_univariate((-1)**i*a)
for a in sp.Poly(num.subs(x,C+x),x).all_coeffs(): positive_univariate(a,True)
assert sp.expand(num.subs(x,C).subs(b,2))==0
print('b=2 or r=2 quartic Hermite and interval certificates PASS')

# Independent finite check of the asymptotic proof's exact interaction identity.
def rising(a,n):return prod(a+j for j in range(n))
def binom(a,n):return F(prod(a-j for j in range(n)),factorial(n))
def check_interaction(b,r,k,s,x):
    C=b+r-1
    W=[F(comb(k,j)*rising(r,j),rising(C+1,j))*binom(-x-1,j) for j in range(k+1)]
    A=[sum((-1)**(n-q)*binom(x,n-q)*F(rising(1+x,q)*rising(r,q),factorial(q)*rising(C+1,q)) for q in range(n+1)) for n in range(s+1)]
    for j in range(k+1):
        original=sum((-1)**(s-q)*binom(b-1,s-q)*F(rising(C-x,q)*rising(b,q)*(C+j),factorial(q)*rising(C,q)*(C+j+q)) for q in range(s+1))
        integ=F(0)
        for n in range(s+1):
            ell=s-n
            for d in range(ell+1):
                coef=(int(ell==0) if d==0 else comb(ell-1,d-1))
                integ+=A[n]*(-1)**d*F(rising(b-1,d)*(C+j),rising(C+j+n,d+1))*coef
        assert original == A[s]+F(j,C)*(A[s]-integ)
    assert A[s] == sum(F(comb(s,j)*rising(b,j),rising(C+1,j))*binom(-x-1,j) for j in range(s+1))
    return k+1
n=0
for b0 in range(1,7):
    for r0 in range(1,7):
        for k in range(1,5):
            for s in range(1,5):
                for x0 in [-2,0,1,3,F(1,3)]:
                    n+=check_interaction(b0,r0,k,s,x0)
print('interaction identity',n,'exact checks PASS')
