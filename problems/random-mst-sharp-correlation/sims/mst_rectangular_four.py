import sympy as s
from collections import Counter
from math import comb, factorial
from functools import lru_cache
z=s.symbols('z')
A=4*z*(56*z**5+116*z**4+71*z**3+52*z**2-17*z-8)/(4*z*z+z+1)**4
E=-3*(28*z*z+2*z-5)/(4*z+1)**4
@lru_cache(None)
def parts(n,k=1):
 if n==0:return ((),)
 return tuple((i,)+p for i in range(k,n+1) for p in parts(n-i,i))
def multiplicity(p):
 return factorial(sum(p))//s.prod(factorial(k) for k in p)//s.prod(factorial(v) for v in Counter(p).values())
def groups(m):
 for p in parts(m):
  if len(p)<2:continue
  nu=multiplicity(p)*(-1)**(len(p)-2)*factorial(len(p)-2)
  b=s.expand(sum(z**(m-k) for k in p)-(len(p)-1)*z**m)
  f=s.cancel((b*b-b.subs(z,z*z))/(z*s.diff(b,z)))
  q=s.cancel((s.diff(b,z)-b/z-s.diff(f,z))/s.diff(b,z))
  K=m*(m-1)-sum(k*k for k in p)
  yield p,nu,b,q,K
def bernstein(expr,a,b):
 p=s.Poly(s.expand(expr.subs(z,a+(b-a)*z)),z);n=p.degree()
 return [sum(p.nth(j)*s.Rational(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)]
def certify(expr,a,b):
 num,den=s.fraction(s.factor(expr))
 assert min(bernstein(num,a,b))>=0
 # Strict positivity of denominator follows from its explicit factors.
 assert den.subs(z,(a+b)/2)>0
def polyint(p):
 return sum(c/s.Rational(k[0]+1) for k,c in s.Poly(s.expand(p),z).terms())
def exact(n,m=4):
 R=C=0
 for i in range(1,m+1):
  for p in parts(i):
   mu=multiplicity(p)*(-1)**(len(p)-1)*factorial(len(p)-1)*comb(m,i)
   x=z**i;y=s.expand(sum(z**(m-k)-z**m for k in p));b=s.expand(x+y)
   R+=2*n*mu*polyint(s.cancel(((i-1)*x*b**(n-1)+(n-1)*x*y*b**(n-2))/z))
   if i<m:C+=2*mu*(m-i)*polyint(s.cancel(((i-1)*b**n+n*y*b**(n-1))/z))
 return R,C
def check():
 Q=s.Rational;half=Q(1,2)
 expected={(1,3):4*z*z*(z-1)*(2*z+1)*(8*z*z+3*z+4)/(4*z*z+z+1)**3,
 (1,1,2):-3*(48*z**3+29*z*z+7*z+1)/(4*z+1)**3,(2,2):Q(3,4),(1,1,1,1):Q(5,6)}
 total=0
 for p,nu,b,q,K in groups(4):
  assert s.cancel(nu*q-expected[p])==0
  total+=nu*q.subs(z,1)
 assert 2*total==-Q(137,150)
 assert s.cancel(s.diff(expected[1,3],z)-A)==0
 assert s.cancel(s.diff(expected[1,1,2],z)-E)==0
 for expr,a,b in [(2-A,0,1),(3+A,0,half),(3+A,half,1),(E+1,0,1),(15-E,0,1),(A+E,half,1),(A,half,1),(-E,half,1)]:
  certify(expr,Q(a),Q(b))
 assert -Q(137,150)+4*Q(9,16)**4<0
 assert 6-Q(137,150)-Q(4,5)-15*Q(3,8)**25>Q(15,4)+Q(27,100)
 for n in range(2,25):
  R,C=exact(n);p=Q(n+3,4*n)
  assert R<4*n*(n-1)*p*p
  assert C<12*n*p*p
  assert (n+3)*(n+2)-R-C<12*n*(n-1)*p*p
 print('PASS: all-order four-row theorem; exact checks n=2,...,24')
if __name__=='__main__':check()
