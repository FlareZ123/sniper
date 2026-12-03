import sympy as s
r,t,v=s.symbols('r t v'); g=t**3+5*t*t-8*t+1; gr=g.subs(t,r)
poly=s.Poly(gr,r,domain=s.QQ)
def red(x):
 n,d=s.fraction(s.cancel(x));n=s.rem(s.Poly(n,r,domain=s.QQ),poly);d=s.rem(s.Poly(d,r,domain=s.QQ),poly);return (n*s.invert(d,poly)%poly).as_expr()
A=64*t**6*(1-t)**2
B=-16*t**8-400*t**7+1136*t**6-1008*t**5+272*t**4+16*t**3
C=t**8+148*t**7+226*t**6-1952*t**5+2819*t**4-1512*t**3+298*t*t-28*t+1
D=-4*t**7-335*t**6+1419*t**5-2082*t**4+1249*t**3-272*t*t+27*t-1
P=A*v**3+B*v*v+C*v+D
U=s.Rational(11,8)-5*r/4-r*r/4;e=47*r*r+242*r-339
rsub={t:r,v:e}
pe=red(s.diff(P,v).subs(rsub));ep=red(-red(s.diff(P,t).subs(rsub))/pe)
logpv=red((red(s.diff(P,v,t).subs(rsub))+red(s.diff(P,v,2).subs(rsub))*ep)/pe)
h02=red(-16384*r**7*(r-1)**3*(-r*s.diff(g,t).subs(t,r))**7/(4*red(A.subs(t,r))**2*pe**2))
hlog=red((7/r+3/(r-1)+s.Rational(7,2)*s.diff(g,t,2).subs(t,r)/s.diff(g,t).subs(t,r)-2*s.diff(A,t).subs(t,r)/A.subs(t,r)-2*logpv)/2)
print('h0 squared:',h02,'hlog:',hlog)
assert red(h02-(176*r*r+1086*r-139))==0
assert red(hlog-(33*r*r+145*r-389)/14)==0
# c1 = 63/8 + (9/2)rho h'(rho)/h(rho) (ratio Gamma(-7/2)/Gamma(-9/2)=-9/2).
c1=red(s.Rational(63,8)+s.Rational(9,2)*r*hlog)
assert red(c1-(-45*r*r/7-s.Rational(1125,28)*r-s.Rational(153,56)))==0
print('c1:',c1)
# critical covariance match at p=1
u=(8-17*r-3*r*r)/7
assert red(u**3+2*u*u-u-1)==0
D0=u*u+3*u+1
assert red(1/r-(u+1)*D0)==0
assert red(D0/u-(39-5*r*r-26*r)/7)==0
var=red(u*(u+2)**2*(3*u+2)/(2*(u+1)**4*(u+3)))
assert red(var-(5-r-r*r)/14)==0
print('critical conditional variance:',var)
print('PASS: independent discriminant amplitude/correction and cone-to-algebraic crossover match')
