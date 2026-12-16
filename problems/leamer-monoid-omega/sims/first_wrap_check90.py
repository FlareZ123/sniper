#!/usr/bin/env python3
"""Independent literal membership, atomicity and length-DP checks.
Usage: python3 first_wrap_check90.py --max-m 10 --max-w 16
"""
from argparse import ArgumentParser
from math import gcd
from random import Random

INF = 10**9


def check(m,w,b,d, rng):
    s=b*w-d*m
    tau=(m-1)//b
    L=m-b
    conductor=(m-1)*(w-1)
    witness=[(d*(j+2)*m+(m-1-b*j)*w,j+2,{2,j+2}) for j in range(1,tau+1)]
    if tau>=2:
        witness.append((d*(tau+1)*m,tau+1,{tau+1}))
    X=max(2*conductor, max(x for x,_,_ in witness))
    N=tau+3
    # Build Gamma by literal generators, independently of canonical membership.
    mem=[False]*(max(X,conductor)+1)
    mem[0]=True
    for x in range(1,len(mem)):
        mem[x]=(x>=m and mem[x-m]) or (x>=w and mem[x-w])
    assert all(mem[conductor:])
    assert not mem[s]
    H=[0]*(X+1)
    for x in range(1,X+1):
        if not mem[x]: continue
        j=0
        while x+(j+1)*s<conductor and mem[x+(j+1)*s]: j+=1
        H[x]=INF if x+(j+1)*s>=conductor else j
    at=[[] for _ in range(X+1)]
    thresholds={}
    inv=pow(w,-1,m)
    def coords(x):
        B=(x*inv)%m
        return (x-B*w)//m,B
    for x in range(1,X+1):
        A,B=coords(x)
        t=(m-1-B)//b
        pred=0 if A<0 else (INF if A>=d*t else A//d)
        assert H[x]==pred,(m,w,b,d,x,H[x],pred)
        if H[x]<1: continue
        D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:
                D=max(D,min(INF,H[y]+H[x-y]))
                if D>=H[x]: break
        at[x].append(1)
        if H[x]>D:
            if H[x]==INF: thresholds[x]=D+1
            at[x].extend(range(D+1,min(H[x],N)+1))
        if tau>=2:
            expect=(max(2,t+1) if d*t<=A<d*(t+1) else None)
            assert thresholds.get(x)==expect,(m,w,b,d,x,A,B,t,D,expect)
            assert H[x]==INF or H[x]<=D
    # Compare maximum number of positive starts via literal additive DP.
    lam=[-10**8]*(X+1);lam[0]=0
    for x in range(1,X+1):
        for y in range(1,x+1):
            if H[y] and lam[x-y]>=0:lam[x]=max(lam[x],1+lam[x-y])
        if tau>=2:
            A,B=coords(x)
            if A>=0:
                pred=A//d+(B>=L)
                assert max(0,lam[x])==pred,(m,w,b,d,x,lam[x],pred)
    # Full bitset length DP, independent of formula.
    lengths=[[0]*(N+1) for _ in range(X+1)];lengths[0][0]=1
    atomlist=[(x,n) for x in range(1,X+1) for n in at[x]]
    for x,n in atomlist:
        for xx in range(x,X+1):
            for nn in range(n,N+1):
                lengths[xx][nn]|=lengths[xx-x][nn-n]<<1
    def literal(x,n):
        return {k for k in range(n+1) if (lengths[x][n]>>k)&1}
    for x,n,expected in witness:
        assert literal(x,n)==expected,(m,w,b,d,x,n,literal(x,n),expected)
    maxmu=0;delta=set()
    for x in range(1,X+1):
        for n in range(1,N+1):
            ll=sorted(literal(x,n))
            if not ll: continue
            maxmu=max(maxmu,ll[0]);delta.update(v-u for u,v in zip(ll,ll[1:]))
            if tau>=2 and n not in at[x] and (x<=60 or rng.random()<.05):
                K=max((min(lam[x-y]+1,n-(h-1)) for y,h in thresholds.items() if y<x and lam[x-y]>=1),default=1)
                pred=set(range(2,K+1))|({n} if n<=lam[x] else set())
                assert set(ll)==pred,(m,w,b,d,x,n,ll,pred)
                A,B=coords(x);t=(m-1-B)//b
                if B>=L:
                    Kc=min(A//d+1,n-1)
                else:
                    Kc=min(A//d-t+1,n-t)
                    if A>=w:
                        Kc=max(Kc,min((A-w)//d+1+(B+b>=L),n-1))
                pc=set(range(2,Kc+1))|({n} if n<=lam[x] else set())
                assert set(ll)==pc,(m,w,b,d,x,n,ll,pc)
    assert maxmu==tau+1,(m,w,b,d,maxmu,tau)
    assert delta==set(range(1,tau+1)),(m,w,b,d,delta,tau)
    return X,N


if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=10);p.add_argument('--max-w',type=int,default=15);a=p.parse_args()
    count=0;cells=0;rng=Random(90)
    for m in range(2,a.max_m+1):
        for w in range(m+1,a.max_w+1):
            if gcd(m,w)!=1:continue
            for b in range(1,m):
                tau=(m-1)//b
                for d in range(1,(b*w-1)//m+1):
                    if d*(tau+1)>w:continue
                    X,N=check(m,w,b,d,rng);count+=1;cells+=X*N
        print('m',m,'cases',count,'literal cells',cells,flush=True)
    print('PASS',count,cells)
