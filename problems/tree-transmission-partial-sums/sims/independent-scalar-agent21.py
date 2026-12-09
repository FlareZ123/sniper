"""Independent exact symbolic certificate. Requires SymPy, not the author checker.
Derive gap directly from path sums, convert monomials to integer-binomial basis
with Stirling numbers. Nonnegative coefficients prove all integer parameters.
"""
import sympy as S
from itertools import product
from sympy.functions.combinatorial.numbers import stirling
n,a,b,p,q,m,z,e,x,y = S.symbols('n a b p q m z e x y', integer=True, nonnegative=True)
H,r,u,v,d,A,B,nu,alpha,beta = S.symbols('H r u v d A B nu alpha beta', integer=True, nonnegative=True)
j=S.symbols('j', integer=True)
P=lambda s,p: S.expand(p*s*(n-s-1)-(n-1)*p*(p-1)/2+p*(p-1)*(2*p-1)/6)
L=lambda s,m: S.expand((n-2*s-1)*m*(m+1)/2+m*(m+1)*(2*m+1)/6)
assert S.expand(P(a,p)-S.summation((a-j)*(n-a-1-j),(j,0,p-1)))==0
assert S.expand(L(a,m)-S.summation(j*(n-2*a-1+j),(j,1,m)))==0
n0=2*(a+b)+2
GH=P(a+b,p+q)-P(a,p)-P(b,q)
assert S.expand(GH.subs(n,n0)-p*(b-q)*(b-q+1)-q*(a-p)*(a-p+1))==0
assert S.expand(S.diff(GH,n)-p*b-q*a+p*q)==0
GL=L(a+b,m+z)-L(a,m)-L(b,z)
assert S.expand(GL.subs(n,n0)-(m*z*(m+z+2)-b*m*(m+1)-a*z*(z+1)))==0
assert S.expand(S.diff(GL,n)-m*z)==0
GLbad=L(a+b,p+e+z)-L(a,p)-L(b,z)
Gbad=S.expand((GH-GLbad).subs(n,n0).subs({a:2*p+e,b:q+z}).subs(q,z+e))
assert S.expand(Gbad-(2*e*(e-1)*(e+1)/3+p*p*(e+2*z)+p*(e*e+2*z*z+4*z)))==0
print('merge exact identities pass')
s=H-d
pp=r-u; mm=r-v
AA=(H-r)*(H-r+nu+alpha); BB=r*(r+nu+beta)
G=S.expand((s*BB-P(s,pp)+L(s,mm)+AA*pp-BB*mm).subs(n,2*H+nu+1))
X,Y,Z,T=S.symbols('X Y Z T', integer=True, nonnegative=True)
case=[{d:X,u:X+Y,v:X+Y+Z,r:T+X+Y+Z,H:2*(T+X+Y+Z)},
      {u:X,d:X+Y,v:X+Y+Z,r:T+X+Y+Z,H:2*(T+X+Y+Z)},
      {u:X+Y,v:X+Y+Z,d:2*X+Y+Z,r:T+X+Y+Z,H:2*(T+X+Y+Z)},
      {u:X,v:X+Z,d:2*X+Y+Z,r:T+X+Z,H:2*(T+X+Z)+Y}]
for typ,(nn,aa,bb) in enumerate([(0,0,1),(0,1,0),(1,0,0)],1):
  for i,sub in enumerate(case,1):
    g=S.Poly(S.expand(G.subs({nu:nn,alpha:aa,beta:bb}).subs(sub,simultaneous=True)),X,Y,Z,T)
    coeff={}
    for exp,c in g.terms():
      for k in product(*(range(a+1) for a in exp)):
        f=c*S.prod(stirling(a,b,kind=2)*S.factorial(b) for a,b in zip(exp,k))
        coeff[k]=coeff.get(k,0)+f
    assert all(c>=0 for c in coeff.values()),(typ,i,coeff)
    coeff={k:c for k,c in coeff.items() if c}
    print('type',typ,'case',i,'nonzero',len(coeff),'min',min(coeff.values()))
print('all 12 independent binomial expansions positive')
