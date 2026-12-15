#!/usr/bin/env python3
"""Exact rational certificate for two-step cumulative expansion, finite profile and tilted primitive groups.
Only Python standard library and C++17 are needed. Numerical search is not used.
"""
from fractions import Fraction as F
from bisect import bisect_right
from math import factorial
from pathlib import Path
import subprocess, argparse, tempfile, json

HERE=Path(__file__).resolve().parent
LAM=F(8,5); T=F(1,24); B=F(4313,10000)
BETA=F(739,5000); S0=F(3179,1000)
DEN=10**14
X,Y=json.loads((HERE/'pair_profile.json').read_text())

def lower_exp(x,d=24):
    assert x>=0
    z=s=F(1)
    for i in range(1,d+1):
        z*=x/i;s+=z
    return s

def upper_exp(x,d=24):
    assert 0<=x<d+2
    return lower_exp(x,d)+x**(d+1)/factorial(d+1)/(1-x/F(d+2))

def ceilq(x):return (x.numerator*DEN+x.denominator-1)//x.denominator

def profile_certificate(refine=64):
    x=[F(v,10**10) for v in X];y=[F(v,10**6) for v in Y];a=x[-1]
    assert len(x)==len(y) and refine>=1
    assert x[0]==0 and a==F(3,10) and y[-1]==1 and all(p<q for p,q in zip(x,x[1:])) and all(p>=q>=1 for p,q in zip(y,y[1:]))
    G=[];R=[]
    for i in range(len(x)-1):
        for j in range(refine):
            v=F(j,refine);G.append(x[i]+v*(x[i+1]-x[i]));R.append(y[i]+v*(y[i+1]-y[i]))
    G.append(a);R.append(F(1));N=len(G)-1
    A=[0];C1=[0];C2=[0]
    def raw2(p,q,rv,sv):return (q-p)*((rv*rv+rv*sv+sv*sv)/3-1)
    for i in range(N):
        p,q=G[i],G[i+1];rv,sv=R[i],R[i+1];j=raw2(p,q,rv,sv);assert j>=0
        A.append(A[-1]+ceilq((q-p)*(rv+sv)/2))
        C1.append(C1[-1]+ceilq(j/(1-q)**2));C2.append(C2[-1]+ceilq(j/(1-2*q)**2))
    def bounds_interval(i,v,k):
        assert G[i]<=v<=a
        C=C1 if k==1 else C2;j=bisect_right(G,v)-1
        if j==N:return F(C[N]-C[i],DEN),F(0)
        q,p=G[j+1],G[j];rv,sv=R[j],R[j+1];w=rv+(sv-rv)*(v-p)/(q-p)
        return F(C[j]-C[i],DEN)+raw2(p,v,rv,w)/(1-k*v)**2, F(C[N]-C[j+1],DEN)+raw2(v,q,w,sv)/(1-k*q)**2
    def J(i):
        u=G[i];cut=min(2*u/(1+2*u),a);left,_=bounds_interval(i,cut,2);_,right=bounds_interval(i,cut,1)
        return 1-u+(1-2*u)*left+right
    def a_cost(x):r=x/(1-x);return LAM*(r+r*r)/4
    def b_cost(x):r=x/(1-x);return LAM*(r+r*r/4)
    worst=F(0)
    for i in range(N):
        u,v=G[i],G[i+1]
        upper=T*upper_exp(a_cost(v))*F(A[i+1],DEN)+J(i)/(R[i+1]*lower_exp(b_cost(u)))
        assert upper<B,(i,float(u),float(upper),float(B));worst=max(worst,upper)
    for i in range(1024):
        u=a+(F(3,5)-a)*F(i,1024);v=a+(F(3,5)-a)*F(i+1,1024)
        upper=T*upper_exp(a_cost(v))*(F(A[-1],DEN)+v-a)+(1-u)/lower_exp(b_cost(u))
        assert upper<B,(i,float(u),float(upper));worst=max(worst,upper)
    assert F(2,3)*T*upper_exp(F(12,5))+F(1,3)/lower_exp(F(24,5))<B
    assert T<B and upper_exp(BETA)*2*B<1 and lower_exp(S0)>24 and lower_exp(F(694,1000))>2
    print('profile cells',N+1024,'max upper',float(worst),'PASS',flush=True)

# M,U,R,G,L_num,L_den,z,q,alpha,loss,J,N_warm,N_plain
GROUPS = [
 (2000,64,12,1024,13,1,'0.9005025','0.0427969','4.508',4,2,8192,200000),
 (50000,200,20,2048,25,2,'0.8906927','0.0450925','4.543',5,2,50000,20000000),
 (300,24,8,1024,21,1,'0.9418393','0.0234493','5.006',3,3,8192,16384),
 (2000,64,12,1024,20,1,'0.9384041','0.0221927','5.074',4,3,16384,262144),
]
D=2**32

def weights(M,U,R,G,Lnum,Lden,z,q):
    z,q=F(z),F(q);Z=int(D*z);total=Z
    lines=[f'{G} {U} {R} {Lnum} {Lden} {Z}'];zp=fac=F(1);qp=[q**r for r in range(R+1)];fact=1
    assert M>=U>=1 and R>=1 and 0<z<1 and 0<q<1
    for u in range(1,U+1):
        zp*=z*z;fac*=F(M-u+1,M+2*u-2);fact*=u
        p=[0]*(R+1);p[1]=1
        for j in range(1,u):
            for r in range(min(R,j+1),0,-1):p[r]=j*p[r]+(2*u-2*j-1)*p[r-1]
        w=[int(D*zp*qp[r]*(max(fac*F(p[r],fact),F(1,u)-F(1,2*M)) if r==1 else fac*F(p[r],fact))) for r in range(1,R+1)]
        total+=sum(w);lines.append(' '.join(map(str,w)))
    assert total<=D
    return '\n'.join(lines)+'\n'

def group_certificate(exe,spec):
    M,U,R,G,ln,ld,z,q,alpha,loss,J,Nwarm,Nplain=spec;L=F(ln,ld);z,q,alpha,loss=F(z),F(q),F(alpha),F(loss)
    data=weights(M,U,R,G,ln,ld,z,q)
    out=subprocess.run([str(exe)],input=data,text=True,check=True,capture_output=True).stdout.split();v=list(map(int,out));assert len(v)==G+1 and all(0<a<D for a in v)
    E=F(ceilq(upper_exp(alpha)),DEN);EL=F(int(DEN*lower_exp(loss)),DEN)
    num=den=1;prev=0;qe=q*E
    for r,a in enumerate(v):
        ell=r*ln//ld
        if r:
            num*=z.numerator**(ell-prev)*qe.numerator;den*=z.denominator**(ell-prev)*qe.denominator
        prev=ell
        if r==G:assert a*den>D*num,(spec,r)
        else:assert a*den*EL.numerator>D*num*EL.denominator,(spec,r)
    delta=BETA-(J*LAM+S0-alpha)/L;assert delta>0 and M>=2*L and J*LAM+S0-alpha>0
    d=-(-(F(M)-2*L)//L);assert d>=0
    for N,drop in [(Nwarm,0),(Nplain,d)]:
        assert N>0 and Nplain>=M
        C=alpha*(2+drop)+loss+3*LAM-S0;H=(1+LAM)/2
        assert C>=H
        power=(N-1).bit_length()
        assert delta*N>C+H*power*F(694,1000),(spec,drop,delta,C)
    print('tilted groups',M,str(L),'G',G,'alpha',alpha,'loss',loss,'delta',delta,'d',d,'all',G+1,'masses and both scalar thresholds PASS',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--refine',type=int,default=64);p.add_argument('--group',type=int,choices=range(len(GROUPS)));p.add_argument('--groups-only',action='store_true');p.add_argument('--profile-only',action='store_true');a=p.parse_args()
    if not a.groups_only:profile_certificate(a.refine)
    if not a.profile_only:
        with tempfile.TemporaryDirectory() as td:
            exe=Path(td)/'tilted_dp';subprocess.run(['g++','-O3','-std=c++17','-march=native',str(HERE/'tilted_dp.cpp'),'-o',str(exe)],check=True)
            for i,spec in enumerate(GROUPS):
                if a.group is None or i==a.group:group_certificate(exe,spec)
