#!/usr/bin/env python3
"""Necessary quotient profiles with strict-side multiplicity-deficit bounds.
All numerical tests are exact integers. Analytic rank/majorization proof in companion.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import comb
import argparse
from QuotientFrontier40 import prime_factors,capacity,offlower,mincost,frontier

@lru_cache(None)
def strict_ap(r,t):
    h=t-r
    off=[(i,j) for i in range(r) for j in range(t)
         if not (r-1<=i+j<=t-1 or -h<=i-j<=0)]
    rows=Counter(i for i,j in off); cols=Counter(j for i,j in off)
    sr=Counter(i+j for i in range(r) for j in range(t))
    dr=Counter(i-j for i in range(r) for j in range(t))
    se=Counter(i+j for i,j in off); de=Counter(i-j for i,j in off)
    ke=[(k,e.get(z,0)) for d,e in ((sr,se),(dr,de)) for z,k in d.items() if k<r]
    assert all(0<=e<=k<r for k,e in ke)
    lam=max([Fraction(0)]+[Fraction(e,r-k) for k,e in ke])
    L,R=lam.numerator,lam.denominator
    baseline=sum(min(L*(r-k)-R*e,L*k) for k,e in ke)
    assert baseline>=0
    return sorted(rows[i] for i in range(r)),sorted(cols[j] for j in range(t)),L,R,baseline

@lru_cache(None)
def pollard_baseline(r,t):
    # g(k)=min((r-1)*k,r*(r-1-k)) for k=0..r. Add r per full coordinate.
    a,b=2*r-1,r*(r-1)
    j,rem=divmod(b,a)
    B=(a-rem)*j*(r+t-j)+rem*(j+1)*(r+t-j-1)-r*r*t
    # Directly check scalar identity for every multiplicity.
    for k in range(r+1):
        assert min((r-1)*k,r*(r-1-k)) == (a-rem)*min(k,j)+rem*min(k,j+1)-r*k
    return 2*B


def feasible(r,t,m,n,M,N,W):
    if W < 2*(r*r//2): return False
    h=t-r
    fmax=2 if h==0 else 2*h
    B=pollard_baseline(r,t)
    lo=0 if m+n-3<=W else 1
    hi=fmax
    def objective(f):
        return offlower(r,t,m,n,M,N,f)+max(0,B+r*f)
    # For these profiles m-r>=M-1 and n-t>=N-1. Thus the max(0,...)
    # inside each zero-row/column bound can be removed without changing
    # the outer max: its enlarged affine term is dominated by the degree
    # term when f is small. The objective is discrete convex.
    assert m-r>=M-1 and n-t>=N-1
    if lo<=hi:
        while lo<hi:
            mid=(lo+hi)//2
            if objective(mid)<=objective(mid+1):hi=mid
            else:lo=mid+1
        if objective(lo)<=(r-1)*W:return True
    if h:
        row,col,L,R,base=strict_ap(r,t)
        off=mincost(row,m-r,M-1)+mincost(col,n-t,N-1)
        if R*off<=L*W-base: return True
    return False


def smallest_total(count,other,M):
    z=(M-2)*other+3
    # The slack-0 capacity is count*(M-1)+1. For slack 0..3 the
    # excess over capacity cannot decrease. From slack 4 on the cap is
    # count*M, so only its first point can be minimal.
    if z<=count*(M-1)+1:return z
    if other>=5 and z+4<=count*M:return z+4
    return None


def min_total_profiles(max_cap):
    best={};witnesses={};S=2*max_cap+1
    for r in range(4,(max_cap-3)//2+1):
        for t in range(r,min(2*r-2,max_cap-3-r)+1):
            # Both fibers are at least four, so m>=2*t+3,n>=2*r+3.
            for M in range(4,3+(S-2*r-6)//t):
                m=smallest_total(r,t,M)
                if m is None:continue
                W=r*(2*t-3)-(t-r)*m
                if W<2*(r*r//2):continue
                for N in range(4,3+(S-m-3)//r):
                    n=smallest_total(t,r,N)
                    if n is None or m+n>S:continue
                    k=tuple(sorted((M,N)))
                    if m+n>=best.get(k,10**9):continue
                    # For fixed r,t,M,N, all tests are monotone: increasing
                    # m,n can only increase the off-full lower bounds or
                    # decrease W. The two smallest feasible totals suffice.
                    if not feasible(r,t,m,n,M,N,W):continue
                    best[k]=m+n;witnesses[k]=(r,t,m,n,W)
    return best,witnesses


def profiles(F,p):
    bad=[]
    for a in range(4,max(x[0] for x in F)+1):
        for b in range(a,max(x[1] for x in F)+1):
            if not any(a<=x and b<=y for x,y in F):continue
            d=a+b-2;e=a-1
            for c in range(1,d//2+1):
                s=d-c
                K=sum((-1)**j*comb(s,j)*comb(c,e-j)
                      for j in range(max(0,e-c),min(s,e)+1))
                if K:
                    ps=sorted(q for q in prime_factors(K) if q>=p)
                    if ps:bad.append((a,b,c,s,K,ps))
    return bad


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--max-cap',type=int,default=151)
    args=parser.parse_args();best,witnesses=min_total_profiles(args.max_cap)
    expected={163:[181],167:[181],173:[181],179:[181,409],181:[181,409],191:[409],193:[409,643],197:[409,643],199:[409,643],211:[409,643]}
    for p in range(13,args.max_cap+1):
        if prime_factors(p)!={p}:continue
        F=frontier(best,p);bad=profiles(F,p)
        primes=sorted(set(q for *_,ps in bad for q in ps))
        multi=[x for x in bad if len(x[-1])>1]
        if p<=211:
            assert primes==expected.get(p,[]),(p,primes)
            assert not multi,(p,multi)
        if p in (179,181):
            assert bad==[(4,25,3,24,-1267,[181]),(5,18,4,17,409,[409])]
        if p in (193,197,199,211):
            assert bad==[(5,18,4,17,409,[409]),(5,19,4,18,643,[643])]
        print(f'{p}: {F} bad={primes} multi={multi}',flush=True)
        if len(primes)>1:
            print('  profiles',bad,flush=True)
    print('PASS necessary frontier',flush=True)
if __name__=='__main__':main()
