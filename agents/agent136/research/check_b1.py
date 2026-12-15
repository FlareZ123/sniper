#!/usr/bin/env python3
"""Exact diagnostics for the one-chain high-cost theorem."""
from fractions import Fraction as F
from math import gcd,lcm
from argparse import ArgumentParser
from check_drift_chain import gaps,exact_metric

def pp(t):return max(0,t)
def ceil(t):return -((-t)//1)
def envelope(q,m,k,h):
    rho=F(m,q);a=h/q;x=k*a;y=x/rho;J=1-y+y*y/3 if y<=1 else 1/(3*y)
    K=y*y/2 if y<=1 else y-F(1,2)
    return h*(F(1,2)+rho*J/2)+F(1,2)-a+rho/2*(F(1,2)+K)+x/h

def diameter_bounds(q,m,k,h):
    rho=F(m,q);a=h/q;x=k*a;y=x/rho;alpha=rho-1
    jstar=ceil(F(m-q,k))
    bounds=[h+F(1,2)-a+min(jstar,h)]
    if jstar<=h-1: bounds.append(h+1-a+jstar)
    if x<=1 and h>=2:
        bounds.append(min(h*(1+rho-x)-1+3*x-2*a,2*h-1-a))
        if rho-x>1:bounds.append(2*h+1-x-a)
    if x>=1 and y<=1 and jstar+1<=h-1 and m-k*jstar>=2:
        bounds.append(h*(1+alpha/x)+3-x-2*a)
    if h>=256 and 1<=y<=F(9,8) and k>=2:
        bounds.append(h+1+x-2*a)
    return bounds

def gap_replay(limit):
    cnt=0
    for m in range(2,limit+1):
        for k in range(1,m//2+1):
            if gcd(m,k)!=1:continue
            for j in range(1,m+1):
                G=gaps(m,k,j)
                assert sum(g*g for g in G)<=min((j-1)*k*k,m*k)+pp(m-(j-1)*k)**2
                assert max(G)>=pp(m-(j-1)*k)
                cnt+=1
    return cnt

def check_metric(q,m,k,h,phi,z,p,mu,D):
    U=envelope(q,m,k,h)
    DB=max(diameter_bounds(q,m,k,h))
    assert mu<=U and D>=DB,(q,m,k,h,phi,z,p,mu,U,D,DB)
    rho=F(m,q);x=k*h/q;eps=F(k,q);d=D/h
    if x<=1 and rho-x>1:
        joint=F(1,2)+1-(1+x)/(2*rho)+(rho-1)/(2*rho)*(pp(d-2)+x/2)+4*eps+3/(2*h)
        assert mu/h<=joint,(q,m,k,h,phi,z,p,mu/h,joint)

def route_replay(limit):
    cnt=0
    for q in range(2,limit+1):
        for m in range(q+2,2*q+2):
            for k in range(1,m//2+1):
                if gcd(k,m)!=1:continue
                for v in (k,m-k):
                    p=pow(v,-1,m)
                    for h in (F(1,2),F(q,k),F(m-1),F(m,3)):
                        if h>=m:continue
                        for phi in (F(0),F(1,3),F(2,3)):
                            if phi>h:continue
                            for z in (0,m//2):
                                mu,D=exact_metric(q,m,p,z,h,phi)
                                check_metric(q,m,k,h,phi,z,p,mu,D);cnt+=1
    return cnt

def exact_integer_metric(q,m,p,z,h,phi):
    # all phase endpoints and cycle costs have a common denominator L
    L=lcm(h.denominator,phi.denominator);H=int(h*L);P=int(phi*L);T=H-P
    A=list(range(m));tables=[]
    for N in range(m):
        shift=N*p%m
        A=[min(a,(ell-shift)%m) for ell,a in enumerate(A)]
        tables.append(A)
    cuts=sorted({0,L,P,(2*P)%L});mass=0;D=0
    for lo,hi in zip(cuts,cuts[1:]):
        mid=lo+hi
        C1=-((mid-2*P)//(2*L));C2=-((mid-4*P)//(2*L));I1=T+C1*L;I2=2*T+C2*L
        sh=(z+C1)%m
        for n in range(q):
            d0=tables[n];d1=tables[min(n+q,m-1)];off=n*H
            for ell in range(m):
                w=min(L*d0[ell],I1+L*d1[(ell-sh)%m],I2)
                mass+=(hi-lo)*(2*off+2*q*w+q*(lo+hi))
                D=max(D,off+q*(w+hi))
    return F(mass,2*q*q*m*L*L),F(D,q*L)

def high_replay():
    # Cover all four scalar regions and both inverse-step signs.
    raw=[(300,303,1,F(300)),(300,303,1,F(301)),(302,605,1,F(256)),
         (601,605,2,F(300)),(601,605,2,F(303)),(129,257,1,F(256)),
         (170,341,3,F(260)),(300,599,2,F(256)),(400,801,1,F(256))]
    cnt=0
    for q,m,k,h in raw:
        if gcd(m,k)!=1 or not 256<=h<m or not F(k,m)<8/h:continue
        for v in (k,m-k):
            p=pow(v,-1,m);phi=F(1,3);z=m//3
            mu,D=exact_integer_metric(q,m,p,z,h,phi)
            check_metric(q,m,k,h,phi,z,p,mu,D)
            assert mu<(F(2,3)-F(1,6*q*q))*D
            cnt+=1
    return cnt

def constants():
    r=F(257,128);u=F(69,64)
    vals=[F(1,6)-F(1,256),F(1,6)-F(1,1024)-F(1,256),F(256,6)-F(10,3),
          -F(1,6)+1/(2*r)-(F(4)+F(4,3)+F(3,2))/256-F(4,6*128**2),
          256*(1-1/F(9,8))/6-F(9,16)-F(9,8*256),
          256*(1-1/(8*r))/6-4*r-8*r/256,
          F(46,54)+F(1,6)-F(9,16)-F(9,8*256),
          F(7,96)-F(9,8*256)-F(1,384),
          F(19,10)*20/(6*r*r)-F(1,6)-r/2-r/256,
          256*(F(4,3)-r/2-(r-1)**2/6)-F(10,3),
          F(3,2)-F(4,3)*u-u/256,
          2*(F(19,10)/(6*u*u)-F(3,2*256))-u/256]
    for i,z in enumerate(vals):
        assert z>F(1,120);print('case',i,'margin',z)

if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--gap-limit',type=int,default=80);ap.add_argument('--route-limit',type=int,default=5);a=ap.parse_args()
    print('one-chain gap checks',gap_replay(a.gap_limit));constants()
    print('small literal metric checks',route_replay(a.route_limit))
    print('high-cost literal metric checks',high_replay())
    print('PASS one-chain high-cost bounds')
