import sympy as s
from fractions import Fraction
x,y,t=s.symbols('x y t')
q=lambda z:1-z+z**2-z**3/3
S=lambda z:q(z)**2
f=lambda z:-s.diff(S(z),z)
J=lambda z:z-z**2+z**3/3
K=lambda z:z-z**2/2
Q0=q(t)
Q1=1-J(x)-(1-x)*(K(t)-K(x))
Q2=1-J(x)-(1-x)*(K(y)-K(x))-(t-y)*(1-x)*(1-y)
I0=s.integrate(s.expand(Q0**3*S(t)**2),(t,0,1))
I1=2*s.integrate(s.integrate(s.expand(Q1**3*f(x)*S(t)),(x,0,t)),(t,0,1))
I2=2*s.integrate(s.integrate(s.integrate(s.expand(Q2**3*f(x)*f(y)),(x,0,y)),(y,0,t)),(t,0,1))
assert (I0,I1,I2)==(s.Rational(2085,10868),s.Rational(76827511,502101600),s.Rational(1410949,33473440))
assert I0+I1+I2==s.Rational(97159373,251050800)<s.Rational(2,5)
for i in [I0,I1,I2,I0+I1+I2]:print(i,float(i))
