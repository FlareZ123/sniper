"""Exact finite-index certificate for the ALL-ambient gap (2,2) theorem.

The analytic proof handles b>=60 and q>=b-2.  For 4<=b<=59,
q=b-2+X, the coefficient of t in P_a mod K22 is a polynomial
with all strictly positive rational coefficients.  Thus it is
positive for every real X>=0, not just for sampled ambient degrees.
"""
import sympy as s
X=s.symbols("X")
total=0
for b in range(4,60):
    q=s.Poly(X+b-2,X,domain=s.QQ)
    A=b*(b+2)
    B=(2*b+1)*q-b+1
    C=q*q-1
    u=s.Poly(0,X,domain=s.QQ)
    v=s.Poly(1,X,domain=s.QQ)
    bj=s.Poly(1,X,domain=s.QQ)
    # P_a = sum_(j=0)^(a-1) binom(d-1,j)t^(a-1-j), a=b-2.
    # Horner in the quotient ring t^2=(-B*t-C)/A.
    for j in range(1,b-2):
        bj=(bj*(b+q-j)).quo_ground(j)
        u,v=v-(u*B).quo_ground(A),bj-(u*C).quo_ground(A)
    assert u.degree()==b-4,(b,u.degree())
    assert len(u.all_coeffs())==b-3
    assert all(c>0 for c in u.all_coeffs()),(b,u)
    total+=len(u.all_coeffs())
print("PASS: 56 index cases, all ambient q>=b-2;",total,"strictly positive exact rational coefficients")

# Independent symbolic arithmetic checks used by the large-b proof.
b,q=s.symbols('b q',positive=True)
A=b*(b+2); B=(2*b+1)*q-b+1; C=q*q-1
r=(b-2)/(q+2)
W=1-r*B/A+r*r*C/A
assert s.cancel(W-(b+q)*(b*q+5*b+6*q+6)/(b*(b+2)*(q+2)**2))==0
assert s.cancel(W-((b+6)+(b-2)*(b+9)/(q+2)+3*(b-2)**2/(q+2)**2)/A)==0
m=s.symbols('m')
assert s.expand(3*(m*m-4*m+1)-(m-2)*(2*m-1)-(m*m-7*m+1))==0
assert s.Rational(1,6)-s.Rational(2,5)*(1-s.Rational(6,13)-s.Rational(1,6))==s.Rational(7,390)
print("PASS: large-index bound and derivative-sign constants")
