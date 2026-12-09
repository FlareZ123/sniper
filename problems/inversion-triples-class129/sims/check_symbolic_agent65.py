#!/usr/bin/env python3
"""Independent exact symbolic elimination and orbit checks (SymPy)."""
import sympy as S
from sympy import symbols, factor, cancel
t,u=symbols('t u'); rho=u-1
X=(u-1-t*u*u)/(t*u*(u-1)); Y=rho*X; s=u*X
VX,VY,G=symbols('VX VY G')
D=(X*VX-Y*VY)/(X-Y)
E=1-(X*VY-Y*VX)/(X-Y)
P=((1-1/s)*(D-1)+t*G)/(t*s)
Eq=((1-t*s)*(1-s)+t*s*s)*P-((1-t*s-t-t*s)*D+t-t*E)*(1-s)-t*s*G
Eq5=(u-X)*(1-Y)*VX-rho*(u-rho*Y)*(1-X)*VY-(1-rho)*(u+Y)*(1-X)*(1-Y)-(1-rho)*Y*G
coeff=lambda f,z:factor(S.diff(f,z))
fac=factor(coeff(Eq,VX)/coeff(Eq5,VX)); print('Elimination proportionality factor:',fac)
assert cancel(Eq-fac*Eq5)==0
v=symbols('v'); phi=1/(1-t*v); x=lambda v:1/t-v-1/(t*v); p=lambda v:v*(1-t*v); C=lambda v:p(v)-x(v)
assert cancel(X.subs(u,phi)-x(v))==0
assert cancel(Y.subs(u,phi)-x(phi))==0
assert cancel(phi-x(v)-phi*C(v))==0
assert cancel(phi-(phi-1)*x(phi)-phi*C(1/t-v))==0
assert cancel(phi+x(phi)-phi*p(v))==0
assert cancel((u-X)*(1-Y)-rho*(u-rho*Y)*(1-X)-(1-rho)*Y-(1-rho*rho)*(1-X)*(1-Y))==0
q,z=symbols('q z'); tt=q/(1+q)**2; K=1+q; vv=K*(1-z/q)/(1-z)
assert cancel(phi.subs({v:vv,t:tt})-vv.subs(z,q*z))==0
assert cancel((1/t-v).subs({v:vv,t:tt})-vv.subs(z,1/z))==0
xx=factor(x(vv).subs(t,tt)); pp=factor(p(vv).subs(t,tt)); CC=factor(C(vv).subs(t,tt)); print('x(z)=',xx,'p(z)=',pp,'C(z)=',CC)
assert cancel(xx+(1-q)**2*(1+q)*z/(q*q*(1-z/q)*(1-z)))==0
assert cancel(pp-(1-z/q)*(1-q*z)/(1-z)**2)==0
assert cancel(CC-1-z*(1-q)**2*(1-q*z)/(q*(q-z)*(1-z)**2))==0
a,b,c,w=symbols('a b c w'); c=q/(a*b)
Cf=lambda z:(1-z/a)*(1-z/b)*(1-z/c)/((1-z/q)*(1-z)**2)
ratio=(1-a*q*w)/(1-a*w)*(1-a*a*w)*(1-a*b*w)*(1-a*c*w)/((1-q*w)*(1-a*q*w/b)*(1-a*q*w/c))
assert cancel(Cf(1/(a*w))/Cf(a*q*w)-ratio)==0
diff=factor((xx-xx.subs(z,q*z))*(1-z))
print('(x(z)-x(qz))*(1-z)=',diff)
assert cancel(diff/ (z*(1+z)/((1-z/q)*(1-q*z)))-(diff/ (z*(1+z)/((1-z/q)*(1-q*z)))).subs(z,a))==0
H,FV,FS=symbols('H FV FS'); ss=symbols('s'); expr=(1-ss)*(H-1-t*v/(ss-v)*(ss*FS-v*FV))-t*v*ss*(FV-H)
assert cancel(expr.subs(ss,phi) - (expr.subs(ss,phi).diff(FV)/ (-(1-v*(1-t*v)**2)))* (1-v*(1-t*v)+t*v*FS-(1-v*(1-t*v)**2)*FV))==0
print('PASS: independent symbolic elimination and orbit checks')
