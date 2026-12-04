"""Independent exact algebra for Agent36 B, tree transmission D_k.
Python 3 + SymPy. Positive monomial certificates for merging and
binomial-basis certificates including arbitrary excess H for scalar cones.
No finite tree enumeration is used.
"""
import sympy as s
from itertools import product
from math import factorial
from collections import defaultdict
from sympy.functions.combinatorial.numbers import stirling
n,a,b,p,q,m,z,e=s.symbols('n a b p q m z e', integer=True, nonnegative=True)
def P(n,a,p):
    return p*a*(n-a-1)-(n-1)*p*(p-1)/2+p*(p-1)*(2*p-1)/6
def L(n,a,m):
    return (n-2*a-1)*m*(m+1)/2+m*(m+1)*(2*m+1)/6
def check(x,y):
    assert s.expand(x-y)==0
G=P(n,a+b,p+q)-P(n,a,p)-P(n,b,q)
check(G.subs(n,2*(a+b)+2),p*(b-q)*(b-q+1)+q*(a-p)*(a-p+1))
check(s.diff(G,n),p*b+q*a-p*q)
Lbal=L(n,a+b,m+z)-L(n,a,m)-L(n,b,z)
check(Lbal.subs(n,2*(a+b)+2),m*z*(m+z+2)-b*m*(m+1)-a*z*(z+1))
Gneg=G-L(n,a+b,p+e+z)+L(n,a,p)+L(n,b,z)
check(Gneg.subs(n,2*(a+b)+2).subs({a:2*p+e,b:q+z}).subs(q,z+e),
      2*e*(e-1)*(e+1)/3+p*p*(e+2*z)+p*(e*e+2*z*z+4*z))
w,h,k,l,j,t=s.symbols('w h k l j t', integer=True, nonnegative=True)
bal=(G-Lbal).subs(n,2*(a+b)+2+j).subs({a:p+m+k,b:q+z+l}).subs({p:m+w,q:z+h})
neg=Gneg.subs(n,2*(a+b)+2+j).subs({a:2*p+e+k,b:q+z+l}).subs(q,z+e+w).subs(e,1+t)
assert all(c>=0 for c in s.Poly(bal,m,z,w,h,k,l,j).coeffs())
assert all(c>=0 for c in s.Poly(neg,p,z,w,k,l,j,t).coeffs())
H,r,u,v,d,nu,alpha,beta=s.symbols('H r u v d nu alpha beta', integer=True, nonnegative=True)
N=2*H+nu+1; S=H-d; pp=r-u; mm=r-v
A=(H-r)*(H-r+nu+alpha); B=r*(r+nu+beta)
F=s.expand(S*B-P(N,S,pp)+L(N,S,mm)+A*pp-B*mm)
x,c,f=s.symbols('x c f',integer=True,nonnegative=True)
cones=[(a,a+b,a+b+c,0),(a+b,a,a+b+c,0),
       (2*a+b+c,a+b,a+b+c,0),(2*a+c+b,a,a+c,b)]
def binomial_coeffs(poly,vs):
    out=defaultdict(lambda:s.Integer(0))
    for monomial,cf in s.Poly(poly,*vs).terms():
        for powers in product(*(range(k+1) for k in monomial)):
            mult=s.prod(stirling(k,j,kind=2)*factorial(j) for k,j in zip(monomial,powers))
            if mult:out[powers]+=cf*mult
    return {k:v for k,v in out.items() if v}
for typ in [(0,0,1),(0,1,0),(1,0,0)]:
    for i,(dd,uu,vv,extra) in enumerate(cones,1):
        expr=s.expand(F.subs({nu:typ[0],alpha:typ[1],beta:typ[2]})
                      .subs({H:2*r+extra+f}).subs({r:x+v}).subs({d:dd,u:uu,v:vv}))
        bc=binomial_coeffs(expr,(x,a,b,c,f))
        assert all(co>0 for co in bc.values()),(typ,i,bc)
        print('type',typ,'cone',i,'coeffs',len(bc),'min',min(bc.values()),'max',max(bc.values()))
print('PASS: independent symbolic merge and all 12 scalar cones including H slack')
