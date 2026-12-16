#!/usr/bin/env python3
"""Exact high-p path x double-spider formula; compare independent direct schedules.
All algorithms use only the Python standard library. Agent15, 2026-12-13.
"""
from itertools import product
import random


def ceildiv(x,y):
    return -(-x//y)


def parameters(n,d,p):
    L,Q=2*d+1,p+1
    D=L-Q
    assert n>=1 and D>=1 and d>=2*D
    m,H=ceildiv(n,L),(n-1)//Q+1
    A,B=ceildiv(Q,D),d//D
    assert A in (2*B,2*B+1)
    return L,Q,D,m,H,A,B


def savings(n,d,p,h):
    L,Q,D,m,H,A,B=parameters(n,d,p)
    assert m<=h<=H
    slack=h*L-n
    return max(0,min((slack-D)//Q,(h+2*A-2-2*B)//A))


def optimal(n,d,p,s,details=False):
    """O(log n) arithmetic operations; returns cost and optional witness h,K."""
    L,Q,D,m,H,A,B=parameters(n,d,p)
    assert s>=1
    if s==1:
        return (2*m,m,0) if details else 2*m
    delta=m*L-n
    R=H-m
    C0=m+2*A-2-2*B
    def r(J):return 1+ceildiv(J*Q-delta,D)
    def good(J):
        u=r(J)
        return u<=R and (A-1)*u+A*J<=C0
    Jmax=max(0,(delta+(R-1)*D)//Q)
    lo,hi=0,Jmax+1
    while lo+1<hi:
        mid=(lo+hi)//2
        if good(mid):lo=mid
        else:hi=mid
    if lo==0:
        return (m*(s+1),m,0) if details else m*(s+1)
    J=lo if s>=A else 1
    h=m+r(J)
    gain=s*J-r(J)
    if gain<=0:
        return (m*(s+1),m,0) if details else m*(s+1)
    K=savings(n,d,p,h)
    assert K==r(J)+J
    ans=m*(s+1)-gain
    return (ans,h,K) if details else ans


def original_run_dp(n,d,p,h):
    """Independent optimization over every positive run composition."""
    L,Q,D,m,H,A,B=parameters(n,d,p)
    delta=h*L-n
    best=delta//L
    Kmax=2*(h-m)
    end=lambda k:ceildiv(L*k-d-D,D)
    mid=lambda k:ceildiv(L*k-2*D,D)
    inf=10**100
    prev=[inf]+[end(k) for k in range(1,Kmax+1)]
    for q in range(2,Kmax+1):
        for K in range(q,Kmax+1):
            v=min(prev[K-j]+end(j) for j in range(1,K-q+2))
            if v+q-1<=h-1 and L*K-(q-1)*D<=delta:
                best=max(best,K)
        prev=[min((prev[K-j]+mid(j) for j in range(1,K-q+2)),default=inf)
              if K>=q else inf for K in range(Kmax+1)]
    return best


def direct_schedule(n,d,p,s,t=None):
    """Direct A,B,hub-union automaton, no slack/run identities."""
    if t is None:t=s
    L,Q=2*d+1,p+1
    actions=[(a,b,int(a==2 or b==2),(s if a==1 else int(a==2))+(t if b==1 else int(b==2)))
             for a,b in product(range(3),repeat=2) if not a==b==2]
    dp={(-1,-1,-1):0}
    for x in range(n):
        nxt={}
        for state,cost in dp.items():
            for a,b,h,price in actions:
                new=[]
                for last,chosen in zip(state,(a,b,h)):
                    if chosen:
                        if (last==-1 and x>d) or (last!=-1 and not Q<=x-last<=L):break
                        new.append(x)
                    else:
                        if last==-1:
                            if x>=d:break
                        elif last<n-1-d and x-last>=L:break
                        new.append(last)
                if len(new)==3:
                    ns=tuple(new)
                    if cost+price<nxt.get(ns,10**100):nxt[ns]=cost+price
        dp=nxt
    return min(cost for st,cost in dp.items() if min(st)>=0 and min(st)>=n-1-d)


def asymmetric(n,d,p,s,t):
    """Exact weighted monochromatic-run DP for s,t>=2; no schedule enumeration."""
    assert s>=2 and t>=2
    L,Q,D,m,H,A,B=parameters(n,d,p)
    ans=m*(1+min(s,t))
    for h in range(m,H+1):
        target=h*L-n
        rows=[{} for _ in range(h+1)]
        for l in range(min(d,target)+1):
            for color in (0,1):rows[0][(l,l,color)]=0
        for i in range(h):
            for (spent,left,color),cost in rows[i].items():
                w=t if color else s
                for length in range(1,h-i+1):
                    end=(i+length==h)
                    limit=d if end else D
                    for right in range(min(limit,target-spent)+1):
                        lo=0
                        hi=min((length-1)*D,target-spent-right)
                        if end:lo=target-spent-right
                        for inner in range(lo,hi+1):
                            score=(left+right+inner)//L
                            v=cost+(w+1)*length-w*score
                            if end:
                                ans=min(ans,v)
                            else:
                                key=spent+right+inner,right,1-color
                                if v<rows[i+length].get(key,10**100):
                                    rows[i+length][key]=v
    return ans


def main():
    c=0
    for d in range(2,27):
        for D in range(1,d//2+1):
            p=2*d-D
            for n in range(1,151):
                L,Q,D,m,H,A,B=parameters(n,d,p)
                for h in range(m,H+1):
                    assert savings(n,d,p,h)==original_run_dp(n,d,p,h),(n,d,p,h)
                    c+=1
    print('independent run-composition comparisons',c,flush=True)
    rng=random.Random(15)
    for i in range(20000):
        d=rng.randrange(2,101);D=rng.randrange(1,d//2+1);p=2*d-D
        n=rng.randrange(1,10000);s=rng.randrange(1,1000)
        L,Q,D,m,H,A,B=parameters(n,d,p)
        direct=2*m if s==1 else min((s+1)*h-s*savings(n,d,p,h) for h in range(m,H+1))
        assert optimal(n,d,p,s)==direct,(n,d,p,s,optimal(n,d,p,s),direct)
    print('seeded long integer optimum comparisons 20000',flush=True)
    c=0
    for d in range(2,7):
        for D in range(1,d//2+1):
            p=2*d-D
            for n in list(range(1,21))+[2*d+1,4*d+1,6*d+1,8*d+1]:
                for s in (2,5):
                    x=optimal(n,d,p,s);y=direct_schedule(n,d,p,s)
                    assert x==y,(n,d,p,s,x,y)
                    c+=1
    print('direct schedule comparisons',c,flush=True)
    c=0
    for d in range(2,7):
        for D in range(1,d//2+1):
            p=2*d-D
            for n in list(range(1,16))+[2*d+1,4*d+1,6*d+1]:
                for s,t in ((2,3),(3,7),(8,2)):
                    x=asymmetric(n,d,p,s,t);y=direct_schedule(n,d,p,s,t)
                    assert x==y,(n,d,p,s,t,x,y)
                    c+=1
    print('asymmetric weighted DP vs direct schedules',c,flush=True)


if __name__=='__main__':main()
