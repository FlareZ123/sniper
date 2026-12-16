"""Exact scalar certificates for the sharp continuous-E MLR threshold.

Uses standard-library rational/integer polynomial arithmetic, shared with
parametric46.py and discrete_e46.py. No sampling enters the proof.
"""
from fractions import Fraction as F
from random import Random
from discrete_e46 import Poly
from parametric46 import poly

A=F(5,12)
# Each row: 1000*rho_lower, 1000*rho_upper, 1000*L_lower, 1000*L_upper.
TABLE=[(0,0,0,0),(500,1715,1000,1715),(577,1264,377,1264),
       (788,1214,775,1396),(860,1097,734,1178),(931,1062,882,1164),
       (959,1030,904,1077),(979,1018,955,1057)]


def interval_step(j,previous):
    rlo,rhi,llo,lhi=map(lambda z:F(z,1000),previous)
    G=lambda r,L:(1+A*r*(1-L))/(1-A+A*r)
    low_r=(1-F(1,2)**j)/max(1,1-A+A*rhi)
    high_r=1/min(1,1-A+A*rlo)
    low_L=min(1,G(rhi,lhi));high_L=max(1,G(rlo,llo))
    if j>=2:
        low_L=max(low_L,(1-A*A/(1-A)**2)/(1-A+A/(1-A)))
    return low_r,high_r,low_L,high_L


def intervals():
    for j in range(1,len(TABLE)+1):
        previous=TABLE[min(j-1,7)]; target=TABLE[min(j,7)]
        l,r,v,w=interval_step(j,previous)
        x,y,z,t=map(lambda k:F(k,1000),target)
        assert x<=l<=r<=y and z<=v<=w<=t,(j,previous,target,l,r,v,w)
    # j=8 checks the invariant row; the lower rho bound only improves with j.
    assert F(4,3)*(F(1,2)/(1-A))**2<=1
    assert F(4,3)*(2*A)**2<=1
    U1=(2*A)**2;U2=U1*(A*F(1,2)/(1-F(1,4)))**2
    U3=U2*(A*F(1,4)/(1-F(1,8)))**2
    assert (U1,U2,U3)==(F(25,36),F(625,11664),F(15625,20575296))
    assert (A*F(1,8)/(1-F(1,16)))**2==F(1,324)
    tail=U1*F(1077,1000)+U2*3*F(1178,1000)+F(12,7)*5*U3/(1-F(7,1620))
    assert tail==F(40604425697,43021419840)<F(955,1000)
    print('PASS 7 exact interval steps, invariant row, exact tail budget')


def dE(p):
    return Poly({(i,j-1):j*c for (i,j),c in p.d.items() if j})


def fscalar(q,E,n):
    f,h=Poly(1),Poly(0)
    for t in range(1,n+1):
        f,h=(E-1)*q**(t-1)*f+(E*q**(t-2)*(q**(t-1)-1)*h if t>1 else 0),f
    return f


def symbolic():
    u=Poly({(1,0):1});v=Poly({(0,1):1});q=u+2;E=v+F(12,5)
    expected={3:(25,F(68431,625)),4:(70,F(33263538,15625)),
              5:(153,F(2045520979656,390625)),6:(286,F(63286181086049728,9765625))}
    for t in range(1,7):
        F0=fscalar(q,E,t-1);m=poly(q,E,t)[t]
        K=F0*dE(m)-dE(F0)*m
        if t==1:assert K==1
        elif t==2:assert K==q*(E**2-2*E-1)
        else:
            assert all(c>0 for c in K.d.values())
            assert (len(K.d),K.d[(0,0)])==expected[t]
    print('PASS 6 finite polynomial identities/sign certificates, 534 positive coefficients')


def derivative_poly(q,E,D):
    p,h=[1],[];v,w=[0],[]
    for d in range(1,D+1):
        x=q**(d-1);a=(E-1)*x
        b=(x-1)*(1+E*q**(d-2)) if d>1 else 0
        db=(x-1)*q**(d-2) if d>1 else 0
        r=[0]*(2*d+1);dr=[0]*(2*d+1)
        for i,t in enumerate(p):
            r[i]+=t;r[i+1]+=a*t;r[i+2]+=t
            dr[i]+=v[i];dr[i+1]+=a*v[i]+x*t;dr[i+2]+=v[i]
        for i,t in enumerate(h):
            r[i+2]+=b*t;dr[i+2]+=b*w[i]+db*t
        p,h=r,p;v,w=dr,v
    return p[D:],v[D:]


def diagnostics():
    # Rational E just above the exact algebraic threshold, and farther away.
    count=0
    for q in [F(2),F(201,100),F(9,4),F(5,2),F(299,100),F(3),F(10),F(100),F(1000)]:
        for E in [F(2414214,1000000),F(2415,1000),F(5,2),F(3),F(5),F(20)]:
            assert (E-1)**2>2
            for D in range(1,25):
                p,v=derivative_poly(q,E,D)
                for k in range(D):
                    assert v[k]*p[k+1]-p[k]*v[k+1]>0
                    count+=1
    print('PASS',count,'strict rational derivative diagnostics')


if __name__=='__main__':
    intervals();symbolic();diagnostics()
