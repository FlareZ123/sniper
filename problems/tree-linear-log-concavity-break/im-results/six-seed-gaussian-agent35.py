#!/usr/bin/env python3
"""Exact integer/rational certificate for the six-vertex seed theorem.
No external libraries. The analytic error bounds are in six-seed-gaussian-agent35.md.
"""
from fractions import Fraction as F
from collections import Counter
from math import factorial
from time import perf_counter

D=128
P_BITS=512
Q=1<<P_BITS
N=8192
T=32
SIG=F(1,4)
X=F(17,20)

EDGES=((0,1),(1,2),(2,3),(1,4),(4,5))
Z=[Counter(),Counter()]
for s in range(64):
    if all(not ((s>>u)&1 and (s>>v)&1) for u,v in EDGES):
        Z[s&1][s.bit_count()]+=1
assert [tuple(z[k] for k in range(4)) for z in Z]==[(1,5,6,1),(0,1,4,4)]

def poly(z,x):
    return sum(c*x**k for k,c in z.items())
def mean(z,x):
    return sum(k*c*x**k for k,c in z.items())/poly(z,x)
def lam(p):
    return p/(1-p)**3
def fixed(p):
    x=lam(p)
    return (1-p)*poly(Z[1],x)-p*poly(Z[0],x)
def fixed_grid(i):
    # Multiply the fixed-point polynomial by Q^10(1-p)^9.
    b=Q-i
    z0=b**9+5*i*Q**2*b**6+6*i*i*Q**4*b**3+i**3*Q**6
    z1=i*Q**2*b**6+4*i*i*Q**4*b**3+4*i**3*Q**6
    return b*z1-i*z0

pl=F(7908572414238,10**13);pu=F(7908572414239,10**13)
assert fixed(pl)*fixed(pu)<0
lo=pl.numerator*Q//pl.denominator
hi=(pu.numerator*Q+pu.denominator-1)//pu.denominator
sign=fixed_grid(lo)>0
assert fixed_grid(lo)*fixed_grid(hi)<0
while hi-lo>1:
    m=(lo+hi)//2
    v=fixed_grid(m)
    if v==0:
        lo=m;hi=m;break
    if (v>0)==sign:lo=m
    else:hi=m
P=lo
p0=F(P,Q)
assert pl-F(1,Q)<=p0<=pu+F(1,Q)
pL,pU=p0,F(hi,Q)
assert pU-pL<=F(1,Q)
assert F(7908,10000)<pL<=pU<F(791,1000)
lL,lU=lam(pL),lam(pU)
m0L,m0U=mean(Z[0],lL),mean(Z[0],lU)
m1L,m1U=mean(Z[1],lL),mean(Z[1],lU)
dL,dU=m1L-m0U,m1U-m0L
assert 0<dL<=dU<F(1,3)
mu0U=(1-pL)*m0U+pU*m1U
limmuU=mu0U+pU/(1+pU)-pL*pL*dL/(1+pL)
assert 1-limmuU/F(11,3)>F(728,10000)
assert 86<lL<=lU<87
RP_U=lU*((1+lL)/(1+2*lL))**9
qP_U=RP_U/(1+RP_U)
assert (1-qP_U)/(10+F(1,1000))>F(84,1000)
print('p bracket:',float(pL),float(pU),'lambda',float(lL),'rank deficiency lower',float(1-limmuU/F(11,3)))
print('padding deficiency lower',float((1-qP_U)/(10+F(1,1000))))

qL,qU=pL/(1+pL),pU/(1+pU)
aL,aU=2*pL,2*pU
ratio=2/aL**2
assert ratio<F(4,5)
tailcoef=6*pU*(1-pL)*(1-qL)/(aL*aL-2)
var_upper=3*(1-qL)*pU*(1-pL)+9*qU*(1-qL)*pU*pU+tailcoef
assert tailcoef<3 and var_upper<3
assert 3*F(4,5)**D/SIG**4 < F(1,10000)**2
assert F(1,2**32)/(SIG**2*T)<F(1,10**9)
assert var_upper+X*X+SIG*SIG<4
quaderr=F(4*T**3,24*N*N)
assert quaderr<F(1,10000)
assert factorial(129)>3*Q
assert F(1<<30,Q)*4**D*T<F(1,1<<100)
assert F(1<<(D+20),Q)*T<F(1,1<<100)
ERR=F(1,4000)
assert F(1,10000)+F(1,10**9)+quaderr+F(1,1<<99)<ERR

def mul(z,w):
    a,b=z;c,d=w
    return ((a*c-b*d)//Q,(a*d+b*c)//Q)
def cube(z):
    return mul(mul(z,z),z)
def mix(z,w,t):
    return (((Q-t)*z[0]+t*w[0])//Q,((Q-t)*z[1]+t*w[1])//Q)

def cis(theta):
    # Reduce by 64, Taylor, then square 6x.
    a=theta//64
    re,im=Q,0
    sr,si=Q,0
    for k in range(1,129):
        re,im=(-im*a//(Q*k),re*a//(Q*k))
        sr+=re;si+=im
    z=(sr,si)
    for _ in range(6):z=mul(z,z)
    return z

def expneg(theta):
    a=-theta//64
    term=Q;s=Q
    for k in range(1,129):
        term=term*a//(Q*k)
        s+=term
    for _ in range(6):s=s*s//Q
    return s

q0=p0/(1+p0)
QQ=q0.numerator*Q//q0.denominator
fac=(-2*p0)**(-D)
B0=(-q0*fac*Q).__floor__()
B1=((1-q0)*fac*Q).__floor__()
S=[0,0,0]
start=perf_counter()
for j in range(N):
    num=(2*j+1)*T;den=2*N
    f0=cis(B0*num//den)
    f1=cis(B1*num//den)
    for _ in range(D):
        g=mix(f0,f1,P)
        f0,f1=mul(g,g),mul(f0,f0)
    g=mix(f0,f1,P)
    phi=mix(cube(g),cube(f0),QQ)
    w=expneg(Q*num*num//(32*den*den))
    phase=cis(Q*num*17//(den*20))
    a=mul(phi,phase)[0]
    b=phi[0]
    c=mul(phi,(phase[0],-phase[1]))[0]
    for k,v in enumerate((a,b,c)):
        S[k]+=w*v//Q
    if j in (N//4-1,N//2-1,3*N//4-1):
        print('midpoints',j+1,'seconds',round(perf_counter()-start,1),flush=True)
J=[F(v*T,N*Q) for v in S]
print('integral midpoint sums:',[float(x) for x in J])
L,M,R=J[0]-ERR,J[1]+ERR,J[2]-ERR
assert L>F(606,1000) and R>F(609,1000) and M<F(601,1000)
assert L*R>M*M
print('certified L,R lower and M upper:',float(L),float(R),float(M))
print('strict product margin',float(L*R-M*M),'seconds',round(perf_counter()-start,1))
print('PASS')
