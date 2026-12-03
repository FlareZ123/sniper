#!/usr/bin/env python3
"""Exact check of the bounded width-two lower-bound construction."""

def construct(d, extra=0):
    assert d >= 3 and extra >= 0
    alphas=[1]*(d-2+extra)+list(range(2,d))
    betas=[1]*(d-2)+list(range(2,d))
    X=list(range(1,d+1)); Y=list(range(d+1,2*d+1))
    A=list(range(2*d+1,2*d+1+len(alphas)))
    B=list(range(A[-1]+1,A[-1]+1+len(betas)))
    t=B[-1]+1; n=t+1
    up=[1<<i for i in range(n)]
    up[0]=(1<<n)-1
    for i in range(1,n): up[i]|=1<<t
    for chain in (X,Y,A,B):
        for k,i in enumerate(chain):
            up[i]|=sum(1<<j for j in chain[k:])
    for i in X:
        up[i]|=sum(1<<j for j in B)
        up[i]|=sum(1<<j for j,a in zip(A,alphas) if X.index(i)<a)
    for i in Y:
        up[i]|=sum(1<<j for j in A)
        up[i]|=sum(1<<j for j,b in zip(B,betas) if Y.index(i)<b)
    return up

def mubs(up, a, b):
    U=up[a]&up[b]; out=0
    while U:
        x=U&-U; i=x.bit_length()-1
        out|=x; U&=~up[i]
    return out

def check(d,extra):
    up=construct(d,extra); n=len(up)
    assert n==6*d-6+extra
    assert all(not (u & ((1<<i)-1)) for i,u in enumerate(up))
    for i,u in enumerate(up):
        for j in range(i,n):
            if u>>j&1: assert up[j]&~u==0
    mu=[[mubs(up,a,x) for x in range(n)] for a in range(n)]
    delta=min(sum(not(mu[a][x]&mu[b][x]) for x in range(n) if x not in (a,b)) for a in range(n) for b in range(a+1,n))
    assert delta==d,(d,extra,n,delta)
    return n,delta

if __name__=='__main__':
    checked=0
    for d in range(3,26):
        for extra in range(6):
            n,delta=check(d,extra); checked+=1
        print(d,n,delta,flush=True)
    print('PASS',checked,'families')
