#!/usr/bin/env python3
"""Exact one-virtual-state q-Racah counterexample to Odake (2019), C1.
Source arXiv:1804.10352v2 (2.18),(2.20),(2.24),(2.30),(4.25), (A.1),(A.5).
No numerical roots or generic recurrence assumption: construct the seven-by-seven
physical eigenbasis and check the full matrix recurrence and gap residual.
"""
import sympy as s
from functools import reduce
q=s.Rational(1,2); N=6; a=q**(-N); b=s.Rational(1,8192); c=s.Rational(3,4); d=s.Rational(1,2)
h=a*b*c/(d*q); M=1; v=1; L=3; rho=d*q**M
u,t,z,w=s.symbols('u t z w')
assert 0<a*b<d*q**(v+1)<d<1 and q*d<c<1 and h<q**(2*L-1)
def eta(x,dd): return (q**(-x)-1)*(1-dd*q**x)
def xi_slope(aa,bb,cc,dd):
    ap=dd*q/aa; bp=dd*q/bb; hp=dd*q*cc/(aa*bb)
    return (1-hp*q)/((1-ap)*(1-bp)*(1-cc))
k=xi_slope(a,b,c,d); kp=xi_slope(a*q,b*q,c*q,d*q)
Xi=lambda x: 1+k*eta(x,d)
Xip=lambda x: 1+kp*eta(x,rho)
assert all(Xi(j)>0 and Xip(j)>0 for j in range(-1,N+2))
# Monic X has degree three, X(0)=0, divided difference Xi*(linear Y),
# and zero Laurent constant.  The identity holds as Laurent polynomials.
B2,B1,Y1,Y0=s.symbols('B2 B1 Y1 Y0')
X=u**3+B2*u**2+B1*u
p=(1/w-1)*(1-rho*w); pm=(q/w-1)*(1-rho*w/q); t0=(1/w-1)*(1-d*w)
diff=s.expand((p*p+p*pm+pm*pm)+B2*(p+pm)+B1-(1+k*t0)*(Y1*t0+Y0))
const=s.expand(X.subs(u,p)).coeff(w,0)
sol=s.solve([s.expand(diff).coeff(w,j) for j in range(-2,3)]+[const],[B2,B1,Y1,Y0],dict=True)[0]
X=s.factor(X.subs(sol)); Y=s.factor((Y1*t+Y0).subs(sol))
print('parameters',q,a,b,c,d,h,'seed slopes',k,kp);print('X=',X);print('Y=',Y)
assert s.expand(diff.subs(sol))==0 and s.expand(X.subs(u,p)).coeff(w,0)==0
# Construct continuous gauged Hamiltonian restricted to physical grid.
def B(x):
    y=q**x
    return -(1-a*y)*(1-b*y)*(1-c*q*y)*(1-d*q*y)/((1-d*q*y*y)*(1-d*q*q*y*y))
def D(x):
    y=q**x
    return -h*(1-d*q*y/a)*(1-d*q*y/b)*(1-d*y/c)*(1-y)/((1-d*y*y)*(1-d*q*y*y))
H=s.zeros(N+1)
for j in range(N+1):
    Bc=B(j)*Xi(j)/Xi(j+1); Dc=D(j)*Xi(j+1)/Xi(j)
    H[j,j]=Bc*Xip(j+1)/Xip(j)+Dc*Xip(j-1)/Xip(j)
    if j<N: H[j,j+1]=-Bc
    else: assert Bc==0
    if j>0: H[j,j-1]=-Dc
    else: assert Dc==0
E=[q**(-j)+h*q**j-1-h for j in range(N+1)]
P=s.zeros(N+1)
for n in range(N+1):
    P[0,n]=1
    for j in range(N):
        P[j+1,n]=((E[n]-H[j,j])*P[j,n]-(H[j,j-1]*P[j-1,n] if j else 0))/H[j,j+1]
assert H*P==P*s.diag(*E)
Xdiag=s.diag(*[X.subs(u,eta(j,rho)) for j in range(N+1)])
R=P.inv()*Xdiag*P
assert all(R[m,n]==0 for m in range(N+1) for n in range(N+1) if abs(m-n)>L)
print('matrix band OK; outer nonzero',[(n,R[n+L,n]!=0) for n in range(N-L+1)])
# D_L(z): gap product with sign as in (4.35); Q(z)=-I(z).
Dgap=s.prod((q**i+q**(-i)-2)*((q**i+q**(-i)+2)*h-(z+1+h)**2) for i in range(1,L+1))
Qvalues=[s.factor(Dgap.subs(z,E[n])*R[n,n]) for n in range(N+1)]
Q=s.Poly(s.interpolate(list(zip(E,Qvalues)),z),z)
assert Q.degree()==5
print('energies',E)
print('Q coeffs',Q.all_coeffs());print('Qvalues',Qvalues)
print('Q deg',Q.degree(), 'lc',Q.LC())
# Full exact closure residual, not only diagonal interpolation.
for m in range(N+1):
    for n in range(N+1):
        gap=E[m]-E[n]
        G=s.prod(gap**2-(q**i+q**(-i)-2)*(E[n]+1+h)*gap+(q**i+q**(-i)-2)*((q**i+q**(-i)+2)*h-(E[n]+1+h)**2) for i in range(1,L+1))
        assert G*R[m,n]==(Q.eval(E[n]) if m==n else 0)
print('PASS: all 49 entries, degree five (unique among degree <=6)')
print('H diag',list(H.diagonal())); print('H upper',[H[j,j+1] for j in range(N)]);print('H lower',[H[j,j-1] for j in range(1,N+1)])
print('R diag',list(R.diagonal()))
