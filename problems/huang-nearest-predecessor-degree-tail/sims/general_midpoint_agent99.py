#!/usr/bin/env python3
"""Exact finite diagnostics for the all-K midpoint-record reduction.

No third-party packages.  The analytic theorem does not depend on these tests.
"""
from collections import Counter, defaultdict
from itertools import permutations
from math import factorial, comb
from fractions import Fraction
import argparse


def literal_prefix(seq, K, sigma):
    n = len(seq)
    return sum(seq[i-1] >= K and
               sum(v < seq[i-1] for v in seq[:2*i-sigma]) < K
               for i in range(1, (n+sigma)//2+1))


def literal_distance(seq, K, sigma):
    # The first n times have exactly K-1 values below the root.  Position
    # n+1 has the Kth earlier time; beyond it take arbitrary later values.
    # Scale all times by 2 to avoid half-integers.
    n = len(seq)
    t = [2*K-1] + [2*v for v in seq] + [0] + list(range(2*n+2,4*n+4,2))
    answer = 0
    for i in range(1,n+1):
        if t[i] < t[0]:
            continue
        earlier = 0
        for d in range(1,i+1):
            order = (i-d,i+d) if sigma else (i+d,i-d)
            for j in order:
                if t[j] < t[i]:
                    earlier += 1
                    if j == 0 and earlier <= K:
                        answer += 1
    return answer


def eviction_count(seq, K, sigma):
    active = []
    evicted = 0
    n = len(seq)
    for j,value in enumerate(seq,1):
        if len(active) < K or value < active[-1][0]:
            active.append((value,j))
            active.sort()
            if len(active) > K:
                _,i = active.pop()
                evicted += j > 2*i-sigma
    if len(active) == K:
        evicted += n >= 2*active[-1][1]-sigma
    return evicted


def rank_histograms(N,K,sigma):
    """Integer weighted DP over relative ranks. Total mass n! at stage n."""
    states = {((),0):1}
    histograms = [Counter({0:1})]
    for j in range(1,N+1):
        nxt = defaultdict(int)
        for (active,c),mass in states.items():
            if j > K:
                nxt[active,c] += (j-K)*mass
            for r in range(min(j,K)):
                a = active[:r]+(j,)+active[r:]
                inc = len(a)>K and j>2*a[-1]-sigma
                nxt[a[:K],c+inc] += mass
        states=nxt
        h=Counter()
        for (a,c),mass in states.items():
            h[c+(len(a)==K and j>=2*a[-1]-sigma)] += mass
        assert sum(h.values()) == factorial(j)
        histograms.append(h)
    return histograms


def exact_mixture_weight(n,m,K):
    # Integral from 0 to 1 of both negative-binomial weights.
    # t^(2K) * (1-t)^(n+m-2K+2).
    assert min(n,m)>=K-1
    q=n+m-2*K+2
    return Fraction(comb(n,K-1)*comb(m,K-1)*factorial(2*K)*factorial(q),factorial(n+m+3))


def test_mixture_weights(K,N=20):
    # For fixed n, sum over m all positive negative-binomial weights.
    # Truncate m and compare with known marginal integral of first-side weight.
    # The residual has exact mass by negative-binomial tail, not claimed zero.
    for n in range(K-1,N+1):
        marginal=Fraction(K,(n+1)*(n+2))
        assert sum((exact_mixture_weight(n,m,K) for m in range(K-1,N+1)),Fraction(0))<marginal
        # Independent exact polynomial integral of t^(2K)*(1-t)^q.
        for m in range(K-1,N+1):
            q=n+m-2*K+2
            beta=sum((Fraction((-1)**i*comb(q,i),2*K+i+1) for i in range(q+1)),Fraction(0))
            assert exact_mixture_weight(n,m,K)==comb(n,K-1)*comb(m,K-1)*beta


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-literal',type=int,default=8)
    ap.add_argument('--max-rank-dp',type=int,default=13)
    ap.add_argument('--max-K',type=int,default=4)
    args=ap.parse_args()
    total=0
    for K in range(1,args.max_K+1):
        for sigma in (0,1):
            dp=rank_histograms(args.max_rank_dp,K,sigma)
            for n in range(K-1,args.max_literal+1):
                h=Counter()
                for p in permutations(range(1,n+1)):
                    a=literal_prefix(p,K,sigma)
                    b=literal_distance(p,K,sigma)
                    c=eviction_count(p,K,sigma)
                    assert a==b==c,(p,K,sigma,a,b,c)
                    h[a]+=1
                    total+=1
                assert h==dp[n],(K,sigma,n,h,dp[n])
            print('K',K,'sigma',sigma,'literal and exact independent rank DP PASS',
                  'hist at n=',args.max_rank_dp,dict(sorted(dp[-1].items())))
        test_mixture_weights(K)
    print(total,'literal prefix/distance/eviction checks PASS; exact beta mixture weights PASS')

if __name__=='__main__':
    main()

# Replayed by the lease-scoped push workflow.
