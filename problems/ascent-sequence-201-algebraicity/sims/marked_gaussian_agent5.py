#!/usr/bin/env python3
"""Independent exact Schur complement and derivative checks for the 201 CLT."""
import sympy as s
u=s.symbols('u',positive=True)
x,y,w,v,L=s.symbols('x y w v L',positive=True)
D=u*u+3*u+1
p=u**3*(u+2)**2/D
lam=(u+1)*D
xc=D/(u*(u+2)); vc=u**2*(u+2)**2; wc=u/D
S=x/(x-1);R=v*w*x*y/(y-w*x)
F=L**2-L*(1+R+S)+S*(1-v*y)
sub={x:xc,y:1,w:wc,v:vc,L:lam}
red=lambda expr:s.factor(expr.subs(sub,simultaneous=True))
assert red(F)==0
# Implicit logarithmic derivatives of the simple Perron root, evaluated at the
# critical marks. The tilted step probabilities only depend on p, so these
# also apply to any interior mark pair with that product.
variables=[x,y,w]
logd=lambda expr,a:a*s.diff(expr,a)
FL=red(s.diff(F,L)); FL2=red(s.diff(F,L,2))
Li=[s.factor(-red(logd(F,a))/FL) for a in variables]
assert Li[:2]==[0,0]
H=s.Matrix(3,3,lambda i,j:s.factor(-(red(logd(logd(F,variables[i]),variables[j]))+red(logd(s.diff(F,L),variables[i]))*Li[j]+red(logd(s.diff(F,L),variables[j]))*Li[i]+FL2*Li[i]*Li[j])/(FL*lam)-Li[i]*Li[j]/lam**2))
G=H[:2,:2];c=H[:2,2];d=H[2,2]
alpha=(G.inv()*c).applyfunc(s.factor)
expected_alpha=s.Matrix([(u*u+2*u+2)/((u+1)*(u+3)*(3*u+2)),-4*D/((u+3)*(3*u+2))])
assert (alpha-expected_alpha).applyfunc(s.factor)==s.zeros(2,1)
tau=s.factor(d-(c.T*alpha)[0]);sigma=s.factor(G[1,1]-G[0,1]**2/G[0,0])
mu=s.factor(Li[2]/lam)
logp=s.factor(s.diff(p,u)/p)
expected_mu=u*(u+2)**2/((u+1)**2*(u+3))
expected_tau=u*(u+2)**2*D*(u*u+3*u+6)/((u+1)**4*(u+3)**3*(3*u+2))
expected_sigma=u*(u+2)**2*(3*u+2)/(2*(u+1)**4*(u+3))
for actual,expected in [(mu,expected_mu),(tau,expected_tau),(tau,s.diff(mu,u)/logp),(sigma,expected_sigma),(alpha[0],-s.diff(s.log(xc),u)/logp),(alpha[1],-s.diff(s.log(vc),u)/logp)]:
 assert s.factor(actual-expected)==0
# Product-one field reduction rho=(lambda)^(-1).
g=u**3+2*u*u-u-1
rho=1/lam
for actual,expected in [(mu,(4-3*rho-rho**2)/7),(tau,(9*rho**2-20*rho+7)/49),(sigma,(5-rho-rho**2)/14)]:
 numerator=s.fraction(s.factor(actual-expected))[0]
 assert s.rem(numerator,g,u)==0
print('PASS: full Perron Hessian, regression, Schur variance, critical conditional variance, pressure derivatives and p=1 reductions')
print('mu =',mu);print('alpha =',list(alpha));print('tau^2 =',tau);print('sigma^2 =',sigma)
