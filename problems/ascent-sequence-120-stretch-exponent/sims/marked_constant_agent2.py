import sympy as S
u=S.symbols('u',positive=True)
q=1/(u*(u+2)**2)
w=u
X=1/(u+2)
Y=(u+1)/(u+2)
Tq=(1+q)*X+q*Y/2+(1+q)*Y*w/(2*(1+w))
k=S.factor(Y/(2*Tq))
M=S.factor((X/4+Y*(1+2*w)/(4*(1+w)**2))/(2*Tq))
assert S.simplify(k-u*(u+2)**2/((u+1)**2*(u+3)))==0
assert S.simplify(M/k-(3*u+2)/(4*(u+1)**2))==0
assert S.simplify(3*k*k/(4*M)-3*u*(u+2)**2/((u+3)*(3*u+2)))==0
p=S.symbols('p'); rho=next(r for r in S.nroots(p**3+5*p**2-8*p+1,n=40) if 0<r<1)
u0=(8-17*rho-3*rho**2)/7
K=(3*S.pi**2*k*k/(4*M))**S.Rational(1,3)
print('marked zero-drift resource/curvature and constant identities: PASS')
print('kappa =',k,'M =',M)
print('unmarked K =',S.N(K.subs(u,u0),15))
print('boundary K at y=1 =',S.N((K/4**S.Rational(1,3)).subs(u,u0),15))
print('boundary K at V=1 =',S.N((K/4**S.Rational(1,3)).subs(u,S.sqrt(2)-1),15))
