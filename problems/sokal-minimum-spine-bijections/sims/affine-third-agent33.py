"""Exact symbolic certificate for the third-highest affine Hankel band."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import factorial
import sympy as S
r,t,a,z,L,y,u,h=S.symbols('r t a z L y u h')
M=S.symbols('M1:5'); E=S.symbols('E1:5'); lam=a+z
phi=[S.S(0),S.S(1)]
for n in range(2,7):
    p=sum(phi[j]*u**j for j in range(1,len(phi)))
    q=sum(sum(z**j/factorial(j)*a**(k-j) for j in range(k+1))*p**k for k in range(n))
    phi.append(S.expand(S.Poly(q,u).nth(n-1)/n))
p=sum(phi[j]*u**j for j in range(1,len(phi)))
log=S.Poly(sum(a**j*p**j/j for j in range(1,5)),u)
mgf=[S.S(1)]
for n in range(1,5):
    mgf.append(S.expand(sum(j*(log.nth(j)*u**j+phi[j+2]*u**(j+2))*mgf[n-j] for j in range(1,n+1))/n))
H=[S.S(1),y]
for j in range(2,13): H.append(S.expand(y*H[-1]-(j-1)*L*H[-2]))
d=[S.S(1)]+[S.expand(sum(c*H[e[0]]/L**e[0] for e,c in S.Poly(mgf[j],u).terms())) for j in range(1,5)]
logs=[0,d[1],d[2]-d[1]**2/2-a,d[3]-d[1]*d[2]+d[1]**3/3+a*y,d[4]-d[1]*d[3]-d[2]**2/2+d[1]**2*d[2]-d[1]**4/4-a*y**2-a*(2*a+z)-a**2/2]
P=[{}]+[{(e[0],):c for e,c in S.Poly(S.expand(q),y).terms()} for q in logs[1:]]
def mul(A,B):
    C=defaultdict(lambda:S.S(0))
    for i,b in A.items():
        for j,c in B.items(): C[tuple(sorted(i+j))]+=b*c
    return C
def add(*As):
    C=defaultdict(lambda:S.S(0))
    for A,m in As:
        for i,b in A.items(): C[i]+=m*b
    return C
W=[{():S.S(1)}]
for n in range(1,5): W.append(add(*[(mul(P[j],W[n-j]),S.Rational(j,n)) for j in range(1,n+1)]))
@lru_cache(None)
def moment(ds):
    if not ds:return S.S(1)
    if ds[0]==0:return r*moment(ds[1:])
    if sum(ds)%2:return S.S(0)
    k=ds[-1]-1;other=ds[:-1]
    v=sum(d*moment(tuple(sorted(other[:i]+other[i+1:]+(k+d-1,)))) for i,d in enumerate(other))
    v+=sum(moment(tuple(sorted(other+(i,k-1-i)))) for i in range(k))
    return S.expand(v)
def expect(A):
    return S.expand(sum(S.expand(c*moment(i)*L**(sum(i)//2)) for i,c in A.items() if sum(i)%2==0 and moment(i)))
@lru_cache(None)
def distinct(part):
    if not part:return {():S.S(1)}
    v=part[-1]; rest=part[:-1]
    return add((mul({(v,):S.S(1)},distinct(rest)),1),*[(distinct(tuple(sorted(rest[:i]+(k+v,)+rest[i+1:]))),-1) for i,k in enumerate(rest)])
def parts(n,m=None):
    if n==0:yield ();return
    if m is None:m=n
    for i in range(min(n,m),0,-1):
        for pp in parts(n-i,i):yield (i,)+pp
def mult(part):return S.prod(factorial(c) for c in Counter(part).values())
def falling(n,k):return S.prod(n-i for i in range(k))
F=0
for n in range(5):
    for part in parts(n):
        C=S.cancel(expect(mul(distinct(tuple(sorted(part))),W[4-n])).subs(L,lam)/falling(r,len(part)))
        B=0
        for terms in product(*(S.Poly(falling(y,k)/factorial(k),y).terms() for k in part)):
            powers=tuple(sorted(e[0] for e,c in terms));coef=S.prod(c for e,c in terms)
            if not coef:continue
            assert all(powers)
            B+=coef*sum(c*S.prod(M[j-1] for j in ds) for ds,c in distinct(powers).items())
        F+=C*B/mult(part)
F=S.cancel(F); num,den=S.fraction(F)
assert S.expand(den-288*lam**6)==0
N=S.Poly(num,*M)
R=S.Poly(S.expand(sum(c*S.prod(sum(S.binomial(j,k)*t**(j-k)*([r]+list(E))[k] for k in range(j+1))**e for j,e in enumerate(m,1)) for m,c in N.terms())),*E)
@lru_cache(None)
def monomial_coef(powers,part):
    if not powers:return int(not any(part))
    if sum(powers)!=sum(part):return 0
    j=powers[0]
    return sum(monomial_coef(powers[1:],part[:i]+(e-j,)+part[i+1:]) for i,e in enumerate(part) if e>=j)
Ccount=0
for rr in (None,3):
    for n in range(4):
        C=0
        for part in parts(n):
            c=S.expand(sum(c*monomial_coef(tuple(j for j,e in enumerate(m,1) for _ in range(e)),part) for m,c in R.terms() if sum(j*e for j,e in enumerate(m,1))==n))
            C+=c*falling(r,len(part))/mult(part)
            if rr is None:q=S.Poly(S.expand(C.subs(r,4+h)),a,z,h,t)
            else:
                pol=S.cancel(C.subs(r,rr)*lam**3/den)
                assert S.denom(pol).is_number
                q=S.Poly(S.expand(pol.subs(t,1+h)),a,z,h)
            assert all(c>=0 for c in q.coeffs()),(rr,part)
            Ccount+=len(q.terms())
print('Muirhead prefix coefficients:',Ccount)
s0=S.Symbol('s0');c0=s0+2
C=(6*a**4+16*a**3*z+15*a**2*z**2+8*a*z**3+2*z**4)/12
R1=s0*a*((2*s0-4)*a+(s0-3)*z)/(2*lam)+s0*(s0-1)*(s0-2)*C/lam**3+s0*c0*a+lam*s0*c0*(s0/2-1)+lam*s0*c0**2/2+s0*(s0-1)*c0*a**2/(2*lam)
U=(2+3*s0)*a+(1+s0)*z
q=S.Poly(S.expand(S.cancel(lam**3*(R1+z-(2*s0-1)*U)).subs(s0,3+h)),h,a,z)
assert all(c>=0 for c in q.coeffs());assert S.cancel(lam*(R1+z-(2*s0-1)*U).subs(s0,2)-4*a*a-7*a*z-8*z*z)==0
print('Boundary certificate coefficients:',len(q.terms())+3)
def Fmom(n,aa,zz):
    x=S.Symbol('x');p=S.S(1);out=[p]
    for j in range(n):
        q=S.Poly(x*p.subs(x,x+zz),x);p=S.expand(sum(c*factorial(e[0])//factorial(i)*aa**(e[0]-i)*x**i for e,c in q.terms() for i in range(1,e[0]+1)))
        out.append(p)
    return out
for rr,tt,aa,zz in ((3,3,1,1),(3,4,2,1),(4,4,1,0),(4,5,1,1)):
    x=S.Symbol('x');mm=Fmom(tt+2*rr-2,aa,zz)
    b=rr*(rr-1)//2; N=rr*(tt+rr-1)
    D=S.Poly(S.Matrix([[mm[tt+i+j] for j in range(rr)] for i in range(rr)]).det(method='domain-ge'),x)
    bulk=S.cancel(F.subs({r:rr,**{M[j-1]:rr*tt**j for j in range(1,5)},a:aa,z:zz}))*S.prod(factorial(j) for j in range(rr))*(aa+zz)**b
    correction=0
    if tt==rr:
        correction=aa*S.Poly(mm[tt+1],x).nth(1)*S.prod(factorial(j) for j in range(rr-1))*(aa+zz)**((rr-1)*(rr-2)//2)
    assert D.nth(N-b-2)==bulk+correction,(rr,tt,aa,zz,D.nth(N-b-2),bulk,correction)
print('4 direct solid minors agree')
for I,J,aa,zz in (((0,2,3),(4,5,7),1,1),((1,2,4),(3,4,5),2,1),((1,3,4),(2,3,5),1,0),((0,1,2,4),(5,6,7,9),1,1)):
    rr=len(I);b=rr*(rr-1)//2;N=sum(I)+sum(J);xx=S.symbols('X:'+str(rr));x=S.Symbol('x')
    vand=S.prod(xx[j]-xx[i] for i in range(rr) for j in range(i+1,rr))
    SP=S.Poly(S.cancel(S.Matrix([[q**i for q in xx] for i in I]).det()*S.Matrix([[q**j for q in xx] for j in J]).det()/vand**2),*xx)
    bulk=sum(c*F.subs({r:rr,**{M[j-1]:sum(k**j for k in m) for j in range(1,5)},a:aa,z:zz}) for m,c in SP.terms())*S.prod(factorial(j) for j in range(rr))*(aa+zz)**b
    mm=Fmom(I[-1]+J[-1],aa,zz)
    D=S.Poly(S.Matrix([[mm[i+j] for j in J] for i in I]).det(method='domain-ge'),x)
    correction=0
    if I[0]+J[0]==rr:
        v0=S.prod(K[j]-K[i] for K in (I[1:],J[1:]) for i in range(rr-1) for j in range(i+1,rr-1))
        correction=aa*S.Poly(mm[rr+1],x).nth(1)*v0*(aa+zz)**((rr-1)*(rr-2)//2)/S.prod(factorial(j) for j in range(rr-1))
    assert D.nth(N-b-2)==bulk+correction,(I,J,D.nth(N-b-2),bulk,correction)
print('4 direct gapped minors agree')
