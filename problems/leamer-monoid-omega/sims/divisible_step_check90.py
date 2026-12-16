#!/usr/bin/env python3
"""Literal independent checker for interval width divisible by the gap step."""
from argparse import ArgumentParser
INF=10**9


def check(m,k,b):
    K=k//b; tau=(m-1)//b; r0=(m-1)%b; Q=(tau+K-1)//K
    mixed=tau%K==0 and r0>0
    if Q==1:witness=[(3*m,3,{2,3})]
    else:
        witness=[((Q+1)*m,K*Q+1,{Q+1})]
        if K>=2:
            witness += [((Q+2)*m,K*j+2,{2,j+2}) for j in range(1,Q+1)]
        else:
            witness += [((Q+2)*m+b*(Q-j),j+2,{2,j+2}) for j in range(1,Q+1)]
    c=m*((m-2)//k+1);X=max(2*c,max(x for x,_,_ in witness));N=max(2*K*Q+2,max(h for _,h,_ in witness))
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):
        mem[x]=any(mem[x-g] for g in range(m,min(x,m+k)+1))
    assert all(mem[c:]) and not mem[b]
    H=[0]*(X+1);at=[[] for _ in range(N+1)];rays={}
    for x in range(1,X+1):
        if not mem[x]:continue
        q,B=divmod(x,m);r=B%b
        j=0
        while x+(j+1)*b<c and mem[x+(j+1)*b]:j+=1
        H[x]=INF if x+(j+1)*b>=c else j
        Qr=(tau+(1<=r<=r0)+K-1)//K
        expect=INF if q>=Qr else K*q-(B+b-1)//b
        assert H[x]==expect,(m,k,b,x,H[x],expect)
        if H[x]<1:continue
        at[1].append(x)
        D=1
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:D=max(D,min(INF,H[y]+H[x-y]))
            if D>=H[x]:break
        if H[x]>D:
            if H[x]==INF:rays[x]=D+1
            for h in range(D+1,min(H[x],N)+1):at[h].append(x)
        if Q>=2:
            if H[x]<INF:assert (H[x]>D)==(q==1 and H[x]>=2)
            else:
                ray=(q==Q or (q==Q+1 and K==1 and mixed and 1<=r<=r0))
                assert rays.get(x)==(max(2,K*q-(B+b-1)//b+1) if ray else None),(m,k,b,x,q,B,r,Q,ray,D,H[x])
    ls=[[0]*(X+1) for _ in range(N+1)];ls[0][0]=1
    for h in range(1,N+1):
        for t in range(1,h+1):
            old=ls[h-t];row=ls[h]
            for x in at[t]:
                for y in range(x,X+1):row[y]|=old[y-x]<<1
    def literal(x,h):return {j for j in range(h+1) if ls[h][x]>>j&1}
    for x,h,expected in witness:assert {j for j in literal(x,h) if j<=max(expected)}==expected,(m,k,b,x,h,literal(x,h),expected)
    mu=0;gaps=set()
    for h in range(1,N+1):
        for x,v in enumerate(ls[h]):
            if not v:continue
            p=v&-v;mu=max(mu,p.bit_length()-1);v-=p
            while v:
                q=v&-v;gaps.add(q.bit_length()-p.bit_length());p=q;v-=q
    assert mu==Q+1 and gaps==set(range(1,Q+1)),(m,k,b,Q,mu,gaps)
    return X*N,mixed

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=22);a=p.parse_args()
    cases=cells=mixed=0
    for m in range(2,a.max_m+1):
        for k in range(1,m):
            for b in range(1,k+1):
                if k%b:continue
                n,mm=check(m,k,b);cases+=1;cells+=n;mixed+=mm
        print(m,cases,cells,mixed,flush=True)
    print('PASS',cases,cells,mixed)
