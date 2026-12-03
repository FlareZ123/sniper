#!/usr/bin/env python3
"""Exact diagnostics for separated-port triangle gluing. Standard library only."""
from functools import lru_cache
from itertools import product, combinations
from random import Random
from math import prod
from fractions import Fraction as F

D=12

def calc(x,y,removed=0,noneligible=0,eligible=0):
    n=len(y); allmask=(1<<n)-1
    assert len(x)==n and all(len(r)==n for r in x)
    assert not (removed&(noneligible|eligible) or noneligible&eligible)
    assert all(0<=y[i] and y[i]+sum(x[i])<=D for i in range(n))
    nb=[sum(1<<j for j in range(n) if x[i][j]) for i in range(n)]
    def bits(m):
        while m:
            b=m&-m;yield b.bit_length()-1;m^=b
    def subs(m):
        s=m
        while s:yield s;s=(s-1)&m
    @lru_cache(None)
    def f(m):
        if not m:return 1
        i=(m&-m).bit_length()-1; bi=1<<i; rest=m^bi
        ans=0 if eligible&bi else y[i]*f(rest)
        for j in bits(nb[i]&rest):
            bj=1<<j
            if not (noneligible&(bi|bj)):
                ans+=D*x[i][j]*f(rest^bj)
            if not(noneligible&bj or eligible&bi):
                for S in subs(nb[j]&rest&~bj&~eligible):
                    ans+=D*x[i][j]*prod(x[j][k] for k in bits(S))*f(rest^bj^S)
        if not noneligible&bi:
            for S in subs(nb[i]&rest&~eligible):
                if S.bit_count()>=2:
                    ans+=D*prod(x[i][j] for j in bits(S))*f(rest^S)
        return ans
    return f(allmask^removed)

def mat(n,edges,rng,cap=None):
    a=[[0]*n for _ in range(n)]; rem=[D]*n if cap is None else list(cap)
    edges=list(edges); rng.shuffle(edges)
    for i,j in edges:
        w=rng.randint(0,min(rem[i],rem[j]));a[i][j]=a[j][i]=w;rem[i]-=w;rem[j]-=w
    return a,rem

def tensor(H,y,ports):
    t={}
    for S in product(range(3),repeat=len(ports)): # D, N, E
        masks=[sum(1<<ports[i] for i,s in enumerate(S) if s==k) for k in range(3)]
        t[S]=D**masks[0].bit_count()*calc(H,y,*masks)
    return t

def transform(t,a):
    k=len(a)
    for i in range(k):
        new={}
        for others in product(range(3),repeat=k-1):
            idx=lambda q:others[:i]+(q,)+others[i:]
            d,n,e=[t[idx(q)] for q in range(3)]
            aa=(D-a[i])*d-D*n
            new[idx(0)]=D*n;new[idx(1)]=aa;new[idx(2)]=D*e-aa
        t=new
    return t

def check(H,yH,K,yK,ports,a):
    n,m=len(H),len(K);r=len(a)
    h=[*yH]
    for u,w in zip(ports,a):h[u]+=w
    G=[[0]*(n+m) for _ in range(n+m)]
    for i in range(n):G[i][:n]=H[i]
    for i in range(m):G[n+i][n:]=K[i]
    for i,(u,w) in enumerate(zip(ports,a)):G[u][n+i]=G[n+i][u]=w
    L=[[0]*(m+r) for _ in range(m+r)]
    for i in range(m):L[i][:m]=K[i]
    for i,w in enumerate(a):L[i][m+i]=L[m+i][i]=w
    W_H=calc(H,h);W_G=calc(G,yH+yK);W_L=calc(L,yK+[D-w for w in a])
    t=transform(tensor(H,yH,ports),a)
    return min(t.values()), W_G*D**r-W_H*W_L

def cases():
    rng=Random(3502177); total=0
    # center, three vertices per arm, endpoints have distance six
    for arms in (2,3,4):
        n=1+3*arms; ports=[3*i+3 for i in range(arms)]
        E=[(0,3*i+1) for i in range(arms)]+[(3*i+1,3*i+2) for i in range(arms)]+[(3*i+2,3*i+3) for i in range(arms)]
        for rep in range(30):
            a=[rng.randint(0,D) for _ in ports];cap=[D]*n
            for u,w in zip(ports,a):cap[u]-=w
            H,yH=mat(n,E,rng,cap)
            m=max(3,arms);K,yK=mat(m,combinations(range(m),2),rng,[D-w for w in a]+[D]*(m-arms))
            co,gap=check(H,yH,K,yK,ports,a)
            assert co>=0 and gap>=0,(arms,rep,co,gap)
            total+=1
    # a two-port path of arbitrary length plus branches at each end
    for length in (6,7,8):
        n=length+3; ports=[0,length];E=[(i,i+1) for i in range(length)]+[(0,length+1),(length,length+2)]
        for rep in range(30):
            a=[rng.randint(0,D) for _ in ports];cap=[D]*n
            for u,w in zip(ports,a):cap[u]-=w
            H,yH=mat(n,E,rng,cap);K,yK=mat(3,combinations(range(3),2),rng,[D-w for w in a]+[D])
            co,gap=check(H,yH,K,yK,ports,a)
            assert co>=0 and gap>=0,(length,rep,co,gap)
            total+=1
    print('PASS',total,'exact separated-port tensors and gluing inequalities')

def local_polynomial():
    rng=Random(353500);count=0
    for k in range(4):
        for rep in range(200):
            a=[rng.randint(0,D) for _ in range(k)]+[0]*(3-k)
            K,yK=mat(3,combinations(range(3),2),rng,[D-w for w in a])
            L=[[0]*(3+k) for _ in range(3+k)]
            for i in range(3): L[i][:3]=K[i]
            for i in range(k): L[i][3+i]=L[3+i][i]=a[i]
            aa=[F(w,D) for w in a];r=[1-w for w in aa]
            x=[[F(w,D) for w in row] for row in K]
            b=[aa[i]+r[i]*F(yK[i],D) for i in range(3)]
            value=prod(b)+sum(x[i][j]*(1-aa[i]*aa[j])*b[3-i-j] for i,j in combinations(range(3),2))
            value+=sum(x[i][(i+1)%3]*x[i][(i+2)%3]*r[(i+1)%3]*r[(i+2)%3] for i in range(3))
            assert value==F(calc(L,yK+[D-w for w in a[:k]]),D**(3+k))
            count+=1
    p=F(19,30);P=F(121,1600);T=F(121,640)
    assert P>p**6 and P**7>p**40 and T>p**4 and T*P**3>p**21
    print('PASS',count,'exact local polynomial comparisons and rate constants')

if __name__=='__main__':
    cases();local_polynomial()
