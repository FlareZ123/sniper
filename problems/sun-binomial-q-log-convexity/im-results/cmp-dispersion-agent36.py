"""Exact certificates for the CMP dispersion theorem and independent review.
Requires SymPy; all tests use integers/rationals (no numerical approximations).
Run with assertions enabled: python cmp-dispersion-agent36.py.
"""
from fractions import Fraction as F
from math import comb, factorial
import sympy as sp

s, u, x = sp.symbols('s u x')
cutoffs = {2:2, 3:6, 4:13, 5:22, 6:34, 7:48}
expected_neg = {2:[], 3:[], 4:[2], 5:[2], 6:[2,4], 7:[2,4,6]}

def B(m, S):
    return sum(comb(S,k)**m*(m*(2*k-S)**2-S) for k in range(S+1))

def b(m,S):
    return F(B(m,S),factorial(S)**m)

for m,N in cutoffs.items():
    V = sum(comb(m,j)*s**(m-j)*u**(j//2) for j in range(0,m+1,2))
    O = sum(comb(m,j)*s**(m-j)*u**((j+1)//2) for j in range(1,m+1,2))
    T1=O-V
    T3=(u+3)*O-(3*u+1)*V
    c=sp.Rational((m-1)**2,6)
    L=m*s**(m-1)*u-s**m
    P=sp.Poly(sp.expand(s**2*L-(s**2+c)*T1+c*T3),u)
    assert P.nth(0)==0
    for a in P.all_coeffs():
        assert all(t>=0 for t in sp.Poly(a.subs(s,x+N),x).all_coeffs())
    assert P.nth(1).subs(s,N)>0
    assert [S for S in range(1,N) if B(m,S)<0]==expected_neg[m]
    pivot=b(m,1)
    assert pivot>0
    for S in (3,5,7):
        pivot=b(m,S)-min(b(m,S-1),0)**2/(4*pivot)
        assert pivot>0
    print('positive CMP dispersion exponent',m,'cutoff',N,'negative degrees',expected_neg[m])

t=F(16,11); m0=F(73,10); m1=F(733,100)
A=1/t; C=t/2; E=t*t/6

def upper(base, power, bound):
    assert base**power.numerator < bound**power.denominator
    return bound

def lower(base,power,bound):
    assert base**power.numerator > bound**power.denominator
    return bound

a0=upper(A,m0,F(648770,10**7)); b0=upper(C,m0,F(978116,10**7)); c0=upper(E,m0,F(495810,10**9))
a1=upper(A,m1,F(641519,10**7)); b1=upper(C,m1,F(968816,10**7)); c1=upper(E,m1,F(480545,10**9))
b1lo=lower(C,m1,F(968815,10**7))
r=(t/4)**7
G=r*(1+r)/(1-r)**3+4*r/(1-r)**2+4*r/(1-r)

def H(m,a,b,c):
    return m*a+(m-2)*b-1+(4*m-3)*c+m*c*G

assert m0*(1-A)>1 and (m0-2)*(1-C)>1
assert (m0-F(3,4))*(1-E)>1
assert H(m1,a1,b1,c1)<0
Smax=1+a0+b0+c0/(1-r)
dmin=b1lo-a0
assert dmin>0
assert H(m0,a0,b0,c0)<m0*dmin*dmin/Smax
print('negative dispersion for every real m>=73/10, t=16/11')

for n in range(1,41):
    def c(n,i): return comb(2*n-i,n) if 0<=i<=n else 0
    a=sum(c(n-1,i)*c(n+1,i)-c(n,i)**2 for i in range(n+1))
    assert a>0
print('independent exact reversed-deficit base n=1..40 passed')
