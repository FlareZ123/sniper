#!/usr/bin/env python3
"""Literal independent checks for low oriented deficit dividing interval width."""
from argparse import ArgumentParser
INF=10**9

def calc(m,k,u,b):
    s=u*m+b;d=b-k*u;w=m+k;t=(m-1)//b;t2=(w-1)//(w-d)
    rev=t2>t
    if rev:M,W,b,d,t=w,m,w-d,m-b,t2
    else:M,W=m,w
    assert t>=2 and k%d==0 and d<k and b>d
    K=k//d;Q=(t+K-1)//K
    def start(q,B):return q*M-B if rev else q*M+B
    def coords(x):
        if rev:
            q=(x+M-1)//M;B=q*M-x
            return q,B
        return divmod(x,M)
    c=m*((m-2)//k+1)
    witness=[]
    if Q>=2:
        witness.append((start(Q+1,0),K*Q+1,{Q+1}))
        for j in range(1,Q):
            Bj=M-1-b*K*j
            B=Bj-Bj%k
            assert B>=0 and (M-1-B)//b==K*j
            q=B//k+j+2
            witness.append((start(q,B),K*j+2,{2,j+2}))
        witness.append((start(Q+2,0),K*Q+2,{2,Q+2}))
    X=max(2*c+2*m,max((x for x,_,_ in witness),default=0));N=K*Q+3
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):
        mem[x]=any(mem[x-j] for j in range(m,min(x,m+k)+1))
    assert all(mem[c:]) and not mem[s]
    H=[0]*(X+1);at=[[] for _ in range(N+1)];rays={}
    for x in range(1,X+1):
        if not mem[x]:continue
        q,B=coords(x);A=k*q-B
        assert A>=0
        h=0
        while x+(h+1)*s<c and mem[x+(h+1)*s]:h+=1
        H[x]=INF if x+(h+1)*s>=c else h
        assert H[x]==(INF if A>=d*((M-1-B)//b) else A//d)
        if H[x]<1:continue
        at[1].append(x);D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:D=max(D,min(INF,H[y]+H[x-y]))
            if D>=H[x]:break
        if H[x]>D:
            if H[x]==INF:rays[x]=D+1
            else:assert q==1 and H[x]<=K
            for h in range(D+1,min(H[x],N)+1):at[h].append(x)
        if H[x]==INF:assert q>=Q
        if q==1:assert D==1
    assert rays[start(Q,0)]==(K*Q+1 if Q>=2 else 2)
    ls=[[0]*(X+1) for _ in range(N+1)];ls[0][0]=1
    for h in range(1,N+1):
        for hh in range(1,h+1):
            old=ls[h-hh];row=ls[h]
            for x in at[hh]:
                for y in range(x,X+1):row[y]|=old[y-x]<<1
    for x,h,Ls in witness:
        actual={j for j in range(h+1) if ls[h][x]>>j&1}
        assert (actual==Ls if len(Ls)==1 else set(Ls)<=actual and not any(min(Ls)<j<max(Ls) for j in actual)),(m,k,s,rev,x,h,Ls,actual)
    mu=0;gaps=set()
    for h in range(1,N+1):
        for x,v in enumerate(ls[h]):
            if not v:continue
            p=v&-v;mu=max(mu,p.bit_length()-1);v-=p
            while v:
                z=v&-v;gaps.add(z.bit_length()-p.bit_length());p=z;v-=z
    assert mu==Q+1 and gaps==set(range(1,Q+1)),(m,k,s,rev,t,K,Q,mu,gaps)
    return X*N,rev,Q,Q>=2 and rev and t==3 and k*(Q+2)>=W

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=24);p.add_argument('--min-k',type=int,default=2);a=p.parse_args()
    count=cells=rev=nontrivial=boundary=0;maxQ=0
    for m in range(3,a.max_m+1):
        for k in range(a.min_k,m):
            w=m+k
            for b in range(1,m):
                for u in range((b-1)//k+1):
                    d=b-k*u;t=(m-1)//b;t2=(w-1)//(w-d)
                    M,W,beta,delta=(w,m,w-d,m-b) if t2>t else (m,w,b,d)
                    if max(t,t2)<2 or k%delta or delta==k or beta==delta:continue
                    n,v,Q,bd=calc(m,k,u,b);count+=1;cells+=n;rev+=v;nontrivial+=Q>=2;boundary+=bd;maxQ=max(maxQ,Q)
        print(m,count,cells,rev,nontrivial,boundary,maxQ,flush=True)
    print('PASS',count,cells,rev,nontrivial,boundary,maxQ)
