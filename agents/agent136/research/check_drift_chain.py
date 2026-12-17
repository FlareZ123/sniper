#!/usr/bin/env python3
"""Exact diagnostics of the drift-chain gap and ratio inequalities."""
from fractions import Fraction as F
from math import gcd
from argparse import ArgumentParser

def gaps(m,v,j):
    z=sorted((i*v)%m for i in range(j))
    assert len(set(z))==j
    return [z[i+1]-z[i] for i in range(j-1)]+[z[0]+m-z[-1]]

def gap_replay(limit):
    checks=0
    for m in range(3,limit+1):
        for v in range(1,m):
            if gcd(v,m)!=1: continue
            for b in range(2,min(6,m-1)+1):
                for A in (b*v//m,b*v//m+1):
                    d=abs(b*v-A*m)
                    if gcd(A,b)!=1 or not 0<d*b<m: continue
                    for j in range(b,m+1):
                        G=gaps(m,v,j)
                        T=max(0,m-(j-b)*d)
                        assert b*max(G)>=T,(m,v,A,b,j,G,T)
                        assert b*sum(g*g for g in G)<=b*d*m+b*b*d*d+T*T,(m,v,A,b,j,G,T)
                        checks+=1
    return checks

def d_table(m,p,n):
    A=sorted({i*p%m for i in range(n+1)})
    return [min((ell-x)%m for x in A) for ell in range(m)]

def exact_metric(q,m,p,z,h,phi):
    a=h/q; t=h-phi
    cuts=sorted({F(0),F(1),phi,2*phi-int(2*phi)})
    mu=F(0);D=F(0)
    for n in range(q):
        d0=d_table(m,p,n);d1=d_table(m,p,n+q)
        for lo,hi in zip(cuts,cuts[1:]):
            s=(lo+hi)/2
            C1=-((s-phi)//1); C2=-((s-2*phi)//1)
            I1=t+C1;I2=2*t+C2
            for ell in range(m):
                W=min(F(d0[ell]),I1+d1[(ell-z-C1)%m],I2)
                mu+=(hi-lo)*(n*a+W+(hi+lo)/2)
                D=max(D,n*a+W+hi)
    return mu/(q*m),D

def route_replay(limit):
    checks=0
    for q in range(2,limit+1):
        for m in range(q+2,2*q+2):
            for v in range(1,m):
                if gcd(v,m)!=1:continue
                p=pow(v,-1,m)
                for b in range(2,min(6,m-1)+1):
                    for A in (b*v//m,b*v//m+1):
                        d=abs(b*v-A*m)
                        if gcd(A,b)!=1 or not 0<d*b<m:continue
                        delta=F(d,m);rho=F(m,q);c=rho/(2*b)
                        for h in (F(b),F(m+b,2),F(m)-F(1,4)):
                            y=delta*h
                            J=1-y+y*y/3 if y<=1 else 1/(3*y)
                            E=rho/2*((b-1+F(1,b))/h+delta+b*delta**2)
                            MB=(1+1/h-F(1,q))/2+c*J+E
                            DB=1+1/h+2*c*max(0,1-y)-F(2,q)
                            for phi in (F(0),F(1,3),F(2,3)):
                                for z in (0,m//2):
                                    mu,D=exact_metric(q,m,p,z,h,phi)
                                    assert mu/h<=MB,(q,m,v,A,b,h,phi,z,mu/h,MB)
                                    assert D/h>=DB,(q,m,v,A,b,h,phi,z,D/h,DB)
                                    checks+=1
    return checks

def margins():
    h=F(256);q=F(128);rho=2+1/q;R=F(2,3)-1/(6*q*q)
    def E(r,b,y):return r/2*((b-1+F(1,b)+y)/h+b*y*y/h**2)
    for b in range(3,7):
        gap=R-F(1,2)-rho/(6*b)-F(5,6)/q-E(rho,b,F(8))
        assert gap>0
        print('b',b,'uniform margin',gap)
    for r,ys in [(F(9,5),(F(1),F(8))),(rho,(F(24,25),F(9,8),F(8)))]:
        for y in ys:
            W=(2*R-1)*(1-y)-y*y/3 if y<=1 else -1/(3*y)
            gap=R-F(1,2)+r/4*W-F(5,6)/q-E(r,2,y)
            assert gap>0
            print('b2 rho',r,'y',y,'margin',gap)

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--gap-limit',type=int,default=80);p.add_argument('--route-limit',type=int,default=6);a=p.parse_args()
    print('gap bound cases:',gap_replay(a.gap_limit))
    print('all-real-piecewise metric diagnostic cases:',route_replay(a.route_limit))
    margins()
    print('PASS drift-chain bounds')
