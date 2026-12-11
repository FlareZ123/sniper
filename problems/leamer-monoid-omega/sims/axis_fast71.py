#!/usr/bin/env python3
"""Target-independent integer-operation algorithm for literal axis-inclusive omega.
Uses AxisLeamer height table and slow exact DP as separate reference.
"""
from axis_omega71 import AxisLeamer

INF = None

def intervals(S, p, u, v):
    def height(x):
        if x < 0: return -1
        if x >= S.c: return INF
        return S.h[x]
    h,hd=height(p),height(u-p)
    if h == -1: return (None,None)
    low=None
    if hd is not INF:
        cap=v-hd-1
        if h is not INF:cap=min(cap,h)
        if cap>=0:low=(0,cap)
    high=(v+1,h) if h is INF or h>=v+1 else None
    return low,high

def plus_upper(x,y):
    return INF if x is INF or y is INF else x+y

def scale_upper(x,k):
    return 0 if k==0 else INF if x is INF else x*k

def contains(t,lo,hi):
    return lo<=t and (hi is INF or t<=hi)

def ceildiv(x,y):
    assert y>0
    return -((-x)//y)

def defaults_feasible(N,T,A,B,low,high):
    if N==0:return contains(T,A,B)
    if low is None and high is None:return False
    if low is None:
        return contains(T,A+N*high[0],plus_upper(B,scale_upper(high[1],N)))
    if high is None:
        return contains(T,A+N*low[0],plus_upper(B,scale_upper(low[1],N)))
    assert low[0]==0 and low[1]<high[0]
    tmax=min(N,(T-A)//high[0])
    if tmax<0:return False
    # Upper height is monotone in t (high[1] > low[1], or infinity).
    # Therefore the largest t allowed by lower bound is the best choice.
    return contains(T,A+tmax*high[0],plus_upper(B,plus_upper(scale_upper(low[1],N-tmax),scale_upper(high[1],tmax))))

def feasible(S,L,x,n,delta,u,v):
    low,high=intervals(S,S.a,u,v)
    if low is None and high is None and L>delta:return False
    # States (total excess e, exceptional count k, critical count t)
    # have a common lower height t*(v+1). Keep only largest upper height.
    # Each positive increment increases e, so no cycles. None is +infinity;
    # missing state means unreachable. Saturate at target height, since larger
    # upper capacity cannot improve feasibility.
    T=n+v
    options=[]
    for d in range(1,delta+1):
        for crit,I in enumerate(intervals(S,S.a+d,u,v)):
            if I is not None:
                options.append((d,crit,T if I[1] is INF else min(T,I[1])))
    dp=[{} for _ in range(delta+1)]
    dp[0][(0,0)]=0
    for e in range(delta+1):
        for (k,t),B in dp[e].items():
            if e==delta:
                if defaults_feasible(L-k,T,t*(v+1),B,low,high):return True
                continue
            if k==L:continue
            for d,crit,cap in options:
                if e+d>delta:break
                t1=t+crit
                if t1*(v+1)>T:continue
                key=(k+1,t1)
                B1=min(T,B+cap)
                if B1>dp[e+d].get(key,-1):dp[e+d][key]=B1
    return False

def omega_fast(S,x,n):
    assert (x,n)!=(0,0) and S.member(x,n)
    b=max(1,n);U=max(n,1+(x+S.F)//S.a)
    if U==b:return b
    D=ceildiv(S.j,S.a)
    ell=x//S.a
    K=S.a-1+S.F+S.a*D
    for L in range(U,max(b+1,ell-D+1)-1,-1):
        B=x+S.F-S.a*(L-1)
        assert 0<=B<=K
        for delta in range(max(2*B,B+S.c-S.a)+1):
            u=S.a*L+delta-x
            if u<0:continue
            for v in range(2*S.H+3):
                if S.member(u,v) and feasible(S,L,x,n,delta,u,v):return L
    return b

if __name__=='__main__':
    import random
    random.seed(71004)
    ncheck=0
    for gs,s in [([2,3],1),([3,4],1),([3,5],2),([4,5,7],2),([4,5,6],1),([4,7],1),([5,6,9],2),([5,7],1),([5,7],2),([6,7,10],1),([7,9,10],3)]:
        S=AxisLeamer(gs,s)
        # Reference grows polynomially in numeric coordinates; use small targets.
        targets=[(x,n) for x in range(1,13) for n in range(0,5) if S.member(x,n)]
        random.shuffle(targets)
        for x,n in targets[:18]:
            a=omega_fast(S,x,n);b=S.omega(x,n)
            assert a==b,(gs,s,x,n,a,b)
            ncheck+=1
        print(gs,s,'PASS',min(18,len(targets)),flush=True)
    print(ncheck,'slow exact DP comparisons PASS',flush=True)
    for gs,s in [([2,3],1),([3,4],1),([4,7],1),([5,7],2)]:
        S=AxisLeamer(gs,s)
        for X,N in [(10**12,10**11),(10**12,10**12),(10**12,1),(10**12,0),(10,10**12)]:
            if S.member(X,N):
                w=omega_fast(S,X,N)
                assert max(1,N,1+(X-S.j)//S.a)<=w<=max(N,1+(X+S.F)//S.a)
                print('large',gs,s,X,N,w,flush=True)
