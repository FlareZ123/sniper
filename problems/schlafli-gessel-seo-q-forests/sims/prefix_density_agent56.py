"""Exact rational symbolic diagnostics for prefix-density-agent56.md.
Requires sympy. No minor enumeration or floating point.
"""
import sympy as s
from fractions import Fraction as F

l=F(18,25)
a=l/(1-l**4)
b=(l*l*(1+l*l)/(1-l*l)**2-l*l)/2
c=l**3/8*(16*l**4*(1+l**4)/(1-l**4)**3+12*l**4/(1-l**4)**2+2/(1-l**4))
assert a*F(25,32)<F(77,100)
assert b*F(625,256)<4
assert c*F(15625,2048)<9
n=s.Symbol("n",positive=True)
A=s.Rational(77,100)/n+4/n**2+9/n**3
C=1+s.Rational(4,9)*n
# A*n^2-C-n/2 is decreasing and already negative at n=50.
assert (A*n**2-C-n/2).subs(n,50)<0
assert s.simplify(s.diff(A*n**2-C-n/2,n))<0
cases=[
    (s.Rational(3,5),50,s.Rational(198949868822039,1125000000000)),
    (s.Rational(59,100),120,s.Rational(15143666267342378039831,17694720000000000000)),
    (s.Rational(7,12),2000,s.Rational(349027275879567771938455813,1274019840000000000000)),
]
for rho,N,expected in cases:
    z=1-rho
    x=(s.Rational(1,2)-z/4)*n
    G=n*n+n+s.Rational(1,6)-(n+s.Rational(1,2))*x+x*x/3
    T=(n-x)**2+(n-x)+s.Rational(1,6)
    D=z*(2-z)*n*n/4+z*n/4
    W=(3*z/2-z*z)*n*n+3*z*n/4+s.Rational(1,4)
    L=C+A*T-n/2
    m=rho*n
    lower=n*m*(m+1)/2+m*(m*m-1)/6
    E=s.expand(lower-C*W-D*(A*G-n/2)-9*z*z*n*L*L/64)
    coeff=s.Poly(s.expand(n**5*E),n).all_coeffs()
    assert len(coeff)==9 and coeff[0]>0 and all(v<0 for v in coeff[1:])
    assert E.subs(n,N)==expected>0
    assert s.expand(s.Rational(77,100)*G/n-n/2).coeff(n,1)>0
    print("PASS rho",rho,"N",N,"margin",expected)
