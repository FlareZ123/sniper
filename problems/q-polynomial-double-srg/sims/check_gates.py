"""Exact symbolic certificate for the parameter and triple gates in the dossier."""
from itertools import product
import sympy as s
t,r=s.symbols("t r", positive=True)
h=t*(1+t*r)/(1+r)
d=1+r*(h+t)
e=t*t-h
k=t*d+h-1
v=1+k+t*k+t*h+e
def z(x):
    return s.cancel(x)==0
def matzero(M):
    return all(z(x) for x in M)
M=[s.eye(4),
s.Matrix([[0,k,0,0],[1,h+t-2,t*(d-1),0],[0,d-1,(t-1)*d,h],[0,0,t*d,h-1]]),
s.Matrix([[0,0,t*k,0],[0,t*(d-1),d*t*(t-1),h*t],[1,d*(t-1),d*t*t-d*t+d+h-t-1,h*(t-1)],[0,d*t,d*t*(t-1),t*(h-1)]]),
s.Matrix([[0,0,0,t*h+e],[0,0,h*t,e],[0,h,h*(t-1),e],[1,h-1,t*(h-1),t*t+t-2*h]])]
P=s.Matrix([[1,k,t*k,t*h+e],[1,h+t-1,-t,-h],[1,-1,-t,t],[1,-d,h+d-1,-h]])
assert z(d*e-h*(h-1))
assert matzero(M[1]*M[1]-(h+t-2)*M[1]-k*M[0]-(d-1)*M[2])
assert matzero(M[1]*M[2]-t*(d-1)*M[1]-(t-1)*d*M[2]-t*d*M[3])
assert matzero(M[1]*M[3]-h*M[2]-(h-1)*M[3])
assert matzero(P*P-v*s.eye(4))
for a in range(4):
    # Multiplication on basis distance polynomials: row of P is a character.
    for i in range(4):
        for j in range(4):
            assert z(P[a,i]*P[a,j]-sum(M[i][l,j]*P[a,l] for l in range(4)))
X,A,B,C=s.symbols("X A B C")
cases=[
((1,1,1),(X,h+t-3-X,h+t-3-X,d*t-h-2*t+3+X,h+t-3-X,d*t-h-2*t+3+X,d*t-h-2*t+3+X,C)),
((1,1,2),(X,d-2-X,h+t-2-X,d*t-d-h-t+2+X,h+t-2-X,d*t-d-h-t+2+X,d*t-h-2*t+1+X,C)),
((1,2,3),(0,0,d-1,B,d*t-d-A,d+A-1,A,C)),
((1,3,3),(0,0,0,B,d*t-A,A,A,C))]
for ds,low in cases:
    u,vv,w=ds
    T=dict(zip(product([1,2],repeat=3),map(s.sympify,low)))
    T.update({key:s.Integer(0) for key in product(range(4),repeat=3) if 0 in key})
    T[0,w,vv]=T[w,0,u]=T[vv,u,0]=s.Integer(1)
    for count in range(1,4):
        for key in product([1,2,3],repeat=3):
            if key.count(3)!=count: continue
            a=key.index(3)
            i,j=[key[b] for b in range(3) if b!=a]
            T[key]=s.cancel(M[i][ds[a],j]-sum(T[key[:a]+(l,)+key[a+1:]] for l in range(3)))
    for a in range(3):
        for i,j in product(range(4),repeat=2):
            ks=[tuple(l if b==a else i if b==[c for c in range(3) if c!=a][0] else j for b in range(3)) for l in range(4)]
            assert z(sum(T[key] for key in ks)-M[i][ds[a],j])
    for key in T:
        if any(z(M[i][ds[a],j]) for a in range(3) for i,j in [tuple(key[b] for b in range(3) if b!=a)]):
            assert z(T[key])
    K=[s.cancel(sum(T[key]*s.prod(P[key[b],3 if b==a else 1] for b in range(3)) for key in T)) for a in range(3)]
    Z=T[3,3,3]
    W=T[3,1,1]
    if ds==(1,1,1): gate=X+r*r*Z-2*t+3+t*r
    if ds==(1,1,2): gate=X+r*r*Z-t+1
    if ds==(1,2,3): gate=(1-r)*(W-t+1)+r*r*Z
    if ds==(1,3,3): gate=(1-r)*(W-(1-r)*t+2)+r*r*Z
    rhs=-K[0]/(h+t)**3 if ds[1]==1 else -(K[0]+r*K[1])/((1+r)*(h+t)**3)
    assert z(gate-rhs),ds
    print("triple gate verified",ds,flush=True)
Bval=(t+1)*(t*t+2*t-1)
R=t*t+2*t-1
lam=t*t+t-2
mu=2*t*(t+1)
assert z((k+t*h+e).subs(r,1)-Bval)
assert z((k-t*h-e).subs(r,1)-R)
for a in range(4):
    assert z((P[a,1]-P[a,3]).subs(r,1)-(R if a in (0,1) else -t-1))
    assert z((P[a,1]+P[a,3]).subs(r,1)-[Bval,t-1,t-1,-(t+1)**2][a])
assert z((R+Bval/(lam+1))*(-(t+1)**2+Bval/(lam+1))+Bval*lam*(Bval-lam-1)/(lam+1)**2)
assert z(Bval-lam-1-t*t*(t+2))
print("all eigenmatrix, intersection matrix, triple gate and tight-cover identities verified")
