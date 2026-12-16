#!/usr/bin/env python3
"""Literal all-gap half-integer oriented deficit/width ratio check."""
from argparse import ArgumentParser
from math import gcd
INF=10**9

def calc(m,k,u,b):
    s=u*m+b;d=b-k*u;w=m+k;t=(m-1)//b;t2=(w-1)//(w-d)
    rev=t2>t
    if rev:M,W,b,d,t=w,m,w-d,m-b,t2
    else:M,W=m,w
    assert t>=2 and d>=k and k%2==0 and 2*d%k==0 and d%k!=0
    g=k//2;D0=d//g;a=(D0+1)//2;R=t//2;mu_expected=(t+1)//2+1
    def start(q,B):return q*M-B if rev else q*M+B
    def coords(x):
        if rev:
            q=(x+M-1)//M;B=q*M-x
            return q,B
        return divmod(x,M)
    period=M//gcd(M,b)
    raw=[max(j*d-W*((B+j*b)//M) for j in range(period)) for B in range(M)]
    F=[k*((B+z+k-1)//k)-B for B,z in enumerate(raw)]
    assert all(f<W and f<d*((M-1-B)//b+1) for B,f in enumerate(F))
    p=start(F[0]//k,0)
    c=m*((m-2)//k+1)
    witness=[]
    if t>=3:
        f=(d*t+k-1)//k
        witness.append((start(f+a,0),t+1,{mu_expected}))
        for j in range(1,R+1):
            Bj=M-1-2*b*j
            B=0 if 2*j==t else Bj-Bj%k
            assert B>=0 and (M-1-B)//b==2*j
            q=B//k+D0*j+2*a
            witness.append((start(q,B),2*j+2,{2,j+2}))
    X=max(2*c+2*m,max((x for x,_,_ in witness),default=0));N=2*t+6
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):
        mem[x]=any(mem[x-j] for j in range(m,min(x,m+k)+1))
    assert all(mem[c:]) and not mem[s]
    H=[0]*(X+1);at=[[] for _ in range(N+1)];rays={};anom=0
    for x in range(1,X+1):
        if not mem[x]:continue
        q,B=coords(x);A=k*q-B
        assert A>=0
        h=0
        while x+(h+1)*s<c and mem[x+(h+1)*s]:h+=1
        H[x]=INF if x+(h+1)*s>=c else h
        assert (H[x]==INF)==(A>=F[B])
        if H[x]<1:continue
        at[1].append(x);D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:D=max(D,min(INF,H[y]+H[x-y]))
            if D>=H[x]:break
        if H[x]>D:
            if H[x]==INF:rays[x]=D+1
            for h in range(D+1,min(H[x],N)+1):
                at[h].append(x)
                if H[x]<INF and h<=A//d:assert q==D0 and B==0 and h==2
                if H[x]<INF and h>A//d:anom+=1
        if A==F[B]:assert H[x]==INF and H[x]>D and D<=max(1,(M-1-B)//b)
    assert D0*M in at[2]
    assert 2<=rays[p]<=t+1
    ls=[[0]*(X+1) for _ in range(N+1)];ls[0][0]=1
    for h in range(1,N+1):
        for hh in range(1,h+1):
            old=ls[h-hh];row=ls[h]
            for x in at[hh]:
                for y in range(x,X+1):row[y]|=old[y-x]<<1
    for x,h,Ls in witness:
        actual={j for j in range(h+1) if ls[h][x]>>j&1}
        assert (actual==Ls if len(Ls)==1 else set(Ls)<=actual and not any(min(Ls)<j<max(Ls) for j in actual)),(m,s,rev,t,x,h,Ls,actual)
    mu=0;gaps=set()
    for h in range(1,N+1):
        for x,v in enumerate(ls[h]):
            if not v:continue
            pbit=v&-v;mu=max(mu,pbit.bit_length()-1);v-=pbit
            while v:
                z=v&-v;gaps.add(z.bit_length()-pbit.bit_length());pbit=z;v-=z
    assert mu==mu_expected and gaps==set(range(1,R+1)),(m,s,rev,t,R,mu,gaps)
    return X*N,rev,d*(t+1)>W,anom,t%2

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=30);a=p.parse_args()
    count=cells=rev=hard=anom=odd=0
    for m in range(4,a.max_m+1):
        for k in range(2,m,2):
            w=m+k
            for b in range(1,m):
                for u in range((b-1)//k+1):
                    d=b-k*u;t=(m-1)//b;t2=(w-1)//(w-d)
                    delta=m-b if t2>t else d
                    if max(t,t2)<2 or delta<k or 2*delta%k or delta%k==0:continue
                    n,v,h,z,o=calc(m,k,u,b);count+=1;cells+=n;rev+=v;hard+=h;anom+=z;odd+=o
        print(m,count,cells,rev,hard,anom,odd,flush=True)
    print('PASS',count,cells,rev,hard,anom,odd)
