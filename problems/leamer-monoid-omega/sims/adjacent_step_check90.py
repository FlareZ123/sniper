#!/usr/bin/env python3
"""Literal tests of the adjacent ratio k=g*(b+1), s=g*b theorem.
Exact membership, atoms and bitsets in a diagnostic rectangle.
"""
from argparse import ArgumentParser
INF=10**9

def calc(m,g,b):
    k=g*(b+1);s=g*b;Q=(m-s+k-1)//k
    assert Q>=b+1 and b>=2
    tau=(m-1)//s;Qp=(s*tau+k-1)//k;T,e=divmod(Qp,b)
    M=max(b,b-2+(Qp+1)//b);mu=T+b
    c=m*((m-2)//k+1)
    N=max(2*(b+1)*(T+2),(m-1)//s+5)
    X=max(2*c+2*m,(Q+4)*m)
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):
        mem[x]=any(mem[x-j] for j in range(m,min(x,m+k)+1))
    assert all(mem[c:]) and not mem[s]
    H=[0]*(X+1);at=[[] for _ in range(N+1)];rays={};finite=[];lam=[-INF]*(X+1);lam[0]=0
    for x in range(1,X+1):
        if not mem[x]:continue
        h=0
        while x+(h+1)*s<c and mem[x+(h+1)*s]:h+=1
        H[x]=INF if x+(h+1)*s>=c else h
        if H[x]<1:continue
        at[1].append(x)
        q,B=divmod(x,m);D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:D=max(D,min(INF,H[y]+H[x-y]))
            if D>=H[x]:break
        if H[x]>D:
            if H[x]==INF:rays[x]=D+1
            else:finite.extend((x,h) for h in range(D+1,H[x]+1))
            for h in range(D+1,min(H[x],N)+1):at[h].append(x)
        lam[x]=max(1+lam[x-y] for y in range(1,x+1) if H[y] and lam[x-y]>=0)
    assert finite==[(b*m,b+1)],(m,g,b,Q,finite)
    ls=[[0]*(X+1) for _ in range(N+1)];ls[0][0]=1
    for h in range(1,N+1):
        for t in range(1,h+1):
            old=ls[h-t];row=ls[h]
            for x in at[t]:
                for y in range(x,X+1):row[y]|=old[y-x]<<1
    maxmu=0;gaps=set()
    for h in range(1,N+1):
        for x,v in enumerate(ls[h]):
            expected=0
            # Nonvertical factorizations with t tall finite atoms and h-(b+1)*t height-one atoms.
            if x>0 and H[x]>=1 and h<=H[x]:
                for t in range(h//(b+1)+1):
                    y=x-b*m*t;ell=h-(b+1)*t
                    if (ell==0 and y==0) or (ell>=1 and y>0 and lam[y]>=ell):expected|=1<<(t+ell)
                V=0
                for y,alpha in rays.items():
                    if y>x:continue
                    if y==x and h>=alpha:expected|=2
                    if y<x and lam[x-y]>=1:V=max(V,min(h-alpha+1,1+lam[x-y]))
                if V>=2:expected|=((1<<(V+1))-4)
            assert expected==v,(m,g,b,x,h,v,expected)
            if not v:continue
            p=v&-v;maxmu=max(maxmu,p.bit_length()-1);v-=p
            while v:
                z=v&-v;gaps.add(z.bit_length()-p.bit_length());p=z;v-=z
    assert maxmu==mu and gaps==set(range(1,M+1)),(m,g,b,Q,Qp,T,e,mu,M,maxmu,gaps)
    return X*N, Qp>Q, T>=2 and e<=b-2

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=36);p.add_argument('--max-g',type=int,default=3);p.add_argument('--max-b',type=int,default=5);a=p.parse_args()
    count=cells=mixed=sharp=0
    for b in range(2,a.max_b+1):
        for g in range(1,a.max_g+1):
            k=g*(b+1);s=g*b
            for m in range(k*b+s+1,a.max_m+1):
                n,mm,sh=calc(m,g,b);count+=1;cells+=n;mixed+=mm;sharp+=sh
                print(m,g,b,count,cells,mixed,sharp,flush=True)
    print('PASS',count,cells,mixed,sharp)
