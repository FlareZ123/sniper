"""Exact algebra diagnostics for the 120 marked phase theorem (SymPy)."""
import sympy as S
u,t,x,y,q=S.symbols("u t x y q", positive=True)
a=1-t
s=y/x
w=q*x
A=t/a**2+t**2*x/a**3
B=s/a+t**2*x/a**2+t*x*s/a**2
C=t*x*s/a
X2=q*q*x
Y2=s*(1+q)*(1+q*x)
assert S.factor((B-X2-Y2).subs(t,q/(1+q)))==0
assert S.factor((A*C-X2*Y2).subs(t,q/(1+q)))==0
Q=1/(u*(u+2)**2)
T=S.factor(Q/(1+Q))
XX=u*u*(u+2)**2
YY=S.factor(u*u*(u+1)/(1+Q))
sub={q:Q,x:XX,y:YY}
assert S.factor(X2.subs(sub, simultaneous=True)-1/(u+2)**2)==0
assert S.factor(Y2.subs(sub, simultaneous=True)-(u+1)**2/(u+2)**2)==0
assert S.factor((YY/XX)-(1-T)*(u+1)/(u+2)**2)==0
G=-S.log(T)
d=S.factor(S.diff(G,u)/(S.diff(YY,u)/YY))
dd=S.factor(S.diff(d,u)/(S.diff(YY,u)/YY))
assert S.factor(d-u*(u+2)**2/((u+1)**2*(u+3)))==0
assert S.factor(dd-u*(u+2)**2*(u**2+3*u+1)*(u**2+3*u+6)/((u+1)**4*(u+3)**3*(3*u+2)))==0
uc=S.sqrt(2)-1
assert S.simplify(XX.subs(u,uc)-1)==0
assert S.simplify(YY.subs(u,uc)-(3-2*S.sqrt(2)))==0
assert S.simplify(d.subs(u,uc)-S.sqrt(2)/4)==0
assert S.simplify(dd.subs(u,uc)-(13*S.sqrt(2)-7)/136)==0
p=t**3+5*t**2-8*t+1
def red(f):
    n,b=S.cancel(f).as_numer_denom()
    return S.rem(S.rem(n,p,t)*S.invert(b,p,t),p,t)
ur=(8-17*t-3*t*t)/7
assert red(T.subs(u,ur)-t)==0
assert red(YY.subs(u,ur)-1)==0
assert red(d.subs(u,ur)-(4-3*t-t*t)/7)==0
assert red(dd.subs(u,ur)-(9*t*t-20*t+7)/49)==0
# Mass identity at critical X+Y=1, no numerical premises.
X,Y,s0,w0,a0=S.symbols("X Y s0 w0 a0")
assert S.factor(S.expand((s0*w0+a0*X*Y)-(1-s0)).subs(s0,a0*Y**2/(1+w0))-(a0*Y*(X+Y)-1))==0
print("PASS: positive factorization, critical parametrization, derivative and switch identities")
