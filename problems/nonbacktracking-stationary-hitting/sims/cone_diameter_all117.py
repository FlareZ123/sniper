import sympy as S
t,a,b,u=S.symbols('t a b u')
r=1-2*t; w=t+a; v=t+b; eta=t+u
L=t/(1+eta)+b; D=(r-2*b)*L
E=r*L/(r-a)+r*L/(t*(r-u))-b/t-eta*b/(t+a)-1-a*D/((r-a-b)*(r-b))
parts=b*a/(t+a)+b*u*(a+t*(2*t+u))/(t*(r-u)*(t+a))+u*(2*t+u)/((1+eta)*(r-u))+a*L*b*(b-a)/((r-a)*(r-a-b)*(r-b))
assert S.cancel(E-parts)==0
w,t=S.symbols('w t')
assert S.expand((S.Rational(2,3)-w)*(S.Rational(2,3)-t)-(1-2*w)*(S.Rational(1,3)-t)-(S.Rational(1,9)+t*(S.Rational(1,3)-w)))==0
print('Exact E0 nonnegative decomposition and strict cut margin PASS')
