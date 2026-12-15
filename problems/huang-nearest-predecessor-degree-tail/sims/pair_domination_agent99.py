#!/usr/bin/env python3
"""Deterministic pair domination diagnostics for truncated nearest-predecessor indegrees.
No external dependencies. This checks the combinatorial bound, not a probabilistic premise.
"""
from itertools import permutations
from random import Random
import argparse

def candidates(times, v, r, K):
    out=set()
    for sign,sigma in ((1,1),(-1,0)):
        for i in range(1,(r+sigma)//2+1):
            c=v+sign*i
            if times[c] <= times[v]: continue
            L=2*i-sigma
            if sum(times[v+sign*j]<times[c] for j in range(1,L+1))<K:
                out.add(c)
    return out

def midpoint_all(a, K, sigma):
    return sum(sum(x<a[i-1] for x in a[:2*i-sigma])<K for i in range(1,(len(a)+sigma)//2+1))

def suffix_rewards(a,m,K,sigma):
    assert len(a)>=m>=K
    active=sorted((value,j) for j,value in enumerate(a[:m],1))[:K]
    result=0
    for j in range(m+1,len(a)+1):
        x=a[j-1]
        if x<active[-1][0]:
            _,i=active.pop()
            result+=j>2*i-sigma
            active.append((x,j))
            active.sort()
    return result

def check(a,r,d,K):
    times=dict(zip(range(-r,d+r+1),a))
    C0=candidates(times,0,r,K); Cd=candidates(times,d,r,K)
    left=[times[-j] for j in range(1,r+1)]
    right=[times[d+j] for j in range(1,r+1)]
    q=(d-1)//4
    m=max(K,2*q)
    assert K<=m<=r
    tail_left=suffix_rewards(left,m,K,0); tail_right=suffix_rewards(right,m,K,1)
    for C in (C0,Cd):
        for c in C:
            if c<0:
                i=-c; assert 2*i<=r and sum(x<left[i-1] for x in left[:2*i])<K
            if c>d:
                i=c-d; assert 2*i-1<=r and sum(x<right[i-1] for x in right[:2*i-1])<K
    leftfar=sum(c < -m for C in (C0,Cd) for c in C)
    rightfar=sum(c > d+m for C in (C0,Cd) for c in C)
    assert leftfar<=2*(tail_left+K) and rightfar<=2*(tail_right+K)
    if 2*q>=K:
        inner0=[times[j] for j in range(1,m+1)]
        innerd=[times[d-j] for j in range(1,m+1)]
        F=midpoint_all(inner0,K,1)+midpoint_all(innerd,K,0)
        assert sum(0<c<d for c in C0)+sum(0<c<d for c in Cd)<=F+4*K
        Fl=midpoint_all(left[:m],K,0); Fr=midpoint_all(right[:m],K,1)
        assert sum(-m<=c<0 for C in (C0,Cd) for c in C)<=Fl+3*K
        assert sum(d<c<=d+m for C in (C0,Cd) for c in C)<=Fr+3*K
        assert len(C0)+len(Cd)<=F+Fl+Fr+2*(tail_left+tail_right)+14*K+2
    else:
        assert len(C0)+len(Cd)<=2*(tail_left+tail_right)+12*K+8

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=20000);args=ap.parse_args()
    exhaustive=0
    for r in range(1,4):
        for d in range(1,2*r+1):
            N=2*r+d+1
            if N>8: continue
            for a in permutations(range(N)):
                for K in range(1,min(3,r)+1):
                    check(a,r,d,K);exhaustive+=1
    rng=Random(390119)
    for _ in range(args.trials):
        r=rng.randint(1,100);d=rng.randint(1,2*r);K=rng.randint(1,min(8,r));N=2*r+d+1
        a=list(range(N));rng.shuffle(a);check(a,r,d,K)
    print('deterministic pair domination:',exhaustive,'exhaustive +',args.trials,'seeded random checks PASS')
if __name__=='__main__': main()
