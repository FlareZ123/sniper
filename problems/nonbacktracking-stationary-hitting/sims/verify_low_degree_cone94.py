import sympy as S
x,y,z,t,h=S.symbols('x y z t h')
A=lambda x:(1-2*x)*(x-h/2)
U=lambda x,y:A(t)+(x-t)*(y-t)
D=lambda x:U(x,x)+A(x)
c=lambda x,y:1/(1-x-y)
B=c(t,x)+c(x,y)+c(x,z)
E=c(x,y)*(B*U(x,y)-c(x,y)*D(y))-c(x,z)*(B*U(x,z)-c(x,z)*D(z))
C=(1-2*y)/(2-3*y)+(1-2*z)/(2-3*z)
H=2*t*(1-C)/(2-C)
result=S.factor(E.subs(x,S.Rational(1,3)).subs(h,H))
expected=-9*t*(y-z)*(18*t*y*z-6*t*y-6*t*z-21*y*z+10*y+10*z-4)/((3*t-2)*(3*y-2)*(3*z-2)*(6*y*z-5*y-5*z+4))
assert S.cancel(result-expected)==0
assert S.cancel(D(x)-(1-t-x)*(x+t-h))==0
assert S.cancel(c(x,y)*(D(x)-U(x,y))-(x-t+(2*t-h)*(1-2*x)/(2*(1-x-y))))==0
r=S.symbols('r')
M=2*r*r-5*r+4
a=(r-1)/2
b=(r-1)*(2*r-3)/2
assert S.cancel(a/(r*M-1)+(r-a)/(r*r-1)-r/((r-1)*(2*r-1)))==0
assert S.cancel(b/(r*M-1)+(M-b)/(M*M-1)-M/((M-1)*(2*r-1)))==0
print("PASS: row identities, grounded-Green symmetry factorization, three-class profiles")
