#!/usr/bin/env python3
"""Literal checks for arbitrary large oriented deficits and rounding-sharp cases.
Both endpoint orientations and multi-wrap gaps are included.
"""
from argparse import ArgumentParser
from math import gcd
INF=10**9

def calc(m,k,u,b):
    s=u*m+b;d=b-k*u;w=m+k;t=(m-1)//b;t2=(w-1)//(w-d)
    rev=t2>t
    if rev:M,W,b,d,t=w,m,w-d,m-b,t2
    else:M,W=m,w
    assert t==1 or d>=k
    a=(d+k-1)//k;r=k*a-d
    sharp=t>=2 and r*t<k and d*t+r*(t+2)<W
    L=M-b
    def start(q,B):return q*M-B if rev else q*M+B
    def coords(x):
        if rev:
            q=(x+M-1)//M;B=q*M-x
        else:q,B=divmod(x,M)
        return q,B
    c=m*((m-2)//k+1)
    if t>=2:
        raw=max(j*d-W*(j*b//M) for j in range(M//gcd(M,b)))
        f=(raw+k-1)//k
        assert d*t<=k*f<min(W,d*(t+1))
        witness=[]
        if sharp:
            for j in range(1,t+1):
                Bj=M-1-b*j
                B=0 if j==t else Bj-(Bj+d*j)%k
                assert 0<=B<=Bj and (M-1-B)//b==j
                q=(B+d*j+k-1)//k+2*a
                witness.append((start(q,B),j+2,{2,j+2}))
            witness.append((start(a*(t+1),0),t+1,{t+1}))
    else:
        witness=[]
    X=max(2*c+2*m,max((x for x,_,_ in witness),default=0));N=t+3
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):
        mem[x]=any(mem[x-j] for j in range(m,min(x,m+k)+1))
    assert all(mem[c:]) and not mem[s]
    H=[0]*(X+1);at=[[] for _ in range(N+1)];rays={};lam=[-INF]*(X+1);lam[0]=0
    for x in range(1,X+1):
        if not mem[x]:continue
        q,B=coords(x);A=k*q-B
        assert A>=0
        h=0
        while x+(h+1)*s<c and mem[x+(h+1)*s]:h+=1
        H[x]=INF if x+(h+1)*s>=c else h
        assert (H[x]>0)==(A>=d or B>=L)
        if H[x]<1:continue
        at[1].append(x);D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:D=max(D,min(INF,H[y]+H[x-y]))
            if D>=H[x]:break
        if H[x]>D:
            if H[x]==INF:rays[x]=D+1
            for h in range(D+1,min(H[x],N)+1):at[h].append(x)
        lam[x]=max(1+lam[x-y] for y in range(1,x+1) if H[y] and lam[x-y]>=0)
        if t>=2:assert lam[x]<=A//d+(B>=L),(m,k,u,b,d,rev,x,lam[x])
    if t>=2:
        assert 2<=rays.get(start(f,0),0)<=t+1,(m,k,u,b,d,rev,t,f,rays.get(start(f,0)))
        if sharp:assert rays.get(start(f,0))==t+1
    else:assert all(h in (0,INF) for h in H)
    ls=[[0]*(X+1) for _ in range(N+1)];ls[0][0]=1
    for h in range(1,N+1):
        for hh in range(1,h+1):
            old=ls[h-hh];row=ls[h]
            for x in at[hh]:
                for y in range(x,X+1):row[y]|=old[y-x]<<1
    for x,h,Ls in witness:
        assert {j for j in range(h+1) if ls[h][x]>>j&1}==Ls,(m,k,s,rev,x,h,Ls,ls[h][x])
    mu=0;gaps=set()
    for h in range(1,N+1):
        for x,v in enumerate(ls[h]):
            if not v:continue
            p=v&-v;mu=max(mu,p.bit_length()-1);v-=p
            while v:
                z=v&-v;gaps.add(z.bit_length()-p.bit_length());p=z;v-=z
    assert mu<=t+1 and max(gaps)<=t,(m,k,s,rev,t,mu,gaps)
    if sharp or t==1:assert mu==t+1 and gaps==set(range(1,t+1))
    return X*N,rev,t>=2 and d*(t+1)>W,sharp and r>0

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=20);p.add_argument('--min-k',type=int,default=2);a=p.parse_args()
    count=cells=rev=hard=one=0
    for m in range(3,a.max_m+1):
        for k in range(a.min_k,m):
            w=m+k
            for b in range(1,m):
                for u in range((b-1)//k+1):
                    d=b-k*u;t=(m-1)//b;t2=(w-1)//(w-d)
                    if max(t,t2)<=1 or (m-b if t2>t else d)<k:continue
                    n,v,h,o=calc(m,k,u,b);count+=1;cells+=n;rev+=v;hard+=h;one+=o
        print(m,count,cells,rev,hard,one,flush=True)
    print('PASS',count,cells,rev,hard,one)
