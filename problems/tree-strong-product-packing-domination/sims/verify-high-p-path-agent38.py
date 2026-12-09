#!/usr/bin/env python3
"""Exact high-p path x double-spider formula and independent schedule DP."""
from itertools import product


def ceildiv(x,y):
    return -(-x//y)


def formula(n,d,p,s):
    L,Q=2*d+1,p+1
    D=L-Q
    assert Q>=3*D+1 and D>=1
    m=ceildiv(n,L)
    H=(n-1)//Q+1
    if s==1:
        return 2*m
    maxK=2*(H-m)
    INF=10**30
    end=lambda k: ceildiv(L*k-d-D,D)
    mid=lambda k: ceildiv(L*k-2*D,D)
    certificates=[]
    prev=[INF]*(maxK+1)
    for k in range(1,maxK+1):
        prev[k]=end(k)
    for q in range(2,maxK+1):
        for K in range(q,maxK+1):
            v=min(prev[K-j]+end(j) for j in range(1,K-q+2))
            if v<INF:
                certificates.append((K,q,q-1+v))
        prev=[min((prev[K-j]+mid(j) for j in range(1,K-q+2)),default=INF)
              if K>=q else INF for K in range(maxK+1)]
    ans=m*(s+1)
    for h in range(m,H+1):
        delta=h*L-n
        K=delta//L
        for k,q,gaps in certificates:
            if k>K and gaps<=h-1 and L*k-(q-1)*D<=delta:
                K=k
        assert K<=2*(h-m)
        ans=min(ans,(s+1)*h-s*K)
        if D==1:
            assert K==max(0,(delta-1)//Q),(n,d,p,h,K,delta)
    return ans


def schedule_dp(n,d,p,s):
    L,Q=2*d+1,p+1
    actions=[(a,b,int(a==2 or b==2),(s if a==1 else int(a==2))+(s if b==1 else int(b==2)))
             for a,b in product(range(3),repeat=2) if not a==b==2]
    dp={(-1,-1,-1):0}
    for x in range(n):
        nxt={}
        for state,cost in dp.items():
            for a,b,h,price in actions:
                new=[]
                for last,chosen in zip(state,(a,b,h)):
                    if chosen:
                        if (last==-1 and x>d) or (last!=-1 and not Q<=x-last<=L):
                            break
                        new.append(x)
                    else:
                        if last==-1:
                            if x>=d: break
                        elif last<n-1-d and x-last>=L:
                            break
                        new.append(last)
                if len(new)==3:
                    ns=tuple(new)
                    if cost+price<nxt.get(ns,10**30):
                        nxt[ns]=cost+price
        dp=nxt
    return min(cost for st,cost in dp.items() if min(st)>=0 and min(st)>=n-1-d)


def ratio_check(d,p,s,nmax):
    L,Q=2*d+1,p+1
    D=L-Q
    m0=2*ceildiv(Q-d,D)+1
    assert m0>=ceildiv(Q+1,D) and m0%2
    for n in range(1,nmax+1):
        m=ceildiv(n,L)
        val=formula(n,d,p,s)
        assert (m*(s+1)-val)*m0 <= m*(s-1),(n,d,p,s,val)
    n=m0*L-Q
    assert formula(n,d,p,s)==m0*(s+1)-(s-1),(d,p,s,n)


if __name__=='__main__':
    tests=0
    for d in range(2,9):
        for p in range((3*d-1)//2+1,2*d):
            for n in range(1, min(70, 5*(2*d+1))+1):
                for s in (2,4):
                    a,b=formula(n,d,p,s),schedule_dp(n,d,p,s)
                    assert a==b,(n,d,p,s,a,b)
                    tests+=1
    print(tests,'formula/schedule-DP comparisons passed',flush=True)
    count=0
    for d in range(2,13):
        for p in range((3*d-1)//2+1,2*d):
            for s in (2,5,20):
                ratio_check(d,p,s,100)
                count+=100
    print(count,'sharp-ratio regressions passed',flush=True)
