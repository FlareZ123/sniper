"""Exact arithmetic supporting the scalar prefactor and boundary cutoff theorem.

The determinant recurrence is checked on rational discrete kernels. The
continuous Fredholm/Volterra identity and differentiability argument are
analytic, not consequences of finite tests.
"""
from fractions import Fraction as Q
from math import factorial
from random import Random
from itertools import product

p0,p1,q0,q1=Q(618,1000),Q(6181,10000),Q(3819,10000),Q(382,1000)
a0,a1,lam=Q(480,1000),Q(482,1000),Q(410,1000)
def eup(x,n=8):
    assert 0<=x<n+2
    return sum(x**j/Q(factorial(j)) for j in range(n+1))+x**(n+1)/Q(factorial(n+1))/(1-x/(n+2))
def elo(x,n=3):
    return sum(x**j/Q(factorial(j)) for j in range(n+1))
u,v=Q(468,1000),Q(688,1000)
assert elo(a0-lam*(Q(1,2)+Q(710,1000)/2))>(1-u)/u
assert eup(a1+lam*(Q(1,2)+u/2))<v/(1-v)
A0=(1+v)/2
U=q1+lam/4*(Q(1,8)+3*v/8)
P=q1*A0+lam*A0*A0/8
zm,zn=Q(1160,1000),Q(1118,1000)
assert eup(lam*P)<zm
assert 1+p1*(eup(lam*U)-1)<zn
W=1-u+u*zm*(1-v+v*zn)
xx=W*W-(1-u)**2
xv=W*W-2*(1-u)*(1-v)*(1-u+u*zm)+((1-u)*(1-v))**2
rho=Q(985,1000)
assert W<Q(112,100) and xx<rho*rho and xv<rho*rho
print("DIRECT BOUNDARY ENVELOPE PASS",W,xx,xv)
# Uniform strict lower bound for each L_epsilon, using just missing offset 1.
l0=Q(382,1000)
assert 4*l0*l0*Q(522179,800000)<Q(618799,10**6)**2
x=l0*q0*(1+p0)/2
y=l0*q0
Llo=1+q0*((1+x)*(1+p0*p0*y)-1)
assert Llo>Q(1068,1000)
print("PREFACTOR RATIO > 1.068 PASS",float(Llo))
# Verify each exact weighted pair expectation by independent enumeration of
# the four bits, including the double prohibition in the cross case.
def w(x,y): return zm**(1-x)*zn**((1-x)*(1-y))
def prob(x,y): return (1-u if x else u)*(1-v if y else v)
S=XX=XV=Q(0)
for x,y,x2,y2 in product((0,1),repeat=4):
    a=prob(x,y)*prob(x2,y2)*w(x,y)*w(x2,y2)
    S+=a
    if not (x and x2): XX+=a
    if not (x and y2) and not (x2 and y): XV+=a
assert S==W*W and XX==xx and XV==xv
print("PAIR FACTORS EXACT PASS")
# Exact discrete Fredholm/Volterra recurrence.
def det(M):
    M=[list(row) for row in M];n=len(M);d=Q(1)
    for i in range(n):
        k=next((k for k in range(i,n) if M[k][i]),None)
        if k is None:return Q(0)
        if k!=i:M[i],M[k]=M[k],M[i];d=-d
        a=M[i][i];d*=a
        for k in range(i+1,n):
            c=M[k][i]/a
            for j in range(i+1,n):M[k][j]-=c*M[i][j]
            M[k][i]=0
    return d
rng=Random(1085650)
count=0
for n in range(1,13):
    for _ in range(16):
        s=[];r=[];t=Q(0)
        for i in range(n):
            t+=Q(rng.randrange(1,20),37);s.append(t)
            r.append(Q(rng.randrange(1,20),100*n))
        lam=Q(rng.randrange(1,20),30)
        A=[[Q(i==j)-lam*lam*min(s[i],s[j])*r[j] for j in range(n)] for i in range(n)]
        f=[]
        for i in range(n):
            f.append(s[i]-lam*lam*sum((s[i]-s[j])*r[j]*f[j] for j in range(i)))
        d=1-lam*lam*sum(a*b for a,b in zip(r,f))
        assert det(A)==d
        count+=1
print("FREDHOLM/VOLTERRA DISCRETE PASS",count)
