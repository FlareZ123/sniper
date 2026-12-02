#!/usr/bin/env python3
"""Exact certificates for all-horizon conditional optimal predecessor restriction."""
import math
from fractions import Fraction as F
import numpy as np
from markov_conditional_rotation_agent36 import graph as base_graph, cat


def graph(k):
    E,t,h=base_graph(k)
    n=math.factorial(k-1)
    inc=np.array([[int(t[j]) for j in np.flatnonzero(h==i)] for i in range(n)])
    assert inc.shape==(n,k)
    return E,t,h,inc


def weights(k,c):
    m=k-1; M=[F(cat(d+1),k**d) for d in range(m+1)]
    C=math.comb(m,2); rho=F(k-2,k)
    L=[F(1)]+[1-F(c,k)-2*sum(M[1:r])/k for r in range(1,m+1)]
    eta=2*M[m]/(k*L[m]); lam=1/(1-eta)
    assert min(L)>0 and 0<eta<1 and lam**m*rho<1
    def om(r): return 1/L[r] if r<=m else lam**(r-m)/L[m]
    R=0
    while C*rho**R>1: R+=1
    def W(j):
        return M[m]/L[m]*sum(lam**(i+j) for i in range(m))*(sum(lam**(m*r) for r in range(R))+C*(lam**m*rho)**R/(1-lam**m*rho))
    def E(j,lo=1):return sum(M[d]*om(d+j) for d in range(lo,m))+W(j)
    return om,W,E


def scalar_checks():
    k=9
    om1,W1,E1=weights(k,1);om2,W2,E2=weights(k,2)
    gamma=1-(om1(1)+2*E1(1))/k
    assert gamma>0
    gaps=[]
    for p in (F(0),F(1,k),F(2,k)):
        L=1-2*E1(0,2)+gamma*p
        assert L>0 and 2*k>L
        low=L/(2*k-L)
        V=p*om1(2)+E1(1,2)
        assert 2*k+V-E1(1)>0
        high1=(V+E1(1))/(2*k+V-E1(1))
        high2=(p*om2(2)+E2(1,2))/k
        assert low>max(high1,high2)
        gaps.append(low-max(high1,high2))
    low=(1+F(1,k)-E2(0,2))/k
    V=om1(1)+F(1,k)*om1(2)+E1(1,2)
    assert 2*k+V-E1(1)>0
    high=(V+E1(1))/(2*k+V-E1(1))
    assert low>high
    print('k=9 generic and loop min gaps',float(min(gaps)),float(low-high))
    k=10
    om1,W1,E1=weights(k,1);om2,W2,E2=weights(k,2)
    a=2*(E1(0,2)+E2(1));b=E2(0,2)+E1(1)+om1(1)/2
    assert a<1 and b<1
    print('k=10 losses',float(a),float(b))
    k=11
    s=F(2,k)+F(5,k*(k-4));m=k-1;C=math.comb(m,2);M=F(cat(m+1),k**m)
    assert 1-F(1,k)-2*s/k>=F(6,7)
    assert 1-F(2,k)-2*s/k>=F(3,4)
    def E(c,lo):
        L=F(6,7) if c==1 else F(3,4)
        return (s if lo==1 else F(5,k*(k-4)))/L+M/L*m*F(101,100)*(3*k+F(C*k,400))
    a=2*(E(1,2)+E(2,1));b=E(2,2)+E(1,1)+F(k,2*(k-1))
    assert a<1 and b<1
    print('k>=11 decreasing bounds',float(a),float(b),flush=True)


def finite_matrix(k,D):
    # k=8 uses exact integer path counts; k=6,7 use rigorous fixed-point bounds.
    m=k-1;n=math.factorial(m);S=10**7;P=10**11;R=P//S;Z=10**7
    E,t,h,inc=graph(k);N=len(E);assert N==math.factorial(k)
    aa=np.arange(N);u=t[aa];v=h[aa];loop=u==v;pred=inc[u];valid=(pred!=u[:,None])&(pred!=v[:,None]);assert valid.any(axis=1).all()
    if k==8:
        assert D==m
        om1,W1,e1=weights(k,1);om2,W2,e2=weights(k,2)
        EE1=e1(1)
    else:
        assert k in (6,7)
        p=np.eye(n,dtype=np.int64)*P
        mats=[p];Ms=[F(1)];Rs=[F(1)];mins=[F(0)]
        for d in range(1,D+1):
            q=np.zeros_like(p)
            for i in range(k):q+=p[:,inc[:,i]]
            p=q//k
            mats.append(p);Ms.append(F(int(p.max())+d,P));mins.append(F(int(p.min()),P));Rs.append(Ms[-1]-mins[-1])
        def exact_weights(c):
            L=[F(1)]+[1-F(c,k)-2*sum(Ms[1:r])/k for r in range(1,D+1)]
            assert min(L)>0
            eta=2*Ms[D]/(k*L[D]);lam=1/(1-eta);tau=1-n*mins[D]
            assert 0<eta<1 and 0<=tau<1 and lam**D*tau<1
            def om(r):return 1/L[r] if r<=D else lam**(r-D)/L[D]
            def W(j):return Rs[D]/L[D]*sum(lam**(i+j) for i in range(D))/(1-lam**D*tau)
            return om,W,sum(Rs[d]*om(d+1) for d in range(1,D))+W(1)
        om1,W1,EE1=exact_weights(1);om2,W2,EE2=exact_weights(2)
    gamma=1-(om1(1)+2*EE1)/k;assert gamma>0
    print('k',k,'D',D,'gamma',float(gamma),'W1,2',float(W1(0)),float(W2(0)),flush=True)
    dtype=np.int32 if k==8 else np.int64
    U1=np.zeros((n,n),dtype=dtype);U2=np.zeros_like(U1)
    LB=np.ones((N,k),dtype=np.int64)*S;good=valid.copy();prev=np.arange(n)
    def compare(j,tail):
        u1=U1[v,u].astype(np.int64);u2=U2[v,u].astype(np.int64)
        diag=U1[prev,prev].copy();U1[prev,prev]=-1
        max1=U1.max(axis=0)[u].astype(np.int64);U1[prev,prev]=diag
        if tail:
            w1=math.ceil(S*W1(1));w2=math.ceil(S*W2(1));u1+=w1;max1+=w1;u2+=w2
        u1[loop]+=math.ceil(S*om1(1))
        best=LB.copy()
        if tail:best-=np.where(loop[:,None],math.ceil(S*W2(0)),math.ceil(2*S*W1(0)))
        best=np.where(good,best,-S).max(axis=1)
        num=best;den=np.where(loop,k*S,2*k*S-best)
        assert (num>0).all() and (den>0).all() and (2*k*S+u1-max1>0).all()
        assert max(int(np.abs(x).max()) for x in (num,den,u1+max1,2*k*S+u1-max1,u2,k*S*np.ones_like(den)))<2**31
        assert np.all(num*(2*k*S+u1-max1)>(u1+max1)*den)
        assert np.all(loop | (num*(k*S)>u2*den))
        if tail:
            gaps=np.minimum(num/den-(u1+max1)/(2*k*S+u1-max1), np.where(loop,1,num/den-u2/(k*S)))
            print('k',k,'all',N,'initials, all horizons certified; min late gap (display)',float(gaps.min()),flush=True)
    compare(0,False)
    if k==8:p=np.eye(n,dtype=np.int32)
    for d in range(1,D):
        if k==8:
            q=np.zeros_like(p)
            for i in range(k):q+=p[:,inc[:,i]]
            p=q;maxc=int(p.max());assert maxc<=cat(d+1)
            div=k**d
            lut1=np.array([math.ceil(S*F(i,div)*om1(d+1)) for i in range(maxc+1)],dtype=np.int32)
            lut2=np.array([math.ceil(S*F(i,div)*om2(d+1)) for i in range(maxc+1)],dtype=np.int32)
            U1+=lut1[p];U2+=lut2[p]
            A=p[v,u][:,None]-p[v[:,None],pred];B=p[u,u][:,None]-p[u[:,None],pred]
            def lut(coeff,om):return np.array([math.floor(S*F(i,div)*(coeff if i>=0 else om(d))) for i in range(-maxc,maxc+1)],dtype=np.int64)
            al=lut(gamma,om1)[A+maxc];bl=lut(F(1),om1)[B+maxc];loopl=lut(F(1),om2)[B+maxc]
            LB+=np.where(loop[:,None],loopl,al+bl)
        else:
            p=mats[d]
            diff=(p-p.min(axis=1)[:,None]+d+R-1)//R
            U1+=(diff*math.ceil(om1(d+1)*Z)+Z-1)//Z;U2+=(diff*math.ceil(om2(d+1)*Z)+Z-1)//Z
            A=(p[v,u][:,None]-p[v[:,None],pred]-d)//R;B=(p[u,u][:,None]-p[u[:,None],pred]-d)//R
            def lb(x,c,om):return x*np.where(x>=0,math.floor(Z*c),math.ceil(Z*om(d)))//Z
            LB+=np.where(loop[:,None],lb(B,F(1),om2),lb(A,gamma,om1)+lb(B,F(1),om1))
        good&=LB>0
        compare(d,False)
    compare(D-1,True)


def tiny(k,T):
    m=k-1;n=math.factorial(m);E,t,h,inc=graph(k);N=len(E);out=h.reshape(n,k)
    ia,ib=np.where(~np.eye(N,dtype=bool));A=t[ia];V=h[ia];B=t[ib];Y=h[ib];P=len(ia)
    assert P==N*(N-1) and k**T*n<2**62
    ispred=Y==A;batch=np.arange(P)
    p=np.zeros((P,n),dtype=np.int64);q=np.zeros_like(p);p[batch,A]=1;q[batch,B]=1
    blocks=[np.where(ia==i)[0] for i in range(N)]
    pairs=[(block[ispred[block]],block[~ispred[block]]) for block in blocks]
    def step(w):
        z=w[:,out].sum(axis=2);z[batch,A]-=w[batch,V];z[batch,B]-=w[batch,Y];return z
    for ti in range(1,T+1):
        p=step(p);q=step(q)
        assert (p>=0).all() and (q>=0).all()
        sp=list(map(int,p.sum(axis=1)));sq=list(map(int,q.sum(axis=1)))
        assert min(sp)>0
        for pred,nonpred in pairs:
            assert max(F(sq[j],sp[j]) for j in pred)>max(F(sq[j],sp[j]) for j in nonpred)
    lows=[];ups=[]
    for i in range(P):
        pp=list(map(int,p[i]));qq=list(map(int,q[i]))
        if ispred[i]:
            lows.append(min(F(y,x) for x,y in zip(pp,qq) if x));ups.append(None)
        else:
            assert not any(x==0 and y for x,y in zip(pp,qq))
            lows.append(None);ups.append(max(F(y,x) for x,y in zip(pp,qq) if x))
    margin=min(max(lows[j] for j in pred)-max(ups[j] for j in nonpred) for pred,nonpred in pairs)
    assert margin>0
    print('k',k,'all',P,'distinct labeled pairs, cone at',T,'min ratio gap',float(margin),flush=True)


if __name__=='__main__':
    scalar_checks()
    tiny(4,8);tiny(5,9)
    finite_matrix(6,20);finite_matrix(7,12);finite_matrix(8,7)
