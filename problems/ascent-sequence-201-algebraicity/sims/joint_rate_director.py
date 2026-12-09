"""Exact algebra diagnostics for the shared 120/201 joint rate theorem."""
import sympy as s
u,q,r,m,a=s.symbols('u q r m a', positive=True)
U=(1-r)**2/((1+q)*(1+r*r/q))
V=(r/q)**2
E=r/(1-r)+r*r/(q+r*r)
D=2*r/(1-r)+q/(1+q)+r*r/(q+r*r)
M=s.factor(1/((1+q)*D)); A=s.factor(E*M)
assert s.cancel(M-(q+r*r)*(1-r)/((q+r)**2*(1+r)))==0
assert s.cancel(A-r/((q+r)*(1+r)))==0
qc=1/(u*(u+2)**2); rc=1/(u+2)
assert s.cancel(E.subs({q:qc,r:rc})-1)==0
assert s.cancel(M.subs({q:qc,r:rc})-u*(u+2)**2/((u+1)**2*(u+3)))==0
assert s.cancel((E-1)-(r**3+2*q*r-q)/((1-r)*(q+r*r)))==0
Q=r*(1-a*(1+r))/(a*(1+r))
assert s.cancel(A.subs(q,Q)-a)==0
assert s.cancel(M.subs(q,Q)-a*(1-r)*(1-a+a*r*r)/r)==0
# Exact factorization of the interior rate optimizer's cubic.
assert s.expand(r*(m-M.subs(q,Q))).simplify()==s.expand(m*r-a*(1-r)*(1-a+a*r*r)).simplify()
# Oblique edge tilt derivative and limiting q=0 densities.
z=(1-r)**2/r
assert s.cancel(-1/(r*s.diff(s.log(z),r))-(1-r)/(1+r))==0
assert s.cancel(M.subs(q,0)-(1-r)/(1+r))==0
assert s.cancel(A.subs(q,0)-1/(1+r))==0
# Interior-branch rate derivative and matching growth at the phase boundary.
p=u**3*(u+2)**2/(u*u+3*u+1); lam=(u+1)*(u*u+3*u+1)
assert s.cancel((s.diff(s.log(lam),u)/s.diff(s.log(p),u))-u*(u+2)**2/((u+1)**2*(u+3)))==0
assert s.cancel((U*V).subs({q:qc,r:rc})-p)==0
assert s.cancel(V.subs({q:qc,r:rc})-u*u*(u+2)**2)==0
assert s.cancel(1+1/qc-lam)==0
assert s.limit(lam/p,u,s.oo)==1
print('PASS: phase matching, exact density gradients, cubic inversion, oblique edge and diagonal identities')
