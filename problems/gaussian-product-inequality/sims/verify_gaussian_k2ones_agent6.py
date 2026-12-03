#!/usr/bin/env python3
"""Exact diagnostics of the two analytic exchange identities and mixed theorem."""
from functools import lru_cache
from random import Random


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


def gamma(k,s,m):
    return tuple(i if i<s else s+4 if i==s else k+i+2 for i in range(1,m+1))


def prefix(a,b):
    u=v=0
    for x,y in zip(sorted(a),sorted(b)):
        u+=x;v+=y
        if u<v:return False
    return True


def div2(a):
    if a==(0,):return a
    out=[];prev=0
    for c in a:
        v=c-prev;out.append(v);prev=v
    assert out[-1]==0 and min(out)>=0
    return tuple(out[:-1])


def main():
    exchange=compression=0
    for z in range(5):
        for C in range(3,14):
            for s in range(1,C-1):
                lhs=add(mul(G(z+C-1,2),qi(z+s+2)),mul(G(z+C,2),qi(z+s)),-1)
                rhs=shift(mul(qi(C-s-2),qi(z+C-1)),z+s)
                assert lhs==rhs
                exchange+=1
    for n in range(3,24):
        for k in range(2,n):
            lhs=add(mul(G(n,k),G(n,2)),mul(G(n-1,k),G(n+1,2)),-1)
            rhs=shift(add(mul(div2(mul(qi(k),qi(k-1))),G(n,k)),shift(mul(div2(mul(qi(k+1),qi(k-2))),G(n,k+1)),k+1)),n-k)
            assert lhs==rhs,(n,k,lhs,rhs)
            compression+=1
    baseline=mixed=uniform=equivalence=0
    rng=Random(2647)
    for k in range(2,11):
        for s in range(1,8):
            l=k+s
            for m in range(9):
                g=gamma(k,s,m)
                holes=tuple(i for i in range(1,k+m+4+s) if not s+1<=i<=l)[:m+2]
                assert len(holes)==m+2
                for _ in range(8):
                    c=tuple(sorted(rng.randint(1,k+s+m+3) for _ in range(m)))
                    assert prefix(c,g)==prefix(c+(l-1,l),holes),(k,s,m,c,g,holes)
                    equivalence+=1
                    if prefix(c,g):
                        check(k,l,l,c,rng.randrange(3),4,rng.randrange(2))
                        mixed+=1
                for x,y,slack in [(0,1,0),(1,3,0),(2,3,1)]:
                    check(k,l,l,g,x,y,slack)
                    baseline+=1
    for m in range(11):
        for k in range(2,18):
            K=k+2+m
            ell=k+(m*m+5*m+8+2*K-1)//(2*K)
            for l in (ell,ell+1):
                assert prefix((l,)*m,gamma(k,l-k,m))
                for x,y,slack in [(0,1,0),(0,3,1),(1,2,0),(2,4,0),(2,3,1)]:
                    check(k,l,l,(l,)*m,x,y,slack)
                    uniform+=1
            if ell>k+1:assert not prefix((ell-1,)*m,gamma(k,ell-1-k,m))
    print(f'PASS: {exchange} singleton exchanges; {compression} block compressions; {equivalence} prefix equivalences; {baseline} mixed baselines; {mixed} mixed targets; {uniform} common-top thresholds.')

if __name__=='__main__':main()
