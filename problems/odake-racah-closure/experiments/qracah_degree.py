import sympy as s
q=s.Rational(1,2); N=4; a=q**(-N); b=s.Rational(1,1024); c=s.Rational(3,4); d=s.Rational(1,2); B=a*b*c/d/q
print('parameters',q,a,b,c,d,B)
y,z=s.symbols('y z');
A=lambda y:(1-a*y)*(1-b*y)*(1-c*y)*(1-B*y)/((1-B*y*y)*(1-B*q*y*y))
C=lambda y:d*(1-B*y/a)*(1-B*y/b)*(1-B*y/c)*(1-y)/((1-B*y*y/q)*(1-B*y*y))
Bn=lambda y:-A(y)-C(y)
E=lambda y:1/y+B*y-1-B
r0=s.factor(A(y)*C(q*y)+C(y)*A(y/q)+Bn(y)**2+s.Rational(13,6)*Bn(y))
D=s.prod((q**k+q**(-k)-2)*((q**k+q**(-k)+2)*B-(z+1+B)**2) for k in (1,2))
I=s.factor(-D.subs(z,E(y))*r0)
print('r0=',r0,'limit',s.limit(r0,y,0)); print('I(y)=',I)
Q=s.interpolate([(E(q**n),I.subs(y,q**n)) for n in range(N+1)],z)
print('I(z)=',s.factor(Q),'degree',s.degree(Q,z)); assert s.factor(Q.subs(z,E(y))-I)==0
print('D(z)=',s.factor(D))
# Full exact finite eigenbasis recurrence (multiplication by eta is dual tridiagonal matrix)
M=s.zeros(N+1)
for n in range(N+1):
 M[n,n]=Bn(q**n)
 if n<N: M[n+1,n]=A(q**n)
 if n>0: M[n-1,n]=C(q**n)
H=s.diag(*[E(q**n) for n in range(N+1)])
X=M*M+s.Rational(13,6)*M
G=s.prod((s.Symbol('u')**2-(q**k+q**(-k)-2)*(z+1+B)*s.Symbol('u')+(q**k+q**(-k)-2)*((q**k+q**(-k)+2)*B-(z+1+B)**2)) for k in (1,2))
G=s.Poly(G,s.Symbol('u'))
Z=s.zeros(N+1)
for m in range(N+1):
 for n in range(N+1):
  Z[m,n]=G.as_expr().subs({s.Symbol('u'):H[m,m]-H[n,n],z:H[n,n]})*X[m,n]
assert Z == s.diag(*[-Q.subs(z,E(q**n)) for n in range(N+1)])
print('exact closure matrix checked')
