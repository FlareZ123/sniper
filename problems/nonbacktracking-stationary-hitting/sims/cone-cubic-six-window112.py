from fractions import Fraction as F
X,b,a,Y,g,v0=248,92,1219,3286,2820,465
p=23; M=p*p
u=X-4
t,w,v,h=F(1,X+Y),F(1,u+a+1),F(1,v0+b+1),F(X,X+Y)
eta=1/(h/w+(1-h)/v)
Gi,Go=1/(1-t-w),1/(1-t-v)
ci,co,c=1/(1-2*w),1/(1-2*v),1/(1-w-v)
go=Go+b*c+v0*co
D=(1-t-w)*(w+t-2*t*eta/(1+eta))
U=(1-2*t)*t/(1+eta)+(w-t)**2
W=(1-2*t)*t/(1+eta)+(v-t)**2
Ccross=(1-2*t)*t/(1+eta)+(w-t)*(v-t)
Q=(1-t-w)*(h+(1-h)*w/(1-t))
A=Q-X*U; delta=D-U
L=Gi+X*ci+a*c; Lam=L-3*ci
zeta=delta-A; s0=zeta-3*ci/L**2
ds=1/L-A; d=ds/s0
rho=c*c/(s0*L**2*go); r=co*v0/go
K=c*c/((Go+b*c+2*v0*co)*L**2)
q0=1-(1-F(2,X))*d-(1-F(2*b,X))*K*a/s0
beta=c*c/go

def valuation(q):
    n,den=F(q).as_integer_ratio()
    assert n != 0
    k=0
    while n%p==0: n//=p; k+=1
    while den%p==0: den//=p; k-=1
    return k

def res(q,m=M):
    q=F(q)
    return (q.numerator*pow(q.denominator,-1,m))%m
assert X*a==Y*b and u*v0==(a+1)*(b+1) and Y-1-v0==g
assert [valuation(q) for q in (go,co,c)]==[-2,0,-1]
assert all(valuation(q)==0 for q in (D,U,Q,W,Ccross,beta))
assert valuation(Lam)>=0 and valuation(ci)>=0
R=tuple(map(res,(beta,ci/beta,Lam/beta,a-Lam/beta)))
print('Canonical residues:',R)
assert R==(151,137,279,411)
assert (808-R[2])%M==0
alpha,gamma=F(21,25),F(3,10)
k1=2*alpha-alpha**2
k2=2*gamma-gamma**2-2*r*alpha*gamma
assert F(2*b,X)==F(23,31) and k1>0 and k2>0
assert F(39,31)**2-2*F(8,31)**2>0
def energy(q):
    P=q*F(39,31)**2+(2*a-2*q)*F(8,31)**2
    N=(Y-2*a+q)*F(23,31)**2
    return d*(2-F(4,X))+rho*(k1*P+k2*N)
assert energy(928)>2+F(1,1000)
C0=Lam*delta-ci*zeta-1
zmax=zeta-2*ci/L**2
ell=1-2*q0
ro=(Go+b*c)*Ccross-b*c*U
zcmax=(ro+3*c*zmax)/(Go+b*c)
A0=C0-ci*delta+Lam*ci/L**2-2*ci*zmax
assert all(q>0 for q in (Lam,c,zmax,Go+b*c,zcmax))
assert ro>3*c*zmax
assert (A0+Lam*ell*s0)/(c*zcmax)>144
assert q0>d>0 and rho>0
print('E(928)=',float(energy(928)), 'F contrast lower bound=',float((A0+Lam*ell*s0)/(c*zcmax)))
# Exact integer gates for six-window proof.
assert 3*a-(411+2*548)>Y-a
assert 4*a-Y>411+411+548
assert 4*a-Y-(548+548+392)==102
assert 4*a-Y-(411+411+392)==376
assert 6*a-6*411-4*392-2*137==3006
assert Y-376==2910
assert 10*a-2*Y-8*411-5*M+3*137==96
print('All exact scalar and six-window gates PASS; terminal gap 96.')
