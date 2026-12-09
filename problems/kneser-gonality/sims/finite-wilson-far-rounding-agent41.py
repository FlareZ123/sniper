#!/usr/bin/env python3
"""Exact finite Wilson-deficit/rounding certificate. All decisions use integers/Fraction."""
from fractions import Fraction as F
from math import comb, factorial
import sys

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def spectrum(n,k,t):
    return [sum((-1)**(j-u)*C(j,u)*sum(C(k-u,s-u)*C(n-k-j+u,k-j-s+u)
            for s in range(u,t)) for u in range(j+1)) for j in range(k+1)]

def weights(n,k,t):
    a=[F(0)]*t
    for u in range(t-1,-1,-1):
        a[u]=(F(1)-sum(a[s]*C(k-u,s-u)*C(n-k-t+u,k-t-s+u)
                          for s in range(u+1,t)))/C(n-k-t+u,k-t)
    return a

def wilson(n,k,t):
    return [F(1)+(-1 if (t-1-j)%2 else 1)*sum((-1 if i%2 else 1)*F(
        C(k-1-i,k-t)*C(k-j,i)*C(n-k-j+i,k-j),C(n-k-t+i,k-t))
        for i in range(t)) for j in range(k+1)]

def shellbound(n,k,D,E):
    """Minimum squared interpolation error bound, divided by 4^(-D-1)."""
    best=None
    for M in range(D+1,min(k,2*D+8)+1):
        for K in range(M,k+1):
            a,b=divmod(K,M);w=0;z=F(0)
            for s in range(D+1):
                c=C(M-s-1,D-s)
                for i in range(max(0,s-(M-b)),min(b,s)+1):
                    cnt=C(b,i)*C(M-b,s-i);j=K-a*s-i
                    w+=cnt*c;z+=F(cnt*c,C(k,j)*C(n-k,j))
            v=E*w*z*4**(D+1)
            if best is None or v<best[0]:best=(v,M,K)
    return best

def test(n,k,t,far=False):
    m=k-t+1;N=C(n,k);alpha=C(n-t,m-1)
    lam=spectrum(n,k,t);d=lam[0];g=d-max(lam[1:]);M=N-alpha
    assert d==sum(C(k,s)*C(n-k,k-s) for s in range(t))
    if 2*d>N:return True,'maj'
    if 2*d-2>=M and 3*g*(N-3)>=N*M:return True,'edge'
    lo,hi=2,N//2;assert g*hi*(N-hi)>=N*M
    while lo<hi:
        q=(lo+hi)//2
        if g*q*(N-q)>=N*M:hi=q
        else:lo=q+1
    L=lo-1;beta=C(2*m,m)//2;B=beta*L*(L-1)
    E=B*max(F(0),*weights(n,k,t))
    assert isinstance(E,F)
    if E<1:return True,'deficit'
    eig=wilson(n,k,t);assert eig[0]==F(N,alpha) and min(eig)>=0
    for D in range(t,t+3):
        if D>=k:continue
        gamma=min(eig[D+1:])
        if gamma<=0 or min(k,n-k)<2*D:continue
        delta=E/(gamma*N);S=C(n-4*D,k-2*D)
        T=[C(n-k-2*D,k-s-D) for s in range(t)]
        if min(T)<=0:continue
        e=F(1,2**(D+1));crit=e*(1-e)/(2+2*e)
        R=delta*C(n,2*D)/crit**2
        fall=C(n,D)*factorial(D);diff=delta*N/(1-e)**2
        Q=(E+diff)*fall/N
        I=max((B+2*diff*C(k,s)*C(n-k,k-s))/(S*T[s]) for s in range(t))
        O=max((L+diff)/x for x in T)
        if max(Q,I,O)>=1:continue
        if R<1:return True,('round',D)
        if far and diff<S:
            Rnew,blocks,dist=shellbound(n,k,D,delta*N)
            if Rnew<1:return True,('far',D,blocks,dist)
    return False,'unresolved'

def scan(t):
    result={}
    for m in range(12,43 if t==2 else 20):
        k=m+t-1;n=(t+1)*m;bad=[];cnt=0;farc=0
        while True:
            ok,info=test(n,k,t)
            if info=='maj':break
            if not ok:
                ok,info=test(n,k,t,True);farc+=ok
            if not ok:bad.append(n)
            n+=1;cnt+=1
        print('FINAL',t,m,'orders',cnt,'far passed',farc,'bad',bad,flush=True)
        if bad:result[m]=bad
    return result

if __name__=='__main__':
    expected={2:{m:list(range(3*m,3*m+(3 if m==12 else 2 if m<=15 else 1))) for m in range(12,28)},
              3:{12:[48],13:[52],14:[56]}}
    for t in map(int,sys.argv[1:] or [2,3]):
        assert scan(t)==expected[t]
    print('EXACT FINITE CHECKS PASSED; remaining orders explicitly listed.')
