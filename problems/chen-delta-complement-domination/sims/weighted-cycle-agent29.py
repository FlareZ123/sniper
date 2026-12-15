#!/usr/bin/env python3
"""Exact finite checks of the cycle-power weighted Roman obstruction."""
from fractions import Fraction as Q
from functools import lru_cache

def closed(x,t,a,b):
    l=max(0,a+b-t-1)
    return (Q(a-l,x+a)+Q(b-l,x+b)
            +sum((Q(1,x+a+j)+Q(1,x+b+j) for j in range(1,l+1)),Q(0)))

def max_closed(x,t):
    # Prefix sums give exact O(t^2) comparison, no roundoff.
    H=[Q(0)]
    for j in range(1,x+2*t+1):
        H.append(H[-1]+Q(1,j))
    return max(Q(a-l,x+a)+Q(b-l,x+b)
               +H[x+a+l]-H[x+a]+H[x+b+l]-H[x+b]
               for a in range(t+1) for b in range(t+1)
               for l in [max(0,a+b-t-1)])

def masks(n,t,comp=False):
    return [sum(1<<j for j in range(n) if i!=j and
                ((min((i-j)%n,(j-i)%n)<=t) != comp))
            for i in range(n)]

def direct_neighborhood(t,x):
    n=4*t+2
    adj=masks(n,t)
    N=[j for j in range(n) if adj[0]>>j&1]
    best=Q(0)
    for bits in range(1<<len(N)):
        z=sum(1<<j for i,j in enumerate(N) if bits>>i&1)
        value=sum((Q(1,x+1+(adj[j]&z).bit_count()) for j in N if z>>j&1),Q(0))
        best=max(best,value)
    assert best==max_closed(x,t),(t,x,best,max_closed(x,t))
    return 1<<len(N)

def exhaustive_no_saving(n,t,r,comp):
    # A hypothetical cheaper label has a zero. Rotate it to vertex 0.
    # Enumerate every zero support containing 0; then solve its remaining
    # positive extra-label constraints exactly by branching on an unmet zero.
    adj=masks(n,t,comp)
    full=(1<<n)-1
    visits=0
    for z in range(1,1<<n,2):
        p=full^z
        P=[i for i in range(n) if p>>i&1]
        Z=[i for i in range(n) if z>>i&1]
        budget=len(Z)-1
        neigh=[tuple(i for i,v in enumerate(P) if adj[u]>>v&1) for u in Z]
        needs=tuple(max(0,r-len(js)) for js in neigh)
        if any(d and (not js or d>budget) for d,js in zip(needs,neigh)):
            continue
        @lru_cache(None)
        def dfs(e):
            nonlocal visits
            visits+=1
            rest=budget-sum(e)
            missing=[max(0,d-sum(e[i] for i in js)) for d,js in zip(needs,neigh)]
            if not any(missing): return True
            if max(missing)>rest: return False
            choices=[(tuple(i for i in js if e[i]<r-1),need) for js,need in zip(neigh,missing) if need]
            if any(not js or sum(r-1-e[i] for i in js)<need for js,need in choices):return False
            js,need=min(choices,key=lambda a:(len(a[0]),-a[1]))
            for i in js:
                E=list(e);E[i]+=1
                if dfs(tuple(E)): return True
            return False
        assert not dfs((0,)*len(P)),(n,t,r,comp,z)
    return visits

def main():
    x=Q(601,1000); z=(2*x+1)/(x+1);y=(z-1)/(z+1)
    bound=(1-x)/(2*x+1)+2*(y+y**3/(3*(1-y*y)))
    assert bound==Q(40218396607,80442622836)<Q(1,2)
    count=0
    for t in range(1,65):
        r=(2601*t+1601+999)//1000
        x=r-2*t-1
        assert 1000*x>=601*(t+1)
        assert max_closed(x,t)<=1,(r,t,x)
        count+=(t+1)**2
    local=0
    for t in range(1,9):
        for x in range(1,t+2):
            local+=direct_neighborhood(t,x)
    states=0
    cases=[]
    for t in range(1,4):
        r=next(r for r in range(2*t+2,4*t+2) if max_closed(r-2*t-1,t)<=1)
        for rr in (r,r+1):
            n=rr+t
            for comp in (False,True):
                states+=exhaustive_no_saving(n,t,rr,comp)
                cases.append((n,t,rr,comp))
    print("PASS exact rational envelope",bound)
    print("PASS bounded coefficient pairs",count,"direct neighborhood subsets",local)
    print("PASS exact labeling cases",len(cases),"DFS states",states,"cases",cases)
if __name__=="__main__":main()
