import sympy as s
from functools import lru_cache
t,n,z=s.symbols('t n z'); a=s.Rational(5,3); b=s.Rational(5,6)
E=lambda n:n*(n+4)
xi=t*t-s.Rational(5,12); X=t**4-s.Rational(4,3)*t*t

def H(f,a=a,b=b):
 return s.expand((t+a)*(t+b)*(f.subs(t,t+1)-f)+(a-t)*(b-t)*(f.subs(t,t-1)-f))
@lru_cache(None)
def p(j):
 f=t**j
 for k in range(j-2,-1,-2):
  c=s.expand(H(f)-E(j)*f).coeff(t,k)/(E(j)-E(k))
  f=s.expand(f+c*t**k)
 assert s.expand(H(f)-E(j)*f)==0
 return f

def F(f):
 return s.expand((a+t-s.Rational(1,2))*xi.subs(t,t-s.Rational(1,2))*f.subs(t,t+s.Rational(1,2))+(a-t-s.Rational(1,2))*xi.subs(t,t+s.Rational(1,2))*f.subs(t,t-s.Rational(1,2)))
@lru_cache(None)
def q(j):
 f=F(p(j)); return s.expand(f/s.Poly(f,t).LC())

def recurrence(j):
 r=s.expand(X*q(j)); cs={}
 for k in range(j+4,max(-1,j-5),-1):
  c=r.coeff(t,k+2); r=s.expand(r-c*q(k)); cs[k-j]=c
 assert r==0,(j,r)
 return cs
assert H(xi,1-a,b)==s.Rational(8,3)*xi
assert s.expand(X.subs(t,t+s.Rational(1,2))-X.subs(t,t-s.Rational(1,2))-4*t*xi)==0
# Symbolic coefficients extracted independently by binomial convolution.
def C(n,k):return s.prod(n-i for i in range(k))/s.factorial(k) if k>=0 else 0
def h(n,j):return 2*(C(n,2*j+2)+(a+b)*C(n,2*j+1)+a*b*C(n,2*j))
A=s.cancel(h(n,1)/(E(n)-E(n-2)))
B=s.cancel((h(n,2)+A*h(n-2,1))/(E(n)-E(n-4)))
P=s.Poly((a+t-s.Rational(1,2))*xi.subs(t,t-s.Rational(1,2)),t)
def f(j):
 return s.expand(2*sum(P.nth(d)*C(n,d-2+2*j)*s.Rational(1,2)**(d-2+2*j) for d in range(4) if d-2+2*j>=0))
u=s.cancel((f(1)+A*f(0).subs(n,n-2))/f(0))
v=s.cancel((f(2)+A*f(1).subs(n,n-2)+B*f(0).subs(n,n-4))/f(0))
r2=u-s.Rational(4,3)-u.subs(n,n+4)
r0=s.cancel(v-s.Rational(4,3)*u-v.subs(n,n+4)-r2*u.subs(n,n+2))
R=(81*z**3+666*z*z+1401*z+268)/(3456*(z+3))
assert s.cancel(r0-R.subs(z,E(n)))==0
D=s.prod(k*k*(k*k-4*z-16) for k in range(1,5)); assert s.expand(D-9216*z*(z+3)*(4*z+7)*(4*z+15))==0
for j in range(11):
 c=recurrence(j)[0]
 print(j,c,R.subs(z,E(j)),c-R.subs(z,E(j)))
 assert c-R.subs(z,E(j))==(s.Rational(77,864) if j==0 else 0)
print('All symbolic identities and direct exact recurrence tests PASS.')
