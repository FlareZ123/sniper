#!/usr/bin/env python3
"""Exact threshold-reserve optimization by dyadic refinement dominance.

The theorem applies to all feasible integer profiles with positive residuals.
Finite diagnostics use both exhaustive marked paths and independent full-stock
subselection enumeration. Standard library only.
"""
from itertools import product
from random import Random
from odd_reserve76 import expand,greedy,high,lows,mass,feasible_profiles,random_profile,marked,exact_d


def dominates(X,Y):
    return mass(X)==mass(Y) and all(a>=b for a,b in zip(lows(X),lows(Y)))


def exact_threshold(W,d,trajectory=False):
    """Best refined stock with a free depth-K rank >= K-d, or None.

    At first binding depth, reserve a rank-(j-d) token, then extend the
    protected rank at every step. Uses O(K^2) arithmetic, O(K) stock.
    """
    K=len(W)
    assert 0<=d<=K
    G=P=[1];binding=False;hist=[]
    for j,w in enumerate(W,1):
        G=greedy(expand(G),w)
        if G is None or not any(G):return None
        a=max(0,j-d)
        if high(G)>=a:
            assert not binding
            P=G
        else:
            binding=True;X=expand(P)
            if not X[a]:return None
            X[a]-=1
            P=greedy(X,w)
            if P is None:return None
            P[a]+=1
            assert high(P)==a and dominates(G,P)
        if trajectory:hist.append(tuple(P))
    return (P,hist) if trajectory else P


def exact_optimal(W):
    """Binary search the upward interval of feasible b-count thresholds."""
    K=len(W)
    if exact_threshold(W,K) is None:return None
    lo,hi=0,K
    while lo<hi:
        m=(lo+hi)//2
        if exact_threshold(W,m) is None:lo=m+1
        else:hi=m
    return lo,exact_threshold(W,lo)


def marked_all(W):
    """All greedy stocks for explicitly reserved literal paths; no pruning."""
    E=[(0,[0])]
    for w in W:
        D=[]
        for a,C in E:
            for z in (0,1): # b,a
                X=expand(C);X[a+1-z]+=1
                Y=greedy(X,w)
                if Y is not None:D.append((a+z,Y))
        E=D
    F=[]
    for a,C in E:
        C=C[:];C[a]+=1;F.append((a,C))
    return F


def full_stocks(W):
    """Independently enumerate every actual stock histogram (not marked greedy)."""
    S={(1,)}
    for w in W:
        T=set()
        for C in S:
            X=expand(C)
            for take in product(*(range(v+1) for v in X)):
                if sum(t<<r for r,t in enumerate(take))==w:
                    Y=tuple(c-t for c,t in zip(X,take))
                    if any(Y):T.add(Y)
        S=T
    return S


def compare(W,stocks):
    K=len(W);front={a:[] for a in range(K+1)}
    for a,C in stocks:
        for t in range(a+1):front[t].append(C)
    for d in range(K+1):
        a=K-d;R=exact_threshold(W,d)
        assert (R is not None)==bool(front[a]),(W,a,R,front[a])
        if R is not None:
            assert high(R)>=a
            assert all(dominates(R,C) for C in front[a]),(W,a,R,front[a])
    opt=exact_optimal(W)
    if stocks:assert opt[0]==K-max(a for a,C in stocks)
    else:assert opt is None


def main():
    n=paths=checks=0
    for W in feasible_profiles(5):
        S=marked_all(W);compare(W,S);n+=1;paths+=len(S);checks+=len(W)+1
    print('depth5 exhaustive profiles',n,'feasible marked paths',paths,'threshold checks',checks,flush=True)
    n=stocks=0
    for W in feasible_profiles(4):
        S=full_stocks(W);compare(W,[(high(C),C) for C in S]);n+=1;stocks+=len(S)
    print('depth4 all actual histogram profiles',n,'distinct final stocks',stocks,flush=True)
    rng=Random(761276);n=checks=0
    for i in range(5000):
        K=rng.randint(1,45);W=random_profile(rng,K)
        opt=exact_optimal(W);assert opt is not None
        d,R=opt;assert high(R)>=K-d
        if d:assert exact_threshold(W,d-1) is None
        if K<=10:
            compare(W,marked_all(W));checks+=K+1
        n+=1
    print('random profiles',n,'additional exhaustive threshold checks',checks,flush=True)
    W=(0,1,10,26,4,4,4);assert exact_optimal(W)[0]==2
    for r in range(4,81):
        h=r+4;W=(0,0,12,44)+(0,)*(r-1)+(3**r-2*r,)+(2,)*(r-1)
        assert exact_optimal(W)[0]==h-1
    print('77 all-bias barrier optima and seven-level obstruction PASS',flush=True)

if __name__=='__main__':main()
