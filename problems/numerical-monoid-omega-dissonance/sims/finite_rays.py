#!/usr/bin/env python3
"""Finite-ray calculation of omega-primality and the exact dissonance point."""
from heapq import heappush, heappop
from math import gcd,lcm
from functools import reduce
from collections import defaultdict

def apery(G,b):
    ds=[float('inf')]*b; ds[0]=0; q=[(0,0)]
    while q:
        d,r=heappop(q)
        if ds[r]!=d: continue
        for g in G:
            nr=(r+g)%b; nd=d+g
            if nd<ds[nr]: ds[nr]=nd; heappush(q,(nd,nr))
    return ds

def min_generators(G):
    G=sorted(set(G)); assert G and G[0]>0 and reduce(gcd,G)==1
    out=[]
    for g in G:
        if out:
            can=[False]*(g+1); can[0]=True
            for i in range(1,g+1):
                can[i]=any(i>=a and can[i-a] for a in out)
            if can[g]: continue
        out.append(g)
    return out

def rays(G):
    """Returns a compressed finite set of (b,H,C) length-rays, with no target enumeration.
    May keep some non-maximal rays; every ray corresponds to genuine bullets.
    """
    G=min_generators(G); a=G[0]; Ap=apery(G,a)
    Y=set().union(*(set(apery(G,b)) for b in G))
    groups=defaultdict(list)
    for y in Y:
        A=tuple(g for g in G if y-g<Ap[(y-g)%a]); b=A[0]
        groups[A].append(y)
    out=defaultdict(list)
    for A,ys in groups.items():
        b=A[0]; Wmax=(b-1)*A[-1]
        dp=[-1]*(Wmax+1); dp[0]=0
        for w in range(1,Wmax+1):
            dp[w]=max((dp[w-g]+1 for g in A[1:] if w>=g and dp[w-g]>=0),default=-1)
        for w,L in enumerate(dp):
            if L<0: continue
            for y in ys:
                H=w-y; C=b*L-H
                out[b,H%b].append((H,C))
    R=[]
    for (b,r),xs in out.items():
        c=float('-inf')
        for h,v in sorted(set(xs),key=lambda hv:(hv[0],-hv[1])):
            if v>c: R.append((b,h,v)); c=v
    return G,Ap,R

def exact_dissonance(G, return_details=False):
    G,Ap,R=rays(G); a=G[0]
    H=[None]*a; C=[None]*a
    for b,h,c in R:
        if b!=a: continue
        r=h%a
        if C[r] is None or c>C[r] or c==C[r] and h<H[r]: C[r]=c; H[r]=h
    assert None not in H
    E=[set() for _ in range(a)]; upper=[]
    for b,h,c in R:
        if b==a: continue
        d=gcd(a,b); period=lcm(a,b); ap=a//d; bp=b//d
        for r in range(h%d,a,d):
            t=0 if bp==1 else ((h-r)//d*pow(ap,-1,bp))%bp
            x0=(r+a*t)%period
            lo=max(Ap[r],h); delta=a*c-b*C[r]
            x=x0+period*((((delta-1)//(b-a))-x0)//period)
            if x>=lo: upper.append(x)
            if delta%(b-a)==0:
                e=delta//(b-a)
                if e>=lo and e%period==x0:E[r].add(e)
    lower=[]
    for r in range(a):
        x=r+a*((H[r]-1-r)//a)
        while x>=Ap[r] and x in E[r]:x-=a
        if x>=Ap[r]:lower.append(x)
    ans=max(upper+lower,default=None)
    return (ans,G,Ap,R,H,C,upper,lower) if return_details else ans

def check(G):
    ans,G,Ap,R,H,C,up,low=exact_dissonance(G,True);a=G[0]
    F=max(Ap)-a
    bound=max(max(H),0) if len(G)==1 else max(max(H), ((F+G[1])*a)//(G[1]-a)+a+1, 0)
    Y=set().union(*(set(apery(G,b)) for b in G)); direct=[-1]*(bound+max(Y)+1)
    # Direct independent DP using each allowed alphabet, then direct evaluate all targets.
    for y in Y:
        A=[g for g in G if y-g<Ap[(y-g)%a]]
        dp=[-1]*(bound+y+1);dp[0]=0
        for w in range(1,bound+y+1):
            dp[w]=max((dp[w-g]+1 for g in A if w>=g and dp[w-g]>=0),default=-1)
        for x in range(bound+1):direct[x]=max(direct[x],dp[x+y])
    exceptions=[]
    for x in range(bound+1):
        if x<Ap[x%a]:continue
        ray=max((x+c)//b for b,h,c in R if x>=h and (x-h)%b==0)
        assert ray==direct[x],(G,x,ray,direct[x])
        if direct[x]!=(x+C[x%a])//a:exceptions.append(x)
    want=max(exceptions,default=None)
    assert want==ans,(G,ans,want)
    return ans,len(R),bound

if __name__=='__main__':
    import itertools,time
    examples=[[6,9,20],[10,12,15],[10,12,15,16,17],[10,12,13,14,15,16,17,18,19,21],[100,121,142,163,284],[10,11,15],[11,13,15],[1]]
    for G in examples:
        st=time.monotonic();ans=exact_dissonance(G,True); print(G,'D=',ans[0],'rays=',len(ans[3]),'seconds=',round(time.monotonic()-st,3),flush=True)
    ct=0; total=0
    for k in (2,3,4):
        for G in itertools.combinations(range(2,14),k):
            if reduce(gcd,G)!=1 or len(min_generators(G))!=k:continue
            d,r,b=check(G); ct+=1;total+=b+1
    print('PASS',ct,'minimal generating sets; target indices',total,flush=True)
