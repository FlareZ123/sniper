"""Exact rational symbolic verification of the rank-two surface obstruction."""
import sympy as s
p,u,v,w,a,b,c=s.symbols('p u v w a b c', real=True)
D=p*p-1
def assert0(x):
    assert s.cancel(x)==0, s.factor(x)
def deriv(f,vs,vel):
    return sum(s.diff(f,t)*r for t,r in zip(vs,vel))
F=(4*p*p-3)*u*u/(p*D)+p**5*v*v/D+p*D*(5*p*p+1)/2
G=u*u/(p**5*D)-(p*p-2)*v*v/(p*D)-D*(p*p+5)/(2*p**3)
vs=[p,u,v,w]
assert0(deriv(u/(p*p*D),vs,[u,F,w,0])+deriv(p*p*v/D,vs,[v,w,G,0])-2*D/p)
assert0(deriv(u/(p**3*D),vs,[u,F,w,0])+deriv(p**3*v/D,vs,[v,w,G,0])+(p+1/p)*D/(2*p))
dx=[u,F,w,deriv(F,vs,[v,w,G,0])]
dy=[v,w,G,deriv(G,vs,[u,F,w,0])]
vars0=[p,u/(p*D),p*p*v/D,(p*w-u*v)/D]
sub={u:a*p*D,v:b*D/p**2,w:(c*D+a*b*D**2/p)/p}
Xv=[a*p*D,(p*p-2)*a*a+b*b+(5*p*p+1)/2,a*b*(p*p-3)+c*p,3*D*(2*a*c+3*b*p)]
Zv=[b*p*D,p*(c-2*a*b*p),p*p*(2*a*a-2*b*b-p*p-5)/2,D*(9*a*p-4*b*c)]
for q,xx,zz in zip(vars0,Xv,Zv):
    assert0(deriv(q,vs,dx).subs(sub,simultaneous=True)-xx)
    assert0((p**3*deriv(q,vs,dy)).subs(sub,simultaneous=True)-zz)
X=lambda f:deriv(f,[p,a,b,c],Xv)
Z=lambda f:deriv(f,[p,a,b,c],Zv)
C=108*D*(a*a+b*b)+20*c*c-9*(p**4+10*p*p+1)
assert0(X(Z(c))-Z(X(c))-3*a*D*Z(c)+p*D*C/2)
assert0(X(C)-72*D*(a*(10*p*p+2)+8*b*c*p)-160*D*a*c*c-4*a*D*C)
assert0(Z(C)+72*D*(b*(2*p**4+10*p*p)-8*a*c*p)+160*D*b*c*c)
assert0(a*(a*(90*p*p+18+20*c*c)+72*b*c*p)+b*(b*(18*p**4+90*p*p+20*c*c)-72*a*c*p)-a*a*(90*p*p+18+20*c*c)-b*b*(18*p**4+90*p*p+20*c*c))
print("14 exact rational identities PASS")
