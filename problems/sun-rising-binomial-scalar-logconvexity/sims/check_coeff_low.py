"""Exact polynomial certificate, valid for unbounded variables (not sampling).
SymPy 1.14.0; rational coefficients throughout.
"""
import sympy as S
n,u,d,t,v=S.symbols('n u d t v')
k,l=u-d,u+d
x,y=n+k,n+l
A,B=x*l,k*y
L2=2*n**2+2*n*u+2*n+u
L3=3*n**4+6*n**3*u+6*n**3+3*n**2*u**2+9*n**2*u+3*n**2+3*n*u**2+3*n*u+u**2

def terms(m):
    F=n**m*((x*(x+1))**m+(y*(y+1))**m)-2*(n+1)**m*(x*y)**m
    D1=A**m*(2*d-1)-B**m*(2*d+1)
    D3=A**m*(2*d-1)*((2*d-1)**2-1)-B**m*(2*d+1)*((2*d+1)**2-1)
    return F,D1,D3

F,D1,_=terms(2)
assert S.expand(u*F-L2*D1-4*n*d**2*((n+u)*((n-2*u)*(n+u)+n-u)+(4*n**2+4*n*u+5*n+2*u+1)*d**2))==0
F,D1,D3=terms(3)
P=S.Poly(12*n*u**4*F-12*n*u**2*L3*D1+L3*(n-2*u)*D3,d)
assert P.degree()==8 and all(i[0]>=2 and i[0]%2==0 for i,c in P.terms())
c=[S.expand(P.coeff_monomial(d**(2*i+2))*u**(2*i)) for i in range(4)]
counts=[]
for j in range(4):
    b=S.expand(sum(c[i]*S.binomial(j,i)/S.binomial(3,i) for i in range(j+1)))
    p=S.Poly(b.subs(n,2*u+t).subs(u,v+S.Rational(1,2)),t,v)
    assert all(a>0 for _,a in p.terms()) and p.coeff_monomial(1)>0
    counts.append(len(p.terms()))
assert counts==[72,80,81,81]
for m,lam,expected in [(2,L2/u,n**4*(2*n**2+n+1)),(3,L3/u**2,n**6*(21*n**3+30*n**2+26*n+11))]:
    F,D1,D3=terms(m)
    endpoint=(F-lam*D1-n**m*(x*(x+1))**m).subs(d,u).subs(u,n/2)
    assert S.cancel(endpoint-expected)==0
print('PASS: quadratic identity, 4 cubic Bernstein polynomials with',counts,'positive terms, truncation endpoints')
