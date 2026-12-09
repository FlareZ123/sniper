#!/usr/bin/env python3
"""Exact integer diagnostics; the proof itself is symbolic."""
from functools import lru_cache


def add(a,b,sgn=1):
    out=[0]*max(len(a),len(b))
    for i,v in enumerate(a): out[i]+=v
    for i,v in enumerate(b): out[i]+=sgn*v
    while len(out)>1 and out[-1]==0: out.pop()
    return tuple(out)


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        if v:
            for j,w in enumerate(b): out[i+j]+=v*w
    while len(out)>1 and out[-1]==0: out.pop()
    return tuple(out)


def shift(a,h): return (0,)*h+a if any(a) else (0,)

def qi(n):
    assert n>=0
    return (1,)*n or (0,)

@lru_cache(None)
def G(n,r):
    if r<0 or r>n: return (0,)
    if r==0 or r==n: return (1,)
    return add(G(n-1,r),shift(G(n-1,r-1),n-r))


def A(z,k,C,D,singles):
    p=mul(G(z+C,k),G(z+D,2))
    for c in singles: p=mul(p,qi(z+c))
    return p


def check(k,C,D,singles,x,y,slack):
    N=x+y+k+2+len(singles)+slack
    p=mul(A(x,k,C,D,singles),G(N,y))
    q=mul(A(y,k,C,D,singles),G(N,x))
    assert min(add(p,q,-1))>=0,(k,C,D,singles,x,y,slack)


def main():
    trade=0
    for z in range(5):
        for C in range(3,14):
            for s in range(1,C-1):
                lhs=add(mul(G(z+C-1,2),qi(z+s+2)),mul(G(z+C,2),qi(z+s)),-1)
                rhs=shift(mul(qi(C-s-2),qi(z+C-1)),z+s)
                assert lhs==rhs,(z,C,s,lhs,rhs)
                trade+=1
    full=0
    for m in (1,2):
        for k in range(2,13):
            K=k+2+m
            ell=k+((m+2)**2+4+m+2*K-1)//(2*K)
            for l in range(ell,K+1):
                for x in range(4):
                    for d in range(1,4):
                        for slack in (0,1):
                            check(k,l,l,(l,)*m,x,x+d,slack)
                            full+=1
    mixed=0
    for k in range(2,11):
        for C,D,c in [(k+1,k+2,3),(k+2,k+2,3),(k+3,k+3,k+2)]+([(k+1,k+1,5)] if k>=4 else []):
            for x in range(4):
                for d in range(1,4):
                    check(k,C,D,(c,),x,x+d,0)
                    mixed+=1
    general=0
    for m in range(1,7):
        threshold=(m*m+3*m+4)//2
        for k in (threshold,threshold+1):
            for x in (0,1,2):
                for d in (1,2):
                    check(k,k+1,k+1,(k+1,)*m,x,x+d,0)
                    general+=1
    print(f'PASS: {trade} exchange identities; {full} common-top m=1,2; {mixed} mixed one-singleton; {general} general m sharp k+1.')

if __name__=='__main__': main()
