#!/usr/bin/env python3
"""Independent exact enumeration and recurrence/lattice regression. Python >=3.10."""
from itertools import permutations, product
from collections import defaultdict
import sys

def pinnacle(w):
    return tuple(w[i] for i in range(1,len(w)-1) if w[i-1]<w[i]>w[i+1])

def code(w):
    out=[0]*len(w); mask=0
    for x in w:
        out[x-1]=(mask&((1<<(x-1))-1)).bit_count(); mask|=1<<(x-1)
    return tuple(out)

def decode(v):
    w=[]
    for i,x in enumerate(v,1):
        assert 0<=x<i
        w.insert(x,i)
    return tuple(w)

def count(n,s):
    k=len(s)
    if n==0: return int(not s)
    if any(x<1 or x>n for x in s) or len(set(s))!=k: return 0
    p=set(s); gaps=[min(a,b) for a,b in zip((n+1,)+s,s+(n+1,))]
    dp=[0]*(k+2);dp[0]=1
    for j in range(n,0,-1):
        if j in p:continue
        h=sum(x>j for x in p);d=sum(x>j for x in gaps)
        nxt=[0]*(k+2)
        for t,w in enumerate(dp):
            if not w:continue
            if 1+h>t:nxt[t]+=2*(1+h-t)*w
            if t<k+1 and d>t:nxt[t+1]+=(d-t)*w
        dp=nxt
    return dp[k+1]

def join(p,q):
    assert len(p)==len(q)
    n=len(p);r=[0]*n;a=r[-1]=max(p[-1],q[-1])
    for i in range(n-1,0,-1):
        z=max(p[i-1],q[i-1]);j=min(x for x in (0,a-1,a,i-1) if 0<=x<i and x>=z and ((x<a and x in (0,a-1)) or (x>=a and x in (a,i-1))))
        r[i-1]=j;a-=j<a
    return tuple(r)

def reverse(v):return tuple(i-x for i,x in enumerate(v))
def meet(p,q):return reverse(join(reverse(p),reverse(q)))

def check_joins(P):
    P=sorted(P,key=lambda x:(sum(x),x));idx={p:i for i,p in enumerate(P)}
    N=len(P);A=(1<<N)-1;k=len(P[0]);masks=[[0]*(i+1) for i in range(k)]
    for i,p in enumerate(P):
        for j,x in enumerate(p): masks[j][x]|=1<<i
    for m in masks:
        for x in range(len(m)-2,-1,-1):m[x]|=m[x+1]
    U=[]
    for p in P:
        u=A
        for j,x in enumerate(p):u&=masks[j][x]
        U.append(u)
    for i,p in enumerate(P):
        for j,q in enumerate(P):
            r=join(p,q);assert r in idx
            inter=U[i]&U[j]
            assert U[idx[r]]==inter
    return N*N

def main(N=9):
    nf=0;np=0;nj=0
    for n in range(N+1):
        F=defaultdict(list)
        for w in permutations(range(1,n+1)):F[pinnacle(w)].append(code(w));np+=1
        for k in range(max(0,(n-1)//2)+1):
            for s in permutations(range(1,n+1),k):
                assert count(n,s)==len(F.get(s,())),(n,s,count(n,s),len(F.get(s,())))
                nf+=1
        if 3<=n<=7:nj+=check_joins(F[(n,)])
        print(n,len(F),'fibres',flush=True)
    p=(0,0,0,2,2);q=(0,0,0,0,2);r=(0,0,0,3,1)
    assert meet(p,join(q,r))==(0,0,0,2,2)
    assert join(meet(p,q),meet(p,r))==(0,0,0,1,2)
    p=(0,0,0,1,0,1,3);q=(0,0,0,0,0,1,5)
    u=(0,0,0,1,0,2,5);v=(0,0,0,1,1,1,5)
    assert all(pinnacle(decode(x))==(6,7) for x in (p,q,u,v))
    assert tuple(map(max,zip(p,q)))==tuple(map(min,zip(u,v)))==(0,0,0,1,0,1,5)
    assert pinnacle(decode((0,0,0,1,0,1,5)))!=(6,7)
    print('PASS permutations',np,'ordered-word count checks',nf,'one-peak joins',nj)

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 9)
