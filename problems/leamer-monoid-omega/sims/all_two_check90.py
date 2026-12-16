#!/usr/bin/env python3
"""Literal independent checks for the all-step two-generator theorem."""
from argparse import ArgumentParser
from math import gcd
INF=10**9


def check(m,w,b,d):
    s=b*w-d*m
    tau=(m-1)//b
    t2=(w-1)//(w-d)
    if t2>tau:
        m,w,b,d=w,m,w-d,m-b
        tau=t2
    L=m-b
    first=d*(tau+1)<=w
    conductor=(m-1)*(w-1)
    if tau>=2:
        f0=max(j*d-w*((j*b)//m) for j in range(m//gcd(m,b)))
        assert d*tau<=f0<d*(tau+1) and f0<w
        witness=[(d*(j+2)*m+(m-1-b*j)*w,j+2,{2,j+2}) for j in range(1,tau+1)]
        witness.append((d*(tau+1)*m,tau+1,{tau+1}))
    else:
        assert first
        witness=[(3*d*m,3,{2,3})]
    X=max(2*conductor, max(x for x,_,_ in witness)); N=tau+3
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):
        mem[x]=(x>=m and mem[x-m]) or (x>=w and mem[x-w])
    assert all(mem[conductor:]) and not mem[s]
    H=[0]*(X+1)
    for x in range(1,X+1):
        if not mem[x]:continue
        j=0
        while x+(j+1)*s<conductor and mem[x+(j+1)*s]:j+=1
        H[x]=INF if x+(j+1)*s>=conductor else j
    at=[];thresholds={};finite=[];lam=[-INF]*(X+1);lam[0]=0
    inv=pow(w,-1,m)
    for x in range(1,X+1):
        B=x*inv%m;A=(x-B*w)//m
        assert (H[x]>0)==(A>=0 and (A>=d or B>=L))
        if H[x]<1:continue
        D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:
                D=max(D,min(INF,H[y]+H[x-y]))
                if D>=H[x]:break
        at.append((x,1))
        if H[x]>D:
            if H[x]==INF:thresholds[x]=D+1
            else:finite.append((x,D+1,H[x]))
            at.extend((x,h) for h in range(D+1,min(H[x],N)+1))
        lam[x]=max(1+lam[x-y] for y in range(1,x+1) if H[y] and lam[x-y]>=0)
        if tau>=2:assert lam[x]==A//d+(B>=L)
    if tau>=2:
        assert thresholds.get(f0*m)==tau+1
        for j in range(1,tau+1):
            x=d*j*m+(m-1-b*j)*w
            assert (x,j+1) in at
        if not first:
            assert H[L*w]==tau and (L*w,2) in at
            assert finite
    assert bool(finite)==(not first)
    if tau==1:assert all(h in (0,INF) for h in H)
    ls=[[0]*(X+1) for _ in range(N+1)];ls[0][0]=1
    # Independent DP by increasing height, allowing all atom orders.
    for h in range(1,N+1):
        row=ls[h]
        for x,t in at:
            if t>h:continue
            old=ls[h-t]
            for i in range(x,X+1):row[i]|=old[i-x]<<1
    def literal(x,n):return {k for k in range(n+1) if ls[n][x]>>k&1}
    for x,h,expected in witness:
        assert literal(x,h)==expected,(m,w,b,d,x,h,literal(x,h),expected)
    maxmu=0;gaps=set()
    for h in range(1,N+1):
        for x,l in enumerate(ls[h]):
            if not l:continue
            v=l&-l;maxmu=max(maxmu,v.bit_length()-1);l-=v
            while l:
                v2=l&-l;gaps.add(v2.bit_length()-v.bit_length());v=v2;l-=v2
    assert maxmu==tau+1 and gaps==set(range(1,tau+1)),(m,w,b,d,maxmu,gaps,tau)
    return X*N, not first

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=10);p.add_argument('--max-w',type=int,default=16);a=p.parse_args()
    count=0;cells=0;hard=0
    for m in range(2,a.max_m+1):
        for w in range(m+1,a.max_w+1):
            if gcd(m,w)!=1:continue
            for b in range(1,m):
                for d in range(1,(b*w-1)//m+1):
                    n,h=check(m,w,b,d);count+=1;cells+=n;hard+=h
        print(m,count,cells,hard,flush=True)
    print('PASS',count,cells,hard)
