"""Verify uniform resultant identities and their nonzero sign certificates."""
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

def factors(X,b):
    E=X**4*b-2*X**3*b**2-6*X**3*b+2*X**3+X**2*b**3+8*X**2*b**2+12*X**2*b-4*X**2-2*X*b**3-8*X*b**2-16*X*b-10*X+b**3+2*b**2+b
    C=-X**2*b+X**2+X*b**2+3*X*b-4*X-2*b**2-2*b
    D=-X**2+X*b+3*X-b+2
    W=X**3*b-2*X**2*b**2-6*X**2*b+2*X**2+X*b**3+8*X*b**2+12*X*b-4*X-2*b**3-10*b**2-20*b-12
    return E,C,D,W

X,b,a=sp.symbols('X b a')
u=X-3;q=b+1;d=u+a+1;S=X*(a+b);E0=(a+b)*u;E1=d*(b*u+a*q);E=E0+E1
J=S*q*d-b*q*d-u*S
Wn=b*(S-2*b)*E1*q*q*d*d+(u*S-b*q*d)**2*E
B=-X+b+2;Est,Cst,Dst,Wst=factors(X,b)
pairs=[
(S,X**2*b*q*B),
(d,-X*u*B),
(E,b*u*q*B*Est),
(S-b,-X**2*b*u),
(S*d-b*d-S,X**3*b*B*(-X+b+4)**2),
(q*d-2*u,u*q*Cst),
(q*d-q-u,b*q*q*Dst),
(d-2,X**3-3*X**2*b-9*X**2+2*X*b*b+13*X*b+20*X-2*b*b-2*b),
(Wn,X**5*b**3*u**4*q**4*B**3*Cst*Wst)]
for f,R in pairs:
    assert sp.expand(sp.resultant(J,f,a)-R)==0
print('9 exact resultant identities passed')
r,x,y=ring('x,y',QQ)
for side in ('lo','hi'):
    l=x+QQ(71,2) if side=='lo' else x
    h=y+QQ(71,2) if side=='hi' else y
    X=l+h;b=QQ(10,61)*l+QQ(2,3)*h
    E,C,D,W=factors(X,b)
    for name,p,n in [('E_star',E,21),('W_star',W,15),('-C_star',-C,10),('-D_star',-D,6)]:
        assert len(p)==n and all(v>0 for v in p.values()) and p.get((0,0),0)>0
        print(side,name,n,'positive coefficients')
