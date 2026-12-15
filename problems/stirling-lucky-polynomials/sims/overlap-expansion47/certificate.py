#!/usr/bin/env python3
"""Directed rational profile and primitive-return certificates, no numerical search."""
from fractions import Fraction as F
from bisect import bisect_right
from math import factorial
from pathlib import Path
import subprocess, argparse, tempfile, json
HERE=Path(__file__).resolve().parent
DEN=10**14; DP=10**12
PROFILES=[(F(29,20),F(9,200),F(439,1000),F(130,1000),F(3102,1000)),(F(7,5),F(1,40),F(425,1000),F(162,1000),F(369,100))]

def lower_exp(x,d=32):
    assert x>=0
    z=s=F(1)
    for i in range(1,d+1):z*=x/i;s+=z
    return s

def upper_exp(x,d=32):
    assert 0<=x<d+2
    return lower_exp(x,d)+x**(d+1)/factorial(d+1)/(1-x/F(d+2))

def ceilq(x,den=DEN):return -((-x.numerator*den)//x.denominator)

def profile_certificate(num,refine=64):
    LAM,T,B,BETA,S0=PROFILES[num];X,Y=json.loads((HERE/f'profile{num}.json').read_text())
    x=[F(v,10**10) for v in X];y=[F(v,10**6) for v in Y];a=x[-1]
    assert len(x)==len(y) and refine>=1 and x[0]==0 and a==F(3,10) and y[-1]==1
    assert all(p<q for p,q in zip(x,x[1:])) and all(p>=q>=1 for p,q in zip(y,y[1:]))
    G=[];R=[]
    for i in range(len(x)-1):
        for j in range(refine):
            v=F(j,refine);G.append(x[i]+v*(x[i+1]-x[i]));R.append(y[i]+v*(y[i+1]-y[i]))
    G.append(a);R.append(F(1));N=len(G)-1
    C1=[0];C2=[0];C3=[0]
    def raw2(p,q,rv,sv):return (q-p)*((rv*rv+rv*sv+sv*sv)/3-1)
    def raw3(p,rv,sv):return 2*p*(rv*rv-sv*sv)/(1-2*p)
    for i in range(N):
        p,q=G[i],G[i+1];rv,sv=R[i],R[i+1];j=raw2(p,q,rv,sv);assert j>=0
        C1.append(C1[-1]+ceilq(j/(1-q)**2));C2.append(C2[-1]+ceilq(j/(1-2*q)**2))
        C3.append(C3[-1]+int(DEN*raw3(p,rv,sv)))
    def bounds_interval(i,v,k):
        assert G[i]<=v<=a
        C=C1 if k==1 else C2;j=bisect_right(G,v)-1
        if j==N:return F(C[N]-C[i],DEN),F(0)
        q,p=G[j+1],G[j];rv,sv=R[j],R[j+1];w=rv+(sv-rv)*(v-p)/(q-p)
        return F(C[j]-C[i],DEN)+raw2(p,v,rv,w)/(1-k*v)**2, F(C[N]-C[j+1],DEN)+raw2(v,q,w,sv)/(1-k*q)**2
    def Dlower(i,v):
        if v<=G[i]:return F(0)
        j=bisect_right(G,v)-1
        if j==N:return F(C3[N]-C3[i],DEN)
        p,q=G[j],G[j+1];rv,sv=R[j],R[j+1];w=rv+(sv-rv)*(v-p)/(q-p)
        return F(C3[j]-C3[i],DEN)+raw3(p,rv,w)
    def J(i):
        u=G[i];cut=min(2*u/(1+2*u),a);left,_=bounds_interval(i,cut,2);_,right=bounds_interval(i,cut,1)
        return 1-u+(1-2*u)*left+right
    JJ=[J(i) for i in range(N)];P=[F(1)];A=[0];lp=lr=F(0)
    for i in range(N):
        p,q=G[i],G[i+1];d=q-p;rp,rq=R[i],R[i+1]
        dl=Dlower(i+1,min(2*p/(1+2*p),a));delta=F(int(DP*d*P[-1]*dl/JJ[i]),DP)
        pp=P[-1];pq=pp+delta;P.append(pq)
        lp=max(lp,delta/(d*pp))
        if q>F(1,4):lr=max(lr,(rp-rq)/(d*rq))
        A.append(A[-1]+ceilq(d*(2*rp*pp+rp*pq+rq*pp+2*rq*pq)/6))
    def a_cost(x):r=x/(1-x);return LAM*(r+r*r)/2
    def b_cost(x):r=x/(1-x);return LAM*(r+r*r/2)
    worst=F(0)
    for i in range(N):
        u,v=G[i],G[i+1]
        upper=T*upper_exp(a_cost(v))*F(A[i+1],DEN)/P[i]+JJ[i]/(R[i+1]*lower_exp(b_cost(u)))
        assert upper<B,(num,i,float(u),float(upper),float(B));worst=max(worst,upper)
    def tail(aa,bb,steps=1024):
        out=F(0)
        for i in range(steps):
            u=aa+(bb-aa)*F(i,steps);v=aa+(bb-aa)*F(i+1,steps)
            upper=T*upper_exp(a_cost(v))*(F(A[-1],DEN)/P[-1]+v-a)+(1-u)/lower_exp(b_cost(u));out=max(out,upper)
        return out
    tailmax=tail(a,F(5,9));assert tailmax<B,(num,float(tailmax),float(B));worst=max(worst,tailmax)
    b3=max(B,tail(F(5,9),F(4,7)));b2=max(b3,tail(F(4,7),F(3,5)));b1=F(2,3)*T*upper_exp(3*LAM)+F(1,3)/lower_exp(4*LAM)
    # Product of early-step and initial-potential factors <= exp(C0).
    C0=F(4);assert P[-1]*max(F(1),b1/B)*(b2/B)*(b3/B)<lower_exp(C0)
    # Finite coordinate error <= exp(K/Q), with K<=4.
    K=F(4);assert 2*lp<=K and lp+F(3,10)*lr<=K,(float(lp),float(lr))
    assert T<B and upper_exp(BETA)*2*B<1 and lower_exp(S0)>1/T and lower_exp(F(694,1000))>2
    print('profile',num,'cells',N+3072,'max upper',float(worst),'psi',float(P[-1]),'lp',float(lp),'lr',float(lr),'early factor',float(P[-1]*max(F(1),b1/B)*(b2/B)*(b3/B)),'PASS',flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--profile',type=int,choices=[0,1]);p.add_argument('--refine',type=int,default=64);args=p.parse_args()
 for i in range(2):
    if args.profile is None or i==args.profile:profile_certificate(i,args.refine)
