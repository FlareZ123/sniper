#!/usr/bin/env python3
"""Exact certificate for nonvanishing of three-part reciprocal tangent
partitions with a repeated part. Requires Python 3 and SymPy.
No floating point or unbounded numerical search is used."""
from collections import Counter
from functools import lru_cache
import sympy as s

m, e, x, y, z = s.symbols('m e x y z')
T = 400
S = x+y+z
p = x*y+x*z+y*z
A = (x+y-1)*(x+z-1)*(y+z-1)
P = s.expand(18*x*y*z*A - 2*(S-2)*x*y*z*((x+z-1)*(y+z-1)+(x+y-1)*(y+z-1)+(x+y-1)*(x+z-1)) + (S-2)*(S*S-S-4*p)*A)
L = -6*m**4+(2*e**2-7*e+33)*m**3+(4*e**3-19*e**2+28*e-27)*m**2+(2*e**4-11*e**3+19*e**2-16*e+6)*m-e*(e-2)*(e-1)**2
U = -6*m**4+(2*e**2-17*e+33)*m**3+(2*e**3-34*e**2+71*e-27)*m**2+(-30*e**3+62*e**2-38*e+6)*m-8*e**4+20*e**3-16*e**2+4*e
assert s.expand(P.subs({x:m,y:m,z:m+e})-(2*m+e-1)*L)==0
assert s.expand(P.subs({x:m,y:m+e,z:m+e})-(2*m+e-1)*U)==0

# Independently recover the zero expression from the five set partitions
# of three labelled parts, without the simplified P formula.
a,b,c=x-1,y-1,z-1
n=a+b+c
R=6
for i,j,k in [(a,b,c),(a,c,b),(b,c,a)]:
    R-=2*(n+(i+j)**2+k*k)/((i+j+1)*(k+1))
R+=(n+1)*(n+a*a+b*b+c*c)/(x*y*z)
assert s.cancel(R*x*y*z*A-P)==0

# Exact independent small-weight differential recurrence.
@lru_cache(None)
def C(parts):
    if not parts:return 1
    counts=Counter(parts)
    n=sum(parts); k=len(parts)
    out=(n-k-1)*C(parts[1:]) if parts[0]==1 else 0
    for j in counts:
        if j==1:continue
        q=list(parts);q.remove(j);q.append(j-1);q.sort()
        out+=(counts[j-1]+1)*C(tuple(q))
    return out
checks=0
for aa in range(1,13):
    for bb in range(aa,13):
        for cc in range(bb,13):
            v=P.subs({x:aa+1,y:bb+1,z:cc+1})
            assert (v==0)==(C((aa,bb,cc))==0),(aa,bb,cc,v,C((aa,bb,cc)))
            checks+=1

# A shifted polynomial with all coefficients of sign sigma is strictly
# of that sign on [T,infinity).  All comparisons are exact rationals.
def shift_sign(expr,v,sigma):
    f=s.Poly(expr.subs(v,v+T),v)
    assert all(sigma*q>0 for q in f.all_coeffs()),(expr,v,sigma,f)
    return len(f.all_coeffs())

sign_checks=0
# L(m,e) in w=m-2 has exactly one positive root for e>=T.
for coef,sign in zip(s.Poly(L.subs(m,m+2),m).all_coeffs(),[-1,1,1,1,1]):
    sign_checks+=shift_sign(coef,e,sign)
B=(2*e**2+5*e-36)/6
sign_checks+=shift_sign(B-2,e,1)
sign_checks+=shift_sign(L.subs(m,B),e,1)
sign_checks+=shift_sign(L.subs(m,B+s.Rational(1,6)),e,-1)
# U(m,e) has exactly two positive roots in m at fixed large e.
for coef,sign in zip(s.Poly(U,m).all_coeffs(),[-1,1,1,-1,-1]):
    sign_checks+=shift_sign(coef,e,sign)
sign_checks+=shift_sign(U.subs(m,e),e,1)
D=(2*e**2-11*e-36)/6
sign_checks+=shift_sign(D-s.Rational(1,6)-e,e,1)
sign_checks+=shift_sign(U.subs(m,D-s.Rational(1,6)),e,1)
sign_checks+=shift_sign(U.subs(m,D),e,-1)
# Symmetric two-root argument, now solving in e with m fixed.
for coef,sign in zip(s.Poly(U,e).all_coeffs(),[-1,1,1,-1,-1]):
    sign_checks+=shift_sign(coef,m,sign)
sign_checks+=shift_sign(U.subs(e,m),m,1)
E=(m*m-11*m-14)/4
sign_checks+=shift_sign(E-s.Rational(1,4)-m,m,1)
sign_checks+=shift_sign(U.subs(e,E-s.Rational(1,4)),m,1)
sign_checks+=shift_sign(U.subs(e,E),m,-1)

# Finite exceptional strips, NOT a bounded search in the other variable:
# a nonzero integer root divides the nonzero constant after removing
# powers of the variable.  SymPy's divisors uses exact factorization.
candidates=0
rows=0

def exclude_integer_roots(expr,v,minimum):
    global candidates,rows
    f=s.Poly(expr,v,domain=s.ZZ)
    assert not f.is_zero
    if minimum==0:assert f.eval(0)!=0
    while f.eval(0)==0:
        f=f.exquo(s.Poly(v,v,domain=s.ZZ))
    d=abs(int(f.eval(0)))
    for q in s.divisors(d):
        if q>=max(1,minimum):
            candidates+=1
            assert f.eval(q)!=0,(expr,v,q)
    rows+=1

for j in range(T):
    exclude_integer_roots(L.subs(e,j),m,2)
    exclude_integer_roots(U.subs(e,j),m,2)
for j in range(2,T):
    exclude_integer_roots(U.subs(m,j),e,0)

print(f'PASS: exact polynomial identities; {checks} recurrence comparisons; '
      f'{sign_checks} shifted coefficient signs; {rows} rational-root strips; '
      f'{candidates} admissible positive integer root candidates; no zeros.')
