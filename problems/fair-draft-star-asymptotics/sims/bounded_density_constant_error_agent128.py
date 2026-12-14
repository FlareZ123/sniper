#!/usr/bin/env python3
"""Replay connected bounded-degree constant-error families at density below 1/2."""
from fractions import Fraction
from collections import defaultdict
from itertools import combinations
from tree_constant_deficit_agent128 import defect

def params(beta,K):
    beta=Fraction(beta);assert 0<beta<Fraction(1,2)
    s=(2*beta.denominator+beta.numerator-1)//beta.numerator
    gamma=Fraction(1,s);rho=(Fraction(1,2)-beta)/(beta-gamma)
    d=(1+2*gamma)*rho
    r=3+int(d);theta=d-int(d)
    k1=round((1-theta)*K);k2=K-k1
    spec=[(r,k1),(r+1,k2)];spec=[(r,k) for r,k in spec if k]
    h=round(rho*2*K/s)
    return s,h,spec

def construct(s,h,spec):
    assert h>=1 and spec
    R=max(r for r,k in spec);B0=2+sum(range(3,R+1));D=-(s+2)*h;Cmax=0;Emax=0
    for r,k in spec:
        ns=[2]*k;ns[-1]=1;Emax+=r*sum(ns[:r])
        for i,n in enumerate(ns):
            Cmax=max(Cmax,D+r*sum(ns[i:i+r+1]));D+=(r-4)*n+2
    t=max(1,B0+Emax+s,(B0+Emax+Cmax+2)//3)
    c=('c',);B=[('B',i) for i in range(t)];U={j:('u',j) for j in range(3,R+1)}
    W=[c]+B+[c];E=[(c,b) for b in B];prev=c
    for j in range(3,R+1):
        W.extend([U[j]]*j);E.append((prev,U[j]));prev=U[j]
    A0=len(W)
    lowblocks=[];prev=c
    for i in range(h):
        L=[('a',i,j) for j in range(s-1)];H=('b',i);lowblocks.append((L,H))
        E.extend(combinations(L+[H],2));E.append((prev,L[0]));prev=L[0]
    C=[]
    for z,(r,k) in enumerate(spec):
        L=[('L',z,i) for i in range(k)];P=[('P',z,i) for i in range(k-1)]
        for i in range(k-1):E.extend([(L[i],P[i]),(L[i+1],P[i])])
        E.append((U[r],L[0]));C.append((r,k,L,P))
    def stages(comp,lo,hi):
        r,k,L,P=comp
        for d in range(lo,hi+1):
            for i in range(min(k-1,d-1),max(0,d-r)-1,-1):
                W.append(L[i])
                if i:W.append(P[i-1])
    for comp in C:stages(comp,1,comp[0])
    assert len(W)-A0<=Emax
    for L,H in lowblocks:W.extend(L+[H])
    for comp in C:stages(comp,comp[0]+1,comp[0]+comp[1]-1)
    for r,k,L,P in reversed(C):
        for i in range(k-1,-1,-1):
            W.append(L[i])
            if i<k-1:W.extend([P[i]]*2)
    for L,H in reversed(lowblocks):W.extend(L[::-1]+[H,H])
    W.extend(B+B[::-1]);m=len(W)
    N=s*h+sum(2*k-1 for r,k in spec);busy=h+sum(k-1 for r,k in spec)
    assert len(set(W))==N+t+R-1 and m==3*(N+busy)+D+3*t+B0
    assert R*(A0+Emax)<=m
    return W,E,(t,N,busy,D,Emax,Cmax,R)

if __name__=='__main__':
    for beta,K in [('0.49',1000),('0.4',1000),('0.3',1000),('0.2',1000),('0.1',2000)]:
        pp=params(beta,K);W,E,P=construct(*pp);m=len(W);pos=defaultdict(list)
        for i,v in enumerate(W,1):pos[v].append(i)
        mx=max((defect(pos,m,a,b),a,b) for x,y in E for a,b in [(x,y),(y,x)])
        print(beta,K,'n',len(pos),'m',m,'params',pp,P,'max',mx,flush=True)
        assert mx[0]<=0
