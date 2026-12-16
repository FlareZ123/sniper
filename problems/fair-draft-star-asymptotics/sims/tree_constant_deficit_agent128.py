#!/usr/bin/env python3
"""Exact replay of constant-deficit attaining trees; no preference sampling."""
from collections import defaultdict
from fractions import Fraction

def defect(pos,m,a,b):
    X,Y=pos[a],pos[b]
    es=sorted([(i,-1) for i in X]+[(i,0 if i==Y[-1] else 1) for i in Y])
    h=0; hs=[]
    for i,w in es:
        h+=w; hs.append((i,h))
    last=m+1;j=-10**9;ans=0
    for i,h in reversed(hs):
        j=max(j,h)
        ans+=(last-i-1)*j+h
        last=i
    return ans+(last-1)*max(0,j)

def components_for(beta,K):
    beta=Fraction(beta)
    if beta==1:
        return [(3,[1]*(2*K+1)),(4,[0 if i<4 else (K-i)//100 for i in range(K)])]
    assert Fraction(1,2)<=beta<1
    theta=2*beta-1
    g=theta/(1-beta)
    k3=round((1-theta)*K);k4=K-k3
    out=[]
    for r,k in [(3,k3),(4,k4)]:
        if k:
            G=round(g*k);q,rem=divmod(G,k)
            out.append((r,[q+int(i<rem) for i in range(k)]))
    return out

def construct(spec):
    Cmax=0;D=0;Emax=0;N=0;K=0
    for r,gs in spec:
        ns=[g+2 for g in gs];ns[-1]-=1
        Emax+=r*sum(ns[:r]);N+=sum(ns);K+=len(ns)
        for i,n in enumerate(ns):
            Cmax=max(Cmax,D+r*sum(ns[i:i+r+1]))
            D+=(r-4)*n+2
    t=max(1,(9+Emax+Cmax+2)//3)
    B=[('B',i) for i in range(t)];c=('c',);U={j:('u',j) for j in (3,4)}
    W=[c]+B+[c]+[U[3]]*3+[U[4]]*4
    E=[(c,b) for b in B]+[(c,U[3]),(U[3],U[4])]
    A0=len(W);C=[]
    for z,(r,gs) in enumerate(spec):
        k=len(gs);L=[('L',z,i) for i in range(k)];H=[[('H',z,i,j) for j in range(g)] for i,g in enumerate(gs)]
        P=[('P',z,i) for i in range(k-1)]
        for i in range(k):
            E.extend((L[i],h) for h in H[i])
            if i<k-1:E.extend([(L[i],P[i]),(L[i+1],P[i])])
        E.append((U[r],L[0]));C.append((r,k,L,H,P))
    def stages(comp,lo,hi):
        r,k,L,H,P=comp
        for d in range(lo,hi+1):
            for i in range(min(k-1,d-1),max(0,d-r)-1,-1):
                W.extend([L[i]]+H[i])
                if i:W.append(P[i-1])
    for comp in C:stages(comp,1,comp[0])
    assert len(W)-A0<=Emax
    for comp in C:stages(comp,comp[0]+1,comp[0]+comp[1]-1)
    for r,k,L,H,P in reversed(C):
        for i in range(k-1,-1,-1):
            W.append(L[i])
            for h in H[i]+([P[i]] if i<k-1 else []):W.extend([h,h])
    W.extend(B+B[::-1]);m=len(W)
    assert m==3*(2*N-K)+D+3*t+9
    assert len(set(W))==N+t+3 and len(E)==N+t+2
    assert 4*(A0+Emax)<=m
    return W,E,(t,N,K,D,Emax,Cmax)

if __name__=='__main__':
    for beta,K in [('0.5',300),('0.6',300),('0.75',300),('0.9',300),('0.99',300),('1',500),('1',1000)]:
        W,E,P=construct(components_for(beta,K));m=len(W);pos=defaultdict(list)
        for i,v in enumerate(W,1):pos[v].append(i)
        mx=max((defect(pos,m,a,b),a,b) for x,y in E for a,b in [(x,y),(y,x)])
        print(beta,K,'n',len(pos),'m',m,'params',P,'max',mx,flush=True)
        assert mx[0]<=0
