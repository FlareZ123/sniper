#!/usr/bin/env python3
"""Exact arithmetic diagnostics for Agent74's dual-polar p-adic theorems."""
from functools import lru_cache


def valuation(x,p):
    assert x != 0
    v=0
    while x%p==0:
        x//=p; v+=1
    return v,x%p


def gaussian(q,n,k):
    if k<0 or k>n: return 0
    return _gaussian(q,n,k)


@lru_cache(None)
def _gaussian(q,n,k):
    if k==0 or k==n: return 1
    return gaussian(q,n-1,k-1)+q**k*gaussian(q,n-1,k)


def fs(q,E,N):
    F=[1,E-1]
    for t in range(1,N):
        F.append((E-1)*q**t*F[-1]+E*q**(t-1)*(q**t-1)*F[-2])
    return F[:N+1]


def predicted(p,f,g,t):
    if g%f:
        exps=[g*a+f*(a*(a-1)//2+(t-a)*(t-a-1)//2) for a in range(t+1)]
        v=min(exps); assert exps.count(v)==1
        a=exps.index(v)
        return v,(-1)**(t-a)%p
    e=g//f
    pairs=[(j*(j-1)//2+k*(k-1+2*e),j,k)
           for j in range(min(e,t)+1) if (t-j)%2==0 for k in [(t-j)//2]]
    v,j,k=min(pairs); assert sum(w==v for w,_,_ in pairs)==1
    return f*v,(-1)**(j+k)%p


def check(p,f,g,N=24):
    q,E=p**f,p**g; F=fs(q,E,N)
    for t in range(N+1):
        assert valuation(F[t],p)==predicted(p,f,g,t)
        assert F[t]==sum((-1)**(t-a)*gaussian(q,t,a)*E**a*q**(a*(a-1)//2+(t-a)*(t-a-1)//2) for a in range(t+1))
    for n in range(N+1):
        for h in range(n//2+1):
            v,u=valuation(gaussian(q,n,h)-gaussian(q,n,h-1),p)
            assert (v,u)==(f*h,1%p)
    # Modulus exceeds every precision tested below.
    M=p**(f*(N+2)+g)
    C=[1]
    for i in range(1,N+1): C.append(C[-1]*(1-q**i)%M)
    Cinf=1; BminusE=1; Bplus=1
    for i in range(f*(N+2)+g+1):
        BminusE=BminusE*(1-E*pow(q,i,M))%M
        if i:
            Cinf=Cinf*(1-pow(q,i,M))%M
            Bplus=Bplus*(1+pow(q,i,M))%M
    L=BminusE*Bplus*pow(Cinf,-1,M)%M
    A=[F[t]*pow(C[t],-1,M)%M for t in range(N+1)]
    edge=[sum(A[t]*pow(C[(r-t)//2],-1,M) for t in range(r%2,r+1,2))%M for r in range(N+1)]
    P0=[1]; P1=[1,E-1,1]
    for D in range(N+1):
        if D==0: P=P0
        elif D==1: P=P1
        else:
            a=(E-1)*q**(D-1); b=(q**(D-1)-1)*(1+E*q**(D-2))
            P=[0]*(2*D+1)
            for i,v in enumerate(P1):
                P[i]+=v; P[i+1]+=a*v; P[i+2]+=v
            for i,v in enumerate(P0): P[i+2]+=b*v
            P0,P1=P1,P
        for i,m in enumerate(P):
            r=min(i,2*D-i); k=r//2; delta=max(0,f-g)
            assert m%p==(-1)**i%p
            assert (m-(-1)**r*L)%p**(f*(k+1)-delta)==0
            eb=f*(D-k+1)-delta if r%2==0 else f*(D-k)
            assert (m-edge[r])%p**eb==0
    return (N+1),(N+1)**2


if __name__=='__main__':
    cases=[(p,f,g) for p in (2,3,5) for f in (1,2,3,4) for g in range(1,3*f+1)]
    v=m=0
    for args in cases:
        a,b=check(*args); v+=a; m+=b
    print(f'PASS {len(cases)} parameter triples, {v} exact F valuations, {m} spectral coefficient checks, each including unit, bulk and edge congruences')
