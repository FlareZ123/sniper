#!/usr/bin/env python3
"""Effective all-offset exclusion for bounded common tails; exact arithmetic."""
from check_weighted_triples_agent71 import *
from math import lcm, ceil
import argparse, time

def interpolate(xs,ys):
    p=[Q(0)]
    for i,x in enumerate(xs):
        q=[Q(1)]
        for j,y in enumerate(xs):
            if i!=j:q=mul(q,[Q(-y,x-y),Q(1,x-y)])
        p=add(p,q,ys[i])
    return p

def shifted(p,E):
    q=[Q(0)]
    for k,c in enumerate(p):
        q=add(q,[c*comb(k,j)*E**(k-j) for j in range(k+1)])
    return q

def coefficients(p,e):
    a=e+4; K,w2,w3,J=constants(p); H=e+1+2*K
    rr=[normalized_R(p,a,j,4 if j<=2 else 3) for j in (1,2,e,e+3)]
    a1=Q(3,4)*H
    g1=-(rr[0][2]+rr[1][2])/2/a1
    g2=-(rr[0][3]+rr[1][3])/2/a1
    f1=(8*rr[2][1]+rr[3][1])/9
    f2=(8*rr[2][2]+rr[3][2])/9
    return g1,f1,g2+g1*f1-g1*g1-f2

def Qcoeff(p):
    K,w2,w3,J=constants(p)
    return [-Q(2,3)*K*K-Q(2,3)*K+Q(8,27)*w2-2,
            K+Q(3,4),-Q(1,4)]

def center(p,e):
    K,w2,w3,J=constants(p); H=e+1+2*K
    return (2**(e+1))*H/3+evalp(Qcoeff(p),e)+J/H

def majorant(p):
    d=len(p)-1
    B=evalp(p,Q(5,3))/evalp(p,Q(1,3))
    Kc=ceil(96*d*B); M=max(40*Kc,ceil(Q(16,21)*Kc*(d+10)))
    K,w2,w3,J=constants(p); q=K.denominator; k=J.denominator
    D=lcm(3*q,*(c.denominator for c in Qcoeff(p)))
    P=4*M*Kc+8*M*M*Kc*Kc*D*k*(q+2*K.numerator)+8192*M**3*Kc**3
    xs=list(range(2,16,2))
    pol=interpolate(xs,[(e+1+2*K)**2*(coefficients(p,e)[2]+Q(e**4,64)) for e in xs])
    assert len(pol)==7 and pol[-1]==-Q(1,64)
    for e in (16,20,30):assert evalp(pol,e)==(e+1+2*K)**2*(coefficients(p,e)[2]+Q(e**4,64))
    E=20
    while not (Q(E+3,10)*Q(5,3)**E>P*(E+d+8)**6 and all(c<0 for c in shifted(pol,E))):E+=2
    return E,Kc,M,P,D,pol

def roots_fast(p,e):
    P=collision_poly(p,e);s=[1 if x>0 else -1 for x in P if x]
    if P[0]<=0 or s[0]!=1 or s[-1]!=-1 or sum(x!=y for x,y in zip(s,s[1:]))!=1:
        return ('unresolved',e)
    # Exact signs only. Center is used merely to accelerate the bracket.
    z=max(0,int(center(p,e))-e-5)
    a=evalp(P,z)
    if a==0:return ('root',z+e+5)
    if a>0:
        lo=z;hi=z+1;step=1
        while evalp(P,hi)>0:lo=hi;step*=2;hi+=step
    else:
        hi=z;lo=max(0,z-1);step=1
        while evalp(P,lo)<0:hi=lo;step*=2;lo=max(0,lo-step)
    while hi-lo>1:
        mid=(lo+hi)//2
        if evalp(P,mid)>0:lo=mid
        else:hi=mid
    if evalp(P,hi)==0:return ('root',hi+e+5)
    assert evalp(P,lo)>0>evalp(P,hi)
    return ('bracket',lo+e+5)

def run(Cmax,finite=True,Cmin=0):
    total=0;bad=[];t0=time.time(); maxE=0
    for C in range(Cmin,Cmax+1):
        for rho in partitions(C):
            p=weight(rho);E,Kc,M,P,D,pol=majorant(p);maxE=max(maxE,E)
            if finite:
                for e in range(2,E,2):
                    ans=roots_fast(p,e); total+=1
                    if ans[0]!='bracket':bad.append((rho,e,ans))
            print('tail',rho,'E',E,'Kc',Kc,'D',D,'total',total,'bad',len(bad),'elapsed',round(time.time()-t0,1),flush=True)
    print('PASS' if not bad else 'FAIL', 'max E',maxE,'finite parameter pairs',total,'bad',bad[:50],flush=True)
    if finite:
        assert not bad
        if Cmin==0 and Cmax==9:assert total==3693
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--mass',type=int,default=9);a.add_argument('--min-mass',type=int,default=0);a.add_argument('--majorants-only',action='store_true');args=a.parse_args();run(args.mass,not args.majorants_only,args.min_mass)
