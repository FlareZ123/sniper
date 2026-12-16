"""Exact coefficient certificates for A88 two-positive simplex family."""
import sympy as S
from math import comb
r,u,v,q=S.symbols('r u v q');R,V,Z=S.symbols('R V Z')
Q=r*q+1-q
L=r*(q+(1-q)*v)+(1-q)+q*u
C=q*u+(1-q)*v
def F(n):return sum((n+1-j)*r**j for j in range(n+1))
def integ(expr):
    p=S.Poly(expr,q)
    return sum(c/S.Integer(i[0]+1) for i,c in p.terms())
def margin(k,l,typ):
    n=k+l;K=(n+1)*(n+2)
    if typ==2:
        side=sum(comb(k,j)*r**(k-j)*F(l+j)*v**(l+k-1-j) for j in range(k+1))
        load=K*integ(Q*(1-q)*L**k*C**(l-1))
    else:
        side=sum(comb(k-1,j)*r**(k-j)*F(l+j)*v**(l+k-1-j) for j in range(k))
        load=K*r*S.Rational(k-1,k+1)*integ(Q*(1-q)*L**(k-2)*C**l)
    return S.Poly(side-(1-u)*load,r,u,v)
P=S.Poly((1+R)*(1+V)*(1+Z)-R*V*Z,R,V,Z)
R1=S.Poly(1+R,R,V,Z);V1=S.Poly(1+V,R,V,Z)
VZ=S.Poly(V*(1+Z),R,V,Z);Vp=S.Poly(V,R,V,Z);one=S.Poly(1,R,V,Z)
def cert(f,swap):
    d=f.degree_list()
    nums=[one,VZ,Vp] if not swap else [R1,Vp,VZ]
    dens=[R1,P,V1] if not swap else [one,V1,P]
    powers=[([x**i for i in range(D+1)],[y**i for i in range(D+1)]) for x,y,D in zip(nums,dens,d)]
    res=S.Poly(0,R,V,Z)
    for ex,coef in f.terms():
        term=S.Poly(coef,R,V,Z)
        for i,e in enumerate(ex):term*=powers[i][0][e]*powers[i][1][d[i]-e]
        res+=term
    assert all(c>=0 for ex,c in res.terms()), (f,swap,res)
    return len(res.terms())
expected={(1,0,1,2):(4,2),(2,0,2,2):(23,12),(2,1,1,2):(35,23),
          (2,2,0,1):(17,23),(3,0,3,2):(68,36),(3,1,2,2):(92,59),
          (3,2,1,1):(56,59),(3,2,1,2):(108,86),(3,3,0,1):(71,86)}
for (n,k,l,typ),counts in expected.items():
    f=margin(k,l,typ)
    got=tuple(cert(f,sw) for sw in [False,True])
    assert got==counts
    print(n,k,l,typ,got,"PASS")
val=margin(3,1,2).as_expr().subs({r:S.Rational(1,3),u:1-S.Rational(19,20),v:1-S.Rational(19,20)**3})
assert val==S.Rational(-711062264879,23040000000000)
print("All 18 exact coefficient certificates PASS. N=4 route obstruction:",val)
