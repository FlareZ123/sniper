"""Exact small-matrix identities for the rank-eight rigidity proof.
No external data or numerical arithmetic; requires SymPy.
"""
import sympy as S
from math import comb
# Check the additional signed rank-five row using the earlier exhaustive generator.
import check_rank4_rigidity_agent6 as R4
R4.check({'11223':1,'12223':-R4.Q(1,2)},
         {142:2*R4.a**2*R4.c,158:2*R4.a**3*R4.c,414:2*R4.a**2*R4.c**2})
a,b,p,q=S.symbols('a b p q'); c=a+b
u=1+p; v=1+q; w=1-(c*p+b*q)/a
D=lambda x:S.cancel(1/x-1)
du,dv,dw=map(D,(u,v,w))
A=lambda m:(m+1)*a*p+b*p+b*q
B=lambda m:A(m)-(m-1)*b*p*q
L=lambda m:A(m)-(m-1)*p*(c*p+b*q)
def same(x,y):
    assert S.cancel(x-y)==0,(x,y)
def cramer(M,rhs,i):
    N=M.copy();N[:,i]=rhs;return N.det()
R={}
for m in (2,3):
    M=S.Matrix([[c,m*a],[c*du,a*dw]])
    rhs=S.Matrix([c+m*a-m*b*q,b*q])
    same(M.det(),c*L(m)/(u*w))
    same(cramer(M,rhs,0),c*A(m)/w)
    same(cramer(M,rhs,1),c*B(m)/u)
    X=u*A(m)/L(m);Y=w*B(m)/L(m)
    for e in M*S.Matrix([X,Y])-rhs:same(e,0)
    R[m]=(X,Y)
X,Z=R[2];Y,W=R[3]
same(c*D(X)*Y+2*a*D(Z)*W-2*b*q,
    2*a*b*p**3*q*c*((2*a+b)*p+b*q)/(A(2)*B(2)*L(3)))
r=S.symbols('r');h=(r+2)*p
u=1+p;v=1-h/r;w=u;d=1+h
for i in (2,3):
    for z,ans in zip(R[i],(1,d)):
        same(z.subs(q,-(2*a+b)*p/b).subs(b,a*r),ans)
du,dv=map(D,(u,v));c=1+r
z5=[u,u*(1-h/2),v*(1-p/2)]
wt5=[2*c,1,r];same(sum(k*(z-1) for k,z in zip(wt5,z5)),0)
same(sum(k*z*e for k,z,e in zip(wt5,z5,[du,2*du,2*dv])),0)
same(dv-du,2*p*(r+1)/(u*v*r))
binom=lambda n,k:comb(n,k) if 0<=k<=n else 0
def moments(n,l,prev=None):
    dc=du if l==4 else 0
    dd=du if l==4 else D(d)
    de=dv
    dc2,dd2,de2=(0,0,0) if l==4 else tuple(map(D,prev))
    return [binom(n-4,l-3)*dc+binom(n-4,l-4)*dc2,
            2*binom(n-5,l-4)*dd+binom(n-5,l-5)*dd2,
            2*binom(n-5,l-4)*de+binom(n-5,l-5)*de2]
def mat(n):return S.Matrix([[1]*3,moments(n,4),moments(n,5,z5)])
def weights(n):return [2*c,n-4,(n-4)*r]
def rhs(n):return S.Matrix([sum(weights(n)),0,0])
N6=2*h*h-3*h*(r+3)+3*r+4
N7=6*p**3*(r+2)**2-p*p*(r*r+20*r+36)-p*(25*r*r+81*r+54)+35*r+60
M6=mat(6);M7=mat(7)
same(M6.det(),-4*p*p*(r+1)*(h-1)*(h+3*r+4)/(u*u*(h-2)*(h+1)*(h-r)))
same(M7.det(),-2*p*p*(r+1)*N7/((p-2)*u*u*(h-2)*(h+1)*(h-r)))
same(cramer(M6,rhs(6),1),-8*p*p*(r+1)*(h-3*r-4)/((p-2)*u*(h-r)))
same(cramer(M7,rhs(7),1),-15*p*p*(r+1)*(3*h-7*r-12)/((p-2)*u*(h-r)))
z6=[2*u*N6/((p-2)*(h-1)*(h+3*r+4)),
    u*(h-2)*(h+1)*(h-3*r-4)/((p-2)*(h-1)*(h+3*r+4)),v]
z7=[5*u*(3*h*h-5*h*(r+3)+7*r+12)/N7,
    5*u*(h-2)*(h+1)*(3*h-7*r-12)/(2*N7),
    -5*(p-2)*(h-r)*(3*h*h+h*(5*r+3)-7*r-12)/(2*r*N7)]
for n,M,z in ((6,M6,z6),(7,M7,z7)):
    for e in M*S.Matrix([k*x for k,x in zip(weights(n),z)])-rhs(n):same(e,0)
res=sum(k*x*e for k,x,e in zip(weights(7),z7,moments(7,6,z6)))
same(res,45*p*p*(r+1)*(r+2)*(h-r-4)**2*(h*h-3*r*h-9*r-16)/((h-3*r-4)*N6*N7))
print('PASS: rank-six mixed-locus identity, singular exclusions, rank-seven contradiction')
