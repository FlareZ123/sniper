#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb, factorial
from bisect import bisect_right
from pathlib import Path
import sys
from profile126_data import X,Y

def lower_exp(x,d=36):
    z=F(1);s=z
    for i in range(1,d+1):
        z*=x/i;s+=z
    return s

def upper_exp(x,d=36):
    assert 0<=x<d+2
    return lower_exp(x,d)+x**(d+1)/factorial(d+1)/(1-x/F(d+2))

def profile(refine=128):
    Xf=[F(x,10**10) for x in X];Yf=[F(y,10**6) for y in Y];a=F(11,40)
    t=F(1,27);lam=F(41,20);b=F(1007,2500)
    assert len(Xf)==len(Yf) and Xf[0]==0 and Xf[-1]==a and Yf[-1]==1 and all(x<y for x,y in zip(Xf,Xf[1:])) and all(x>=y>=1 for x,y in zip(Yf,Yf[1:]))
    G=[];R=[]
    for i in range(len(Xf)-1):
        for j in range(refine):
            v=F(j,refine);G.append(Xf[i]+v*(Xf[i+1]-Xf[i]));R.append(Yf[i]+v*(Yf[i+1]-Yf[i]))
    G.append(a);R.append(F(1));N=len(G)-1
    DEN=10**14
    def ceilq(x):return (x.numerator*DEN+x.denominator-1)//x.denominator
    def raw2(p,q,rv,sv):return (q-p)*((rv*rv+rv*sv+sv*sv)/3-1)
    A=[0];C1=[0];C2=[0]
    for i in range(N):
        p,q=G[i],G[i+1];rv,sv=R[i],R[i+1];j=raw2(p,q,rv,sv);assert j>=0
        A.append(A[-1]+ceilq((q-p)*(rv+sv)/2));C1.append(C1[-1]+ceilq(j/(1-q)**2));C2.append(C2[-1]+ceilq(j/(1-2*q)**2))
    def bounds_interval(i,v,k):
        assert G[i]<=v<=a
        C=C1 if k==1 else C2;j=bisect_right(G,v)-1
        if j==N:return F(C[N]-C[i],DEN),F(0)
        q,p,rv,sv=G[j+1],G[j],R[j],R[j+1];w=rv+(sv-rv)*(v-p)/(q-p)
        return F(C[j]-C[i],DEN)+raw2(p,v,rv,w)/(1-k*v)**2,F(C[N]-C[j+1],DEN)+raw2(v,q,w,sv)/(1-k*q)**2
    def J(i):
        u=G[i];cut=min(2*u/(1+2*u),a);left,_=bounds_interval(i,cut,2);_,right=bounds_interval(i,cut,1)
        return 1-u+(1-2*u)*left+right
    worst=F(0)
    for i in range(N):
        u,v=G[i],G[i+1];upper=t*F(A[i+1],DEN)+J(i)/(R[i+1]*lower_exp(lam*u/(1-u),24));worst=max(worst,upper)
        if upper>=b:print('FAIL',i,float(u),float(upper),float(b));raise AssertionError()
    for i in range(512):
        u=a+(F(2,3)-a)*F(i,512);v=a+(F(2,3)-a)*F(i+1,512)
        upper=t*(F(A[-1],DEN)+v-a)+(1-u)/lower_exp(lam*u/(1-u),24);worst=max(worst,upper)
        assert upper<b,('tail',i,float(upper))
    assert t<b
    print('profile cells',N+512,'maximum',float(worst),'PASS',flush=True)
    return b,t,lam

def masses(rows,M,L0,alpha):
    rmax=64;smax=int(L0*rmax);D=10**12
    weights=[]
    for l,row in enumerate(rows,1):
        assert len(row)==l and all(x>0 for x in row) and sum(row)==factorial(l)*comb(2*l-2,l-1)//l and row[0]==factorial(l-1)
        f=F(1)
        for j in range(l):f*=F(M-1-j,M+2*j+1)
        for k,c in enumerate(row,1):
            w=f*c/factorial(l);z=w.numerator*D//w.denominator
            if z:weights.append((2*l,k,z*D**(k-1)))
    B=[[0]*(rmax+1) for _ in range(smax+1)];B[0][0]=1
    for s in range(1,smax+1):
        v=B[s-1].copy()
        for ell,k,z in weights:
            if ell>s:continue
            p=B[s-ell]
            for r in range(k,min(rmax,s//2)+1):
                v[r]+=z*p[r-k]
        B[s]=v
    loss=F(2);u=upper_exp(alpha);l=lower_exp(loss)
    for r in range(rmax+1):
        val=F(B[int(L0*r)][r],D**r)
        assert val*l>u**r,(r, 'loss')
        if r==rmax:assert val>u**r,'full group'
    print('mass checks',rmax+1,'PASS',flush=True)
    return M,L0,alpha,loss

def scalar(b,t,lam,M,L0,alpha,loss,L,N):
    beta=F(27,125);s0=F(412,125)
    assert 2*b*upper_exp(beta)<1 and lower_exp(s0)>1/t
    assert upper_exp(F(693,1000))<2<lower_exp(F(347,500))
    delta=beta-(2*lam+s0-alpha)/L;assert delta>0
    C=2*alpha+loss-s0;assert C>=F(1,2)
    assert N==2**(N.bit_length()-1)
    assert delta*N>C+F(N.bit_length()-1,2)*F(347,500)
    assert (L-L0)*(F(N,15)-2)+2*L>=M
    print('finite threshold',N,'ratio',L,'margin',delta,'PASS',flush=True)

if __name__=='__main__':
    p=Path(sys.argv[1] if len(sys.argv)>1 else 'excursions126.csv')
    rows=[list(map(int,l.split(',')))[1:] for l in p.read_text().splitlines() if l.strip()]
    assert len(rows)==13
    b,t,lam=profile()
    for M,L0,alpha,L,N in [(512,F(111,8),F(219,50),F(14),2**16),(2048,F(55,4),F(881,200),F(139,10),2**18)]:
        M,L0,alpha,loss=masses(rows,M,L0,alpha);scalar(b,t,lam,M,L0,alpha,loss,L,N)
