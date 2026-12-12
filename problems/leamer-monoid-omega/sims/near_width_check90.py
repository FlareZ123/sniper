#!/usr/bin/env python3
"""Literal tests of the no-finite-tall near-width cone theorem."""
from argparse import ArgumentParser
INF=10**9

def calc(m,s,r):
    k=s+r;Q=(m-s+k-1)//k
    assert Q>=2 and Q*r<=s
    Qp=(s*((m-1)//s)+k-1)//k;E=k*Q-(m-s)
    rm=max(0,(k*Q)%s-E)
    R0=s-E;Rmax=R0+rm-1
    mu=Q+1+(Qp>Q and Rmax>r);M=Q+(Qp>Q and Rmax>2*r)
    C=Q+2+(Qp>Q and R0>r)
    c=m*((m-2)//k+1);N=2*Qp+4;X=max(2*c+2*m,(Q+4)*m)
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):mem[x]=any(mem[x-j] for j in range(m,min(x,m+k)+1))
    assert all(mem[c:]) and not mem[s]
    H=[0]*(X+1);at=[[] for _ in range(N+1)];rays={}
    for x in range(1,X+1):
        if not mem[x]:continue
        h=0
        while x+(h+1)*s<c and mem[x+(h+1)*s]:h+=1
        H[x]=INF if x+(h+1)*s>=c else h
        if H[x]<1:continue
        at[1].append(x);D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:D=max(D,min(INF,H[y]+H[x-y]))
            if D>=H[x]:break
        if H[x]>D:
            assert H[x]==INF,(m,s,r,Q,x,H[x],D)
            rays[x]=D+1
            for h in range(D+1,min(H[x],N)+1):at[h].append(x)
    ls=[[0]*(X+1) for _ in range(N+1)];ls[0][0]=1
    for h in range(1,N+1):
        for t in range(1,h+1):
            old=ls[h-t];row=ls[h]
            for x in at[t]:
                for y in range(x,X+1):row[y]|=old[y-x]<<1
    maxmu=0;gaps=set()
    for h in range(1,N+1):
        for x,v in enumerate(ls[h]):
            if not v:continue
            p=v&-v;maxmu=max(maxmu,p.bit_length()-1);v-=p
            while v:
                z=v&-v;gaps.add(z.bit_length()-p.bit_length());p=z;v-=z
    assert maxmu==mu and gaps==set(range(1,M+1)),(m,s,r,Q,Qp,rm,mu,M,maxmu,gaps)
    # The unique all-m factorization of (Qp+2)m,height Qp+2 is at
    # distance >=Qp+2 from every other factorization because the
    # residual (Qp+1)m,height Qp+1 has only the all-m factorization.
    if C==Q+3:
        assert ls[Qp+1][(Qp+1)*m]==1<<(Qp+1)
        assert ls[Qp+2][(Qp+2)*m]&4
    return X*N, Qp>Q, M<Qp

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=38);p.add_argument('--max-s',type=int,default=16);a=p.parse_args()
    count=cells=mixed=exc=0
    for s in range(2,a.max_s+1):
        for r in range(1,s):
            k=s+r
            for m in range(k+s+1,min(k*(s//r)+s,a.max_m)+1):
                n,mm,ex=calc(m,s,r);count+=1;cells+=n;mixed+=mm;exc+=ex
        print(s,count,cells,mixed,exc,flush=True)
    print('PASS',count,cells,mixed,exc)
