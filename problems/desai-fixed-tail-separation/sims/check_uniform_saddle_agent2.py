#!/usr/bin/env python3
"""Exact rational diagnostics for the uniform saddle expansion and grids.
The real uniform Laplace remainder is proved analytically, not by these tests.
"""
from fractions import Fraction as Q
from math import lcm
from random import Random

N=3
def add(a,b): return [x+y for x,y in zip(a,b)]
def mul(a,b): return [sum((a[i]*b[k-i] for i in range(k+1)),Q(0)) for k in range(N+1)]
def scale(a,s): return [s*x for x in a]
def inv(a):
    z=[1/a[0]]
    for k in range(1,N+1): z.append(-sum((a[i]*z[k-i] for i in range(1,k+1)),Q(0))/a[0])
    return z

def data(tail):
    K,ell2,J,A=Q(2),Q(-9),Q(12),1
    for l in tail:
        sig=(-1)**(l+1); t=2**l+sig
        k=Q(l*(2**(l-1)-sig),t)
        z=Q(sig,2**l)
        K+=k
        ell2+=Q(9*l*(l-1),4)*(Q(1,4)+z)/(1+z)-Q(9,4)*k*k
        J+=Q(3*l*l,4)*z*((3*l+1)*z-3*l+1)/(1+z)**3
        A=lcm(A,t)
    return K,ell2,J,A

def series(tail,e):
    C=sum(tail); D=C+e+4
    b=[1]
    for l in tail:
        bb=b+[0]*l; sig=(-1)**(l+1)
        for i,v in enumerate(b): bb[i+l]+=sig*v
        b=bb
    T=[[Q(1),Q(0),Q(0),Q(0)]]
    for i in range(1,C+e+4):
        T.append(mul(T[-1],mul([Q(1),Q(i),Q(0),Q(0)],inv([Q(2),Q(D-i+1),Q(0),Q(0)]))))
    V=[mul(t,[Q(1),Q(D-2*r),Q(0),Q(0)]) for r,t in enumerate(T)]
    def moment(j):
        v=[Q(0)]*4
        for s,c in enumerate(b):
            if c: v=add(v,scale(V[j+s],c))
        return v
    i0=inv(moment(0))
    return {j:scale(mul(moment(j),i0),2**j) for j in (1,2,e,e+3)}

def coeffs(tail,e):
    K,ell2,J,A=data(tail); H=e+1+2*K
    rr=series(tail,e)
    for j,r in rr.items():
        assert r[0]==1
        assert r[1]==Q(j,4)*(3*j+1-2*(e+4)-4*K)
    g=[-Q(2,3)/H*(rr[1][k]+rr[2][k]) for k in (1,2,3)]
    f=[(8*rr[e][k]+rr[e+3][k])/9 for k in (0,1,2)]
    assert g[0]==f[0]==1
    c=g[1]-f[1]; h2=g[2]-g[1]*f[1]+f[1]**2-f[2]
    D2=h2-c*c
    L0=Q(2**(e+1),3)*H
    QW=-Q(e*e,4)+(K+Q(3,4))*e-Q(2,3)*K+Q(8,27)*ell2-2
    B=L0+QW; Z=L0+c
    assert c==QW+J/H
    assert D2==g[2]+g[1]*f[1]-g[1]**2-f[2]
    assert all(v.denominator==1 for v in (A*K,4*A*A*ell2,A**3*J,54*A*A*B,54*A**3*H*Z))
    return K,H,J,A,B,Z,c,D2,h2

def exact_F(tail,e,L):
    C=sum(tail); D=C+e+4
    b=[1]
    for l in tail:
        bb=b+[0]*l; sig=(-1)**(l+1)
        for i,v in enumerate(b): bb[i+l]+=sig*v
        b=bb
    T=[Q(1)]
    for i in range(1,C+e+4): T.append(T[-1]*Q(L+i,2*L+D-i+1))
    def I(j): return sum((c*(L+D-2*(j+s))*T[j+s] for s,c in enumerate(b) if c),Q(0))
    I0=I(0); K,_,_,_=data(tail); H=e+1+2*K
    return (I0-I(1)-2*I(2))/(I(e)+I(e+3))*Q(3*L,2**(e+1))/H

def main():
    rng=Random(20261210)
    tests=0; max_scaled=Q(0)
    for i in range(180):
        e=2*rng.randint(1,25)
        tail=[rng.randint(2,14) for _ in range(rng.randrange(12))]
        K,H,J,A,B,Z,c,D2,h2=coeffs(tail,e)
        tests+=1
        if e>=10 and i<70:
            T=e+sum(l-1 for l in tail)+9; L=T*2**e
            F=exact_F(tail,e,L)
            err=abs(F-1-c/L-h2/L**2)*L**3/(e**3*T**3)
            max_scaled=max(max_scaled,err)
            assert err<10
    print('exact series/center/grid tests',tests,'max scaled second-order remainder',float(max_scaled))
    for l in range(3,100,2):
        k,ell,j,A=data([l]); k-=2; j-=12
        z=j/(2*k); m=2**(l-1)-1
        z_formula=Q(3*l*2**(l-3)*((3*l+1)-(3*l-1)*2**l),(2**l+1)**2*m)
        assert z==z_formula
        if l>=9: assert 54*A*A%z.denominator!=0
        if l>=15: assert m>3*l*(l-1)**2
    print('49 exact odd homogeneous denominator checks')
    for e in range(2,100,2):
        for n in (1,2,3,7,100,2**40+3):
            K=2*n; H=e+1+4*n
            B=Q(2**(e+1)*H,3)-Q(e*e,4)+(K+Q(3,4))*e-4*n+1
            assert (6*B).denominator==1
            if e%4==0: assert (3*B).denominator==1
    print('294 transposition-grid checks')

if __name__=='__main__': main()
