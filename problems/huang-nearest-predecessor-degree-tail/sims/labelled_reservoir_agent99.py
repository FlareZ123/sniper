#!/usr/bin/env python3
"""Exact labelled-reservoir reduction and efficient unordered state DP.
Tests are independent of the analytic tail proof.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
from fractions import Fraction
from math import factorial, comb
import argparse


def rank_update(rank_labels, r):
    label = rank_labels[-1]
    return label, rank_labels[:r-1] + (label,) + rank_labels[r-1:-1]


def test_permutation_transition(K):
    """For a uniform rank order and a uniform insertion rank, eviction
    label and post-event order are independent uniforms, exactly."""
    h = Counter()
    for p in permutations(range(1,K+1)):
        for r in range(1,K+1):
            h[rank_update(p,r)] += 1
    assert len(h) == K*factorial(K)
    assert set(h.values()) == {1}
    for label in range(1,K+1):
        assert sum(v for (l,p),v in h.items() if l==label)==factorial(K)
    return len(h)


def test_history_independence(K,N):
    # Exact DP counts joint histories of categorical slot choices and rank order.
    # No arrival has multiplicity j-K; each rank insertion has multiplicity 1.
    states = {((),p):1 for p in permutations(range(1,K+1))}
    for j in range(K+1,N+1):
        nxt=defaultdict(int)
        for (history,p),mass in states.items():
            nxt[history+(0,),p] += (j-K)*mass
            for r in range(1,K+1):
                l,q=rank_update(p,r)
                nxt[history+(l,),q] += mass
        states=nxt
        hh=defaultdict(Counter)
        for (h,p),mass in states.items():
            hh[h][p]+=mass
        for h,perms in hh.items():
            expected=1
            for j,l in enumerate(h,K+1):
                if l==0: expected*=j-K
            assert len(perms)==factorial(K) and set(perms.values())=={expected}
        assert len(hh)==(K+1)**(j-K)
        assert sum(states.values())==factorial(j)
    return len(states)


def reservoir_histograms(N,K,sigma):
    """Unordered reservoir state with integer masses.  PGF numerator at n
    uses denominator K*n!, because terminal rank K is uniform among slots."""
    states={(tuple(range(1,K+1)),0):factorial(K)}
    hists={K-1:Counter({0:1})}
    for j in range(K,N+1):
        if j>K:
            nxt=defaultdict(int)
            for (births,c),mass in states.items():
                nxt[births,c]+=(j-K)*mass
                for l,i in enumerate(births):
                    new=births[:l]+births[l+1:]+(j,)
                    nxt[new,c+(j>2*i-sigma)]+=mass
            states=nxt
        h=Counter()
        for (births,c),mass in states.items():
            mature=sum(j>=2*i-sigma for i in births)
            h[c]+=(K-mature)*mass
            h[c+1]+=mature*mass
        h=+h
        assert sum(h.values())==K*factorial(j)
        hists[j]=h
    return hists


def literal(seq,K,sigma):
    n=len(seq)
    return sum(seq[i-1]>=K and sum(x<seq[i-1] for x in seq[:2*i-sigma])<K
               for i in range(1,(n+sigma)//2+1))


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-literal',type=int,default=8)
    ap.add_argument('--max-K',type=int,default=5)
    ap.add_argument('--max-reservoir',type=int,default=20)
    args=ap.parse_args()
    total=0
    for K in range(1,args.max_K+1):
        tr=test_permutation_transition(K)
        hs=test_history_independence(K,K+min(4,8-K))
        for sigma in (0,1):
            H=reservoir_histograms(args.max_reservoir,K,sigma)
            for n in range(K,args.max_literal+1):
                h=Counter(literal(p,K,sigma) for p in permutations(range(1,n+1)))
                assert H[n]==Counter({k:K*v for k,v in h.items()})
                total+=factorial(n)
            print('K',K,'sigma',sigma,'transition pairs',tr,'joint histories',hs,
                  'reservoir DP through',args.max_reservoir,'PASS')
    print(total,'literal permutation/reservoir checks PASS')


if __name__=='__main__':
    main()
