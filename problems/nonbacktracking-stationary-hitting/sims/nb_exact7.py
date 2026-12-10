#!/usr/bin/env python3
"""Exact eventual unrestricted nonbacktracking Kemeny deficit evaluator.

The theorem is conditional on the pinned A24/A10/A82 structural results.
There is no certified numerical lower bound on the order at which the
formula becomes global. At smaller orders the candidates are upper bounds
on the minimum deficit when they exist. All arithmetic here is exact.
"""
from collections import deque
from fractions import Fraction as Q
from heapq import heapify, heappop, heappush
from math import isqrt
import argparse

PATTERNS = [(5,12),(6,10),(6,11),(6,13),(7,9),(7,10),(8,8),(8,9),(8,10),
            (9,9),(9,10),(9,11),(9,13),(10,10),(10,11),(10,12),
            (11,11),(11,12),(11,13),(12,12),(12,13),(12,14),
            (13,13),(13,14),(13,15),(14,14)]

def parameters(n,k,r,d):
    g=d+2*r
    e=r+d-3
    b=k-2-e
    W=n+2+e
    x,t=divmod(W,k)
    assert k>=g and x>=4
    m=n+k-1; M=m+1
    assert W+b==M
    return g,e,b,W,x,t,m,M

def assemble(k,r,d,b,W,x,t,m,M,cut):
    sum2=(k-t)*x*x+t*(x+1)**2
    sum3=(k-t)*x*x*x+t*(x+1)**3
    return (Q(2*k+1,3)+Q(r,12)+Q((d-2)*(d-3),6*d)
            +Q(sum2-9*k,m)-Q(2*sum3+W-57*k,3*m*m)
            +Q(2*cut-M*(b-1),m*m)+Q(3*k,m)-Q(19*k,4*m*m))

def balanced_cost(n,k,r,d,stats=False):
    g,e,b,W,x,t,m,M=parameters(n,k,r,d)
    q=deque([(x,k-t)]+([(x+1,t)] if t else []))
    cut=0; remain=k-g; steps=0; maxruns=len(q)
    def push(s,c=1):
        if q:
            assert s>=q[-1][0]
            if s==q[-1][0]:
                s0,c0=q.pop(); c+=c0
        q.append((s,c))
    def pop():
        s,c=q.popleft()
        if c>1: q.appendleft((s,c-1))
        return s
    while remain:
        steps+=1
        s,c=q[0]
        if c>=2:
            h=min(c//2,remain)
            q.popleft()
            if c>2*h: q.appendleft((s,c-2*h))
            z=2*s+1
            push(z,h)
        else:
            z=pop()+pop()+1; h=1; push(z)
        cut+=h*z*(M-z); remain-=h
        maxruns=max(maxruns,len(q))
    for _ in range(r):
        z=pop()+pop()+pop()+1
        cut+=z*(M-z);push(z);steps+=1
        maxruns=max(maxruns,len(q))
    assert sum(c for s,c in q)==d
    assert sum(s*c for s,c in q)+1==M
    result=assemble(k,r,d,b,W,x,t,m,M,cut)
    return (result,steps,maxruns) if stats else result

def unbatched(n,k,r,d):
    g,e,b,W,x,t,m,M=parameters(n,k,r,d)
    h=[x]*(k-t)+[x+1]*t;heapify(h);cut=0
    for a in [2]*(k-g)+[3]*r:
        z=1+sum(heappop(h) for _ in range(a))
        cut+=z*(M-z);heappush(h,z)
    assert len(h)==d and sum(h)+1==M
    return assemble(k,r,d,b,W,x,t,m,M,cut)

def candidates(n):
    a=isqrt(3*n//2)
    for k in range(max(1,a-4),a+2):
        for r,d in PATTERNS:
            if k>=d+2*r and n+2+r+d-3>=4*k:
                yield balanced_cost(n,k,r,d),k,r,d

def evaluate(n):
    c=list(candidates(n));v=min(z[0] for z in c)
    return v,[(k,r,d) for z,k,r,d in c if z==v]

def selftest():
    from random import Random
    rng=Random(7601495223)
    checks=0;maxruns=0;maxsteps=0
    for k in [45,46,63,64,65,87,127,128,129,199,255,256,257,511,512,513,1000]:
        for r,d in PATTERNS:
            for t in (0,1,k//2,k-1,rng.randrange(k)):
                n=(2*k//3)*k+t-(2+r+d-3)
                z,s,u=balanced_cost(n,k,r,d,True)
                assert z==unbatched(n,k,r,d)
                checks+=1;maxruns=max(maxruns,u);maxsteps=max(maxsteps,s)
    for ell in (10,20,40,80,160,320):
        k=(1<<ell)+((1<<ell)//3)
        n=2*k*k//3+3*k+3*k//5
        for r,d in PATTERNS:
            z,s,u=balanced_cost(n,k,r,d,True)
            assert s<=10*k.bit_length()+r+10
            assert u<=max(7,d+2*r)
            maxsteps=max(maxsteps,s);maxruns=max(maxruns,u)
    # The explicit exceptional sequence from A7's previous theorem.
    for ell in (14,16,20,30,40,80):
        p=1<<ell
        # floor of 200*(theta0*p-1341/50 + 1/2), exact integer square root.
        # theta0*p=(3*p+sqrt(6*p*p))/4; nearest = floor((3*p+sqrt(6*p*p))/4-1316/50).
        k=(150*p+isqrt(6*(50*p)**2)-5264)//200
        q=2*k//3+(3 if k%3==0 else 4)
        n=q*k+3*k//5
        _,w=evaluate(n)
        assert w==[(k,9,13)],(ell,k,w)
    print(f'PASS {checks} exact compressed/unbatched comparisons; 156 huge-order pattern evaluations; 6 exceptional orders; max runs {maxruns}, max batches {maxsteps}')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int,nargs='?');p.add_argument('--selftest',action='store_true')
    args=p.parse_args()
    if args.selftest: selftest()
    elif args.n is not None:
        f,w=evaluate(args.n)
        print('Eventual formula (no certified numerical onset):')
        print('minimum deficit',f)
        print('maximum gap',Q(args.n,2)-f)
        print('winning (k,r,d)',w)
    else: p.error('supply n or --selftest')
